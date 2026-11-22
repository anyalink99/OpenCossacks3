library Probe;
uses SysUtils,Classes,RegExpr;
var Keep:array[0..1]of Pointer;O:TRegExpr;S:AnsiString;B:Boolean;I:Integer;
begin
 Keep[0]:=Pointer(TRegExpr);Keep[1]:=Pointer(ERegExpr);
 if ParamCount=-1 then begin
  O:=TRegExpr.Create;
  O.Expression:='a';O.InputString:='a';
  B:=O.Exec('a');B:=O.ExecNext;I:=O.SubExprMatchCount;
  S:=O.Match[0];I:=O.MatchPos[0];I:=O.MatchLen[0];S:=O.Substitute('$0');
  O.Free;
 end;
end.
