/* json.hh - minimal ordered JSON value plus serializer, shared by the tools
 * (ast_dump, simplexc_cli --offsets-out); not part of the product core.
 *
 * Output must match CPython json.dump(obj, f, ensure_ascii=False, indent=1)
 * byte for byte: indentation, separators, escape set and float formatting all
 * follow CPython, which no off-the-shelf library matches by default.
 */
#pragma once

#include <string>
#include <utility>
#include <vector>

namespace simplexc {

class Json {
public:
  enum class T { Null, Bool, Int, Real, Str, Arr, Obj };

  Json() = default;
  static Json null();
  static Json boolean(bool b);
  static Json integer(long long v);
  static Json real(double v);
  static Json string(std::string s);
  static Json array();
  static Json object();

  T type() const { return t_; }
  void push(Json v); /* Arr */
  void set(std::string key,
           Json v); /* Obj: an existing key is updated in place, like a Python dict */
  std::size_t size() const;

  /* = json.dumps(self, ensure_ascii=False, indent=<indent>) */
  std::string dump(int indent) const;

private:
  void dump_to(std::string &out, int indent, int depth) const;

  T t_ = T::Null;
  bool b_ = false;
  long long i_ = 0;
  double d_ = 0.0;
  std::string s_;
  std::vector<Json> arr_;
  std::vector<std::pair<std::string, Json>> obj_;
};

} // namespace simplexc
