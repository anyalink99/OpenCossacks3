unit GB0060487C;
{$G+}
interface
uses GC0060487C;
type
TW = class(TObject)
  procedure dep_0042C238(A: Integer);
  procedure dep_0042BA14(B: Boolean);
  procedure dep_0042B928(const Buf; Count: Integer);
  procedure dep_0042C0E4(V: Extended);
end;
TV0060487C = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TVec4;
  F1C: TVec4;
  F2C: TVec4;
  F3C: Single;
  procedure M(W: TW);
end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
procedure TW.dep_0042C238(A: Integer); begin end;
procedure TW.dep_0042BA14(B: Boolean); begin end;
procedure TW.dep_0042B928(const Buf; Count: Integer); begin end;
procedure TW.dep_0042C0E4(V: Extended); begin end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
procedure TV0060487C.M(W: TW);
var B: Boolean;
begin
  W.dep_0042C238(0);
  if FC.dep_004A3830(dep_008F4B34) and F2C.dep_004A3830(dep_008F4B34) and
     F1C.dep_004A3830(dep_004A21E8(1, 1, 1, 0)) and (F3C = 0) then
    B := False
  else
    B := True;
  W.dep_0042BA14(B);
  if B then
  begin
    W.dep_0042B928(FC, 16);
    W.dep_0042B928(F2C, 16);
    W.dep_0042B928(F1C, 16);
    W.dep_0042C0E4(F3C);
  end;
end;
end.
