unit GB008574A4;
interface
type
TV008574A4 = class(TObject)
  Pad0: array[0..339] of Byte;
  F158: Integer;
  F15C: Integer;
  procedure dep_00855F00;
  procedure dep_00855EC4;
  procedure M(W, H: Integer);
end;
function dep_004A69D8(X: Extended): Extended;
implementation
function dep_004A69D8(X: Extended): Extended; begin Result := 0; end;
procedure TV008574A4.dep_00855F00; begin end;
procedure TV008574A4.dep_00855EC4; begin end;
procedure TV008574A4.M(W, H: Integer);
begin
  if (W <> F158) or (H <> F15C) then
    if dep_004A69D8(Ln(W) / Ln(2)) = 0 then
      if dep_004A69D8(Ln(H) / Ln(2)) = 0 then
      begin
        F158 := W;
        F15C := H;
        dep_00855F00;
        dep_00855EC4;
      end;
end;
end.
