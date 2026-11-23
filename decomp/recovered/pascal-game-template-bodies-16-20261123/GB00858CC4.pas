unit GB00858CC4;
interface
type
TV00858CC4 = class;
TW00858CC4_1 = class;
TV00858CC4 = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..11] of Byte;
  F18: Integer;
  Pad1: array[0..11] of Byte;
  F28: Integer;
  Pad2: array[0..11] of Byte;
  F38: Integer;
  procedure sub_00858CC4(A: TW00858CC4_1);
end;
TW00858CC4_1 = class(TObject)
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_008972DC(const P0: AnsiString; var P1; P2: Integer);
end;
implementation
procedure TW00858CC4_1.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW00858CC4_1.dep_008972DC(const P0: AnsiString; var P1; P2: Integer);
begin end;
procedure TV00858CC4.sub_00858CC4(A: TW00858CC4_1);
begin
  if Pointer(A) = nil then Exit;
  A.dep_008970B0('UIndex', F4);
  A.dep_008972DC('UValue.0', F8, 4);
  A.dep_008972DC('UValue.1', F18, 4);
  A.dep_008972DC('UValue.2', F28, 4);
  A.dep_008972DC('UValue.3', F38, 4);
end;
end.
