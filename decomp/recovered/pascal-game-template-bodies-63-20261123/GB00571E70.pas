unit GB00571E70;
interface
type
TV00571E70 = class;
TW00571E70_1 = class;
TW00571E70_2 = class;
TV00571E70 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..3] of Byte;
  F10: Integer;
  Pad2: array[0..788] of Byte;
  F329: Byte;
  F32A: Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: TObject); virtual;
  procedure dep_005721CC;
  procedure sub_00571E70(A: TW00571E70_1);
end;
TW00571E70_1 = class(TObject)
  function dep_0040D1C0: AnsiString;
  function dep_004C32FC(P0: Integer; P1: Byte): TW00571E70_2;
end;
TW00571E70_2 = class(TObject)

end;
implementation
procedure TV00571E70.V0;
begin end;
procedure TV00571E70.V1;
begin end;
procedure TV00571E70.V2;
begin end;
procedure TV00571E70.V3;
begin end;
procedure TV00571E70.V4;
begin end;
procedure TV00571E70.V5;
begin end;
procedure TV00571E70.V6;
begin end;
procedure TV00571E70.V7;
begin end;
procedure TV00571E70.V8(P0: TObject);
begin end;
procedure TV00571E70.dep_005721CC;
begin end;
function TW00571E70_1.dep_0040D1C0: AnsiString;
begin Result := ''; end;
function TW00571E70_1.dep_004C32FC(P0: Integer; P1: Byte): TW00571E70_2;
begin Result := nil; end;
procedure TV00571E70.sub_00571E70(A: TW00571E70_1);
var L8: TW00571E70_2;
begin
  dep_005721CC;
  F8 := A.dep_0040D1C0;
  L8 := A.dep_004C32FC(0, F329);
  try
V8(L8);
finally
if F10 = 0 then begin
L8.Free;
end else begin
F32A := 1;
end;
end;
end;
end.
