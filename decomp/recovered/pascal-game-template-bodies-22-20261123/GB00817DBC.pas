unit GB00817DBC;
interface
type
TV00817DBC = class;
TW00817DBC_1 = class;
TW00817DBC_2 = class;
TV00817DBC = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW00817DBC_1;
  procedure dep_008133C8(P0: Integer);
  procedure dep_008185F0;
  procedure sub_00817DBC(A: Integer);
end;
TW00817DBC_1 = class(TObject)
  function dep_0082E3DC: Integer;
  function dep_0082E2F4(P0: Integer): TW00817DBC_2;
end;
TW00817DBC_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
implementation
procedure TV00817DBC.dep_008133C8(P0: Integer);
begin end;
procedure TV00817DBC.dep_008185F0;
begin end;
function TW00817DBC_1.dep_0082E3DC: Integer;
begin Result := 0; end;
function TW00817DBC_1.dep_0082E2F4(P0: Integer): TW00817DBC_2;
begin Result := nil; end;
procedure TV00817DBC.sub_00817DBC(A: Integer);
begin
  FA4 := TW00817DBC_1(A);
  if FA4.dep_0082E3DC > 0 then begin
dep_008133C8(FA4.dep_0082E2F4(0).F10);
end;
  dep_008185F0;
end;
end.
