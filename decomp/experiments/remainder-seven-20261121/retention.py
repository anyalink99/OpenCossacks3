"""Generate Delphi smart-link controls from typed wrapper declarations."""
import re

WRAPPERS = [
  [
    "procedure CopyValue(var D: Variant; const S: Variant);",
    "C3StockVariants.VarCopyNoInd(D, S);"
  ],
  [
    "function Dimensions(const V: Variant): Integer;",
    "Result := C3StockVariants.VarArrayDimCount(V);"
  ],
  [
    "function DefaultArray(const V: Variant): Boolean;",
    "Result := C3StockVariants.VarIsArray(V);"
  ],
  [
    "function ResolveArray(const V: Variant; Follow: Boolean): Boolean;",
    "Result := C3StockVariants.VarIsArray(V, Follow);"
  ]
]

def generate(name, wrappers):
    result = ["library " + name + ";", "uses C3StockVariants in 'C3StockVariants.pas';", ""]
    exports = []
    for declaration, statement in wrappers:
        symbol = re.fullmatch(r'(?:function|procedure) (\w+)\(.*', declaration).group(1)
        exports.append(symbol)
        result.extend([declaration, "begin", "  " + statement, "end;", ""])
    if exports:
        result.append("exports " + ", ".join(exports) + ";")
    result.extend(["begin", "end.", ""])
    return "\n".join(result).replace(".pas';\n\nbegin", ".pas';\nbegin")
