unit GB0072489C;
//SYM TX.sub_0072489C
interface
type
TBArr = array[0..100000] of Byte;
PBArr = ^TBArr;
TPArr = array[0..100000] of PBArr;
PPArr = ^TPArr;
TF = class(TObject) Pad: array[4..$117] of Byte; F118: Single; end;
TG = class(TObject)
  Pad: array[4..$D3] of Byte; FD4: Integer; FD8: Integer; Pad2: array[$DC..$E7] of Byte; FE8: TF;
end;
TX = class(TObject)
  Pad: array[4..$B3] of Byte; FB4: PPArr; FB8: PPArr;
  function dep_0071D89C: TG;
  procedure sub_0072489C(A, B: Single);
end;
function dep_00439FEC(X: Extended): Integer;
implementation
function TX.dep_0071D89C: TG; begin Result := nil; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
procedure TX.sub_0072489C(A, B: Single);
var W, H, R: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  R := dep_00439FEC(dep_0071D89C.FE8.F118);
  FB8^[dep_00439FEC(A) + R + W div 2]^[dep_00439FEC(B) + R + H div 2] := 1;
  FB4^[dep_00439FEC(A) + R + W div 2]^[dep_00439FEC(B) + R + H div 2] := 1;
end;
end.
