unit GB00743EA0;
interface
type
TV00743EA0 = class;
TW00743EA0_1 = class;
TV00743EA0 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00743EA0_1;
  function dep_00743DE8(P0: Integer): Integer;
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_00743EA0(A: Integer; B: Byte);
end;
TW00743EA0_1 = class(TObject)
  procedure dep_0089E128(P0: Integer);
end;
implementation
function TV00743EA0.dep_00743DE8(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00743EA0.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TW00743EA0_1.dep_0089E128(P0: Integer);
begin end;
procedure TV00743EA0.sub_00743EA0(A: Integer; B: Byte);
var T0: Integer;
begin
  if B = 1 then begin
T0 := dep_00743DE8(A);
if T0 >= 0 then begin
FA0.dep_0089E128(T0);
end;
end;
  dep_00890834(A, B);
end;
end.
