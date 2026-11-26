library GameTemplateBodiesDsExpressions;
uses
  DsExpressions;
var Keep: array[0..5] of Pointer;
begin
  Keep[0] := @DsExpressions.TCompiler.CompileEqual;
  Keep[1] := @DsExpressions.TCompiler.CompileLess;
  Keep[2] := @DsExpressions.TCompiler.CompileLessEqual;
  Keep[3] := @DsExpressions.TCompiler.CompileGreater;
  Keep[4] := @DsExpressions.TCompiler.CompileGreaterEqual;
  Keep[5] := @DsExpressions.TCompiler.CompileNotEqual;
end.
