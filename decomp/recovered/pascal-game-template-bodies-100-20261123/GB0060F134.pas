unit GB0060F134;
interface
type
TS = set of 0..7;
var
  dep_009044D0: array[0..255] of WideString;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_0053E138(const A, B, C: WideString; S: TS; X: Integer): WideString;
procedure sub_0060F134(A, B, C, D: Integer); stdcall;
implementation
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_0053E138(const A, B, C: WideString; S: TS; X: Integer): WideString; begin end;
procedure sub_0060F134(A, B, C, D: Integer); stdcall;
begin
  A := dep_004A6E54(A, 0, 255);
  B := dep_004A6E54(B, 0, 255);
  C := dep_004A6E54(C, 0, 255);
  D := dep_004A6E54(D, 0, 255);
  dep_009044D0[A] := dep_0053E138(dep_009044D0[B], dep_009044D0[C], dep_009044D0[D], [0], 0);
end;
end.
