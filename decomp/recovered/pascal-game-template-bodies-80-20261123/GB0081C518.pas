unit GB0081C518;
//M TX.sub_0081C518
interface
type
TX = class(TObject)
  Pad0: array[0..$B4-$4-1] of Byte;
  FB4: Integer;
  FB8: Integer;
  Pad1: array[0..$18C-$BC-1] of Byte;
  F18C: Boolean;
  procedure sub_0081C518(W, H: Integer);
end;
function dep_004A69D8(X: Extended): Extended;
implementation
function dep_004A69D8(X: Extended): Extended; begin Result := 0; end;
procedure TX.sub_0081C518(W, H: Integer);
begin
  if (W = FB4) and (H = FB8) then Exit;
  if dep_004A69D8(Ln(W) / Ln(2)) <> 0 then Exit;
  if dep_004A69D8(Ln(H) / Ln(2)) <> 0 then Exit;
  FB4 := W;
  FB8 := H;
  F18C := True;
end;
end.
