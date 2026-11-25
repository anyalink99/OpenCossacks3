unit GB005D948C;
interface
type
TS8 = set of 0..31;
TG = class(TObject)
  Pad0: array[0..$8C-$4-1] of Byte;
  F8C: TS8;
  procedure dep_0088F148(B: Byte);
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088F0E0(B: Byte; On: Boolean);
end;
TA = record
  Pad0: array[0..$60-1] of Byte;
  F60: Byte;
  F64: TG;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TV005D948C = class(TObject)
  function dep_00425DDC: Integer;
  procedure dep_005D90C8(var A: TA; I: Integer);
  procedure sub_005D948C(var A: TA);
end;
implementation
procedure TG.dep_0088F148(B: Byte); begin end;
procedure TG.dep_0088F0F0(B: Byte); begin end;
procedure TG.dep_0088F0E0(B: Byte; On: Boolean); begin end;
function TV005D948C.dep_00425DDC: Integer; begin Result := 0; end;
procedure TV005D948C.dep_005D90C8(var A: TA; I: Integer); begin end;
procedure TV005D948C.sub_005D948C(var A: TA);
var B1, B2, B3, B4: Boolean;
  I: Integer;
begin
  if not A.F102 and (dep_00425DDC <> 0) and (A.F60 <> 2) then
  begin
    B1 := 5 in A.F64.F8C;
    B2 := 20 in A.F64.F8C;
    B3 := 8 in A.F64.F8C;
    B4 := 4 in A.F64.F8C;
    A.F64.dep_0088F148(5);
    A.F64.dep_0088F148(20);
    A.F64.dep_0088F148(8);
    A.F64.dep_0088F0F0(4);
    for I := dep_00425DDC - 1 downto 0 do
      dep_005D90C8(A, I);
    A.F64.dep_0088F0E0(5, B1);
    A.F64.dep_0088F0E0(20, B2);
    A.F64.dep_0088F0E0(8, B3);
    A.F64.dep_0088F0E0(4, B4);
  end;
end;
end.
