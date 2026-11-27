unit GB0060529C;
interface
type
TItem = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Single;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00604B34(I: Integer): TItem;
end;
TV0060529C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TL;
  F18: Double;
  F20: Double;
  Pad1: array[0..7] of Byte;
  F30: TObject;
  function dep_00605164(A, B: TItem): Single;
  procedure dep_006056D8(I: Integer);
  procedure sub_0060529C(D: Double);
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00604B34(I: Integer): TItem; begin Result := nil; end;
function TV0060529C.dep_00605164(A, B: TItem): Single; begin Result := 0; end;
procedure TV0060529C.dep_006056D8(I: Integer); begin end;
procedure TV0060529C.sub_0060529C(D: Double);
var L: Double; S: Single; Found: Boolean; W: Double; I: Integer;
  procedure dep_00605194(A: TObject; K: Integer; X, Y: Double);
  begin
    if Self = nil then ;
  end;
begin
  I := 1;
  if (F18 = 0) or (F18 > D) then
    F18 := D;
  F20 := D;
  L := F18;
  Found := False;
  while I < F14.dep_00425DDC do
  begin
    S := dep_00605164(F14.dep_00604B34(I), F14.dep_00604B34(I - 1));
    W := S / F14.dep_00604B34(I - 1).F3C;
    if L + W >= D then
    begin
      dep_00605194(F30, I - 1, W, D - L);
      Found := True;
      Break;
    end;
    Inc(I);
    L := L + W;
  end;
  if not Found then
  begin
    dep_00605194(F30, F14.dep_00425DDC - 1, 1, 0);
    dep_006056D8(0);
  end;
end;
end.
