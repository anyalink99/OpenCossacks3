unit GB00726F04;
interface
type
TG = class(TObject)
  procedure dep_0082EE04(X, Y: Integer; C: Single);
end;
TM = class(TObject)
  Pad: array[0..$C8-4-1] of Byte;
  FC8: TG;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TX = class(TObject)
  function dep_0071D89C: TM;
  procedure sub_00726F04(A, B, C: Single);
end;
function dep_00439FEC(X: Extended): Integer;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
procedure TG.dep_0082EE04(X, Y: Integer; C: Single); begin end;
function TX.dep_0071D89C: TM; begin Result := nil; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
procedure TX.sub_00726F04(A, B, C: Single);
var SA: Pointer absolute Self; W, H, X0, Y0, I, J: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  X0 := dep_00439FEC(W div 2 + A);
  Y0 := dep_00439FEC(-B + H div 2);
  for I := 0 to 1 do
    for J := 0 to 1 do
      if dep_004A6B30(I, 0, W) and dep_004A6B30(J, 0, H) then
        dep_0071D89C.FC8.dep_0082EE04(X0 + I, Y0 + J, C);
end;
end.