/* ast_dump.hh - AST to JSON / human-readable tree; tool-side serialization only.
 *
 * Output shape matches the reference node_to_dict / render_tree, including two
 * quirks: a literal's `kind` field shadows the node kind name in JSON, and
 * TypeRef (the C++ type TypeSyntax) is emitted separately under the tag "TypeRef".
 */
#pragma once

#include <string>

#include "../common/json.hh"
#include "ast.hh"

namespace simplexc {

Json node_to_json(const Node *n);
Json type_syntax_to_json(const TypeSyntax *t);

std::string render_tree(const Node *n, int indent);
std::string render_type_syntax(const TypeSyntax *t, int indent);

} // namespace simplexc
