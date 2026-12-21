/* source_parse.cc - see source_parse.hh. All read-only parsing, no state kept
 * across lines. */
#include "source_parse.hh"

#include <cstring>

namespace tc::source {
namespace {

bool is_ws(char c) { return c == ' ' || c == '\t'; }
bool is_digit(char c) { return c >= '0' && c <= '9'; }
bool is_ident(char c) {
  return is_digit(c) || (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
         c == '_';
}

/* Finds `needle` in `s` from `pos`; npos if absent. Length-aware compare: the
 * source may contain NUL. */
std::size_t find_from(std::string_view s, std::size_t pos,
                      std::string_view needle) {
  if (needle.empty() || s.size() < needle.size() ||
      pos > s.size() - needle.size()) {
    return std::string_view::npos;
  }
  return s.find(needle, pos);
}

/* Skips whitespace and reads a run of decimal digits; false when there is
 * none. */
bool read_uint(std::string_view s, std::size_t pos, unsigned long long *out,
               std::size_t *end) {
  while (pos < s.size() && is_ws(s[pos]))
    ++pos;
  if (pos >= s.size() || !is_digit(s[pos]))
    return false;
  unsigned long long v = 0;
  while (pos < s.size() && is_digit(s[pos])) {
    /* Saturating: addresses in the source are < 2^63, so real overflow is not
     * expected; on overflow treat it as a parse failure rather than guessing. */
    if (v > (0xFFFFFFFFFFFFFFFFull - 9) / 10)
      return false;
    v = v * 10 + static_cast<unsigned long long>(s[pos] - '0');
    ++pos;
  }
  *out = v;
  *end = pos;
  return true;
}

} // namespace

std::vector<CodeRange> split_lines(std::string_view src) {
  std::vector<CodeRange> out;
  for (std::size_t i = 0; i < src.size();) {
    std::size_t j = src.find('\n', i);
    if (j == std::string_view::npos)
      j = src.size();
    else
      ++j; /* includes '\n' (and with it CRLF's '\r') */
    out.push_back(CodeRange{i, j});
    i = j;
  }
  return out;
}

bool starts_with(std::string_view line, std::string_view lit) {
  return line.size() >= lit.size() && line.compare(0, lit.size(), lit) == 0;
}

std::string_view line_body(std::string_view src, const CodeRange &l) {
  std::string_view s = src.substr(l.begin, l.end - l.begin);
  while (!s.empty() && (s.back() == '\n' || s.back() == '\r'))
    s.remove_suffix(1);
  return s;
}

std::optional<CodeRange> find_func(std::string_view src, std::string_view head,
                                   const std::vector<CodeRange> &lines) {
  std::size_t head_i = lines.size();
  for (std::size_t i = 0; i < lines.size(); ++i) {
    if (starts_with(line_body(src, lines[i]), head)) {
      head_i = i;
      break;
    }
  }
  if (head_i == lines.size())
    return std::nullopt;
  /* The next `def` ends the function; `def\t` counts too (the generator
   * sometimes uses a tab). */
  std::size_t e = src.size();
  for (std::size_t j = head_i + 1; j < lines.size(); ++j) {
    const std::string_view body = line_body(src, lines[j]);
    if (starts_with(body, "def ") || starts_with(body, "def\t")) {
      e = lines[j].begin;
      break;
    }
  }
  return CodeRange{lines[head_i].begin, e};
}

std::vector<DataComponent> scan_data_components(std::string_view src) {
  std::vector<DataComponent> out;
  constexpr std::string_view kHead = "const #DATA_";
  constexpr std::string_view kPtr = " = Ptr ";
  constexpr std::string_view kAlloc = "c_alloc(";

  std::size_t pos = 0;
  std::size_t line_no = 0;
  std::size_t line_at = 0; /* line counter anchor for the current pos */
  while (pos < src.size()) {
    const std::size_t h = find_from(src, pos, kHead);
    if (h == std::string_view::npos)
      break;

    /* Name: from `#DATA_` up to the first whitespace. */
    const std::size_t name_b = h + std::strlen("const ");
    std::size_t name_e = name_b;
    while (name_e < src.size() && !is_ws(src[name_e]))
      ++name_e;

    const std::size_t p = find_from(src, h, kPtr);
    if (p == std::string_view::npos)
      break; /* nothing left after this: the scan ends */
    unsigned long long addr = 0;
    std::size_t a_end = 0;
    if (!read_uint(src, p + kPtr.size(), &addr, &a_end)) {
      pos = h + kHead.size();
      continue;
    }

    /* Size: `c_alloc(<n>)` on the same line; 0 when not found (callers treat it
     * as unknown). */
    const std::size_t eol = src.find('\n', a_end);
    const std::size_t line_end =
        (eol == std::string_view::npos) ? src.size() : eol;
    unsigned long long size = 0;
    {
      const std::size_t c = find_from(src.substr(0, line_end), a_end, kAlloc);
      if (c != std::string_view::npos && c < line_end) {
        std::size_t sz_end = 0;
        if (!read_uint(src, c + kAlloc.size(), &size, &sz_end))
          size = 0;
      }
    }

    /* Line number: counted forward from the last recorded position (NUL bytes
     * in the source do not matter; find('\n') is a byte scan). */
    for (; line_at < name_b; ++line_at) {
      if (src[line_at] == '\n')
        ++line_no;
    }
    for (std::size_t k = line_at; k < h; ++k) {
      if (src[k] == '\n')
        ++line_no;
    }
    line_at = h;

    DataComponent c;
    c.name.assign(src.substr(name_b, name_e - name_b));
    c.addr = addr;
    c.size = size;
    c.line = line_no;
    out.push_back(std::move(c));

    pos = a_end;
  }
  return out;
}

std::optional<std::string_view> component_marker_type(std::string_view line) {
  std::size_t i = 0;
  while (i < line.size() && is_ws(line[i]))
    ++i;
  if (i + 1 >= line.size() || line[i] != '/' || line[i + 1] != '/')
    return std::nullopt;
  i += 2;
  while (i < line.size() && is_ws(line[i]))
    ++i;
  const std::size_t d = i;
  while (i < line.size() && is_digit(line[i]))
    ++i;
  if (i == d)
    return std::nullopt; /* no component id: not a marker line */
  while (i < line.size() && is_ws(line[i]))
    ++i;
  const std::size_t t = i;
  while (i < line.size() && is_ident(line[i]))
    ++i;
  if (i == t)
    return std::nullopt;
  std::string_view name = line.substr(t, i - t);
  if (name.rfind("com_", 0) != 0)
    return std::nullopt; /* comments like `// Output cache` are no marker */
  return name;
}

std::optional<CodeRange> find_cycle_loop(std::string_view src,
                                         const std::vector<CodeRange> &lines,
                                         const CodeRange &func) {
  constexpr std::string_view kHead = "while cycle < burst_target_cycle";
  std::size_t head = lines.size();
  for (std::size_t i = 0; i < lines.size(); ++i) {
    if (lines[i].begin < func.begin || lines[i].begin >= func.end)
      continue;
    const std::string_view b = line_body(src, lines[i]);
    std::size_t p = 0;
    while (p < b.size() && is_ws(b[p]))
      ++p;
    if (b.size() - p < kHead.size() || b.compare(p, kHead.size(), kHead) != 0)
      continue;
    /* After the prefix there must be whitespace or `{`, so names such as
     * `burst_target_cycle_x` do not match. */
    const std::size_t q = p + kHead.size();
    if (q < b.size() && !is_ws(b[q]) && b[q] != '{')
      continue;
    head = i;
    break;
  }
  if (head == lines.size())
    return std::nullopt;

  /* Consume the head line first: no `{` means the shape is not recognized (the
   * generator never does this, but be safe). */
  int depth = 0;
  {
    const std::string_view b = line_body(src, lines[head]);
    for (const char c : b) {
      if (c == '{')
        ++depth;
      else if (c == '}')
        --depth;
    }
    if (depth <= 0)
      return std::nullopt;
  }
  for (std::size_t i = head + 1; i < lines.size() && lines[i].begin < func.end;
       ++i) {
    const std::string_view b = line_body(src, lines[i]);
    std::size_t p = 0;
    while (p < b.size() && is_ws(b[p]))
      ++p;
    if (p + 1 < b.size() && b[p] == '/' && b[p + 1] == '/')
      continue; /* comment-only line carries no block braces */
    for (const char c : b) {
      if (c == '{')
        ++depth;
      else if (c == '}')
        --depth;
    }
    if (depth <= 0)
      return CodeRange{lines[head].begin, lines[i].end};
  }
  return std::nullopt; /* unbalanced inside the function: change nothing */
}

} // namespace tc::source
