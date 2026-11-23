unit GB00851FEC;
interface
type
TW00851FEC_0 = class;
TV00851FEC = class;
TW00851FEC_2 = class;
TW00851FEC_3 = class;
TW00851FEC_4 = class;
TW00851FEC_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00851FEC_2;
  F1C: TW00851FEC_3;
  procedure dep_00853448;
end;
TV00851FEC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00851FEC_0;
  Pad1: array[0..3] of Byte;
  F10: TW00851FEC_4;
  procedure dep_0085208C;
  procedure sub_00851FEC;
end;
TW00851FEC_2 = class(TObject)
  function dep_004056C0: Integer;
end;
TW00851FEC_3 = class(TObject)
  function dep_004056C0: Integer;
end;
TW00851FEC_4 = class(TObject)
  procedure dep_00854A08(P0: TObject);
  procedure dep_00854A64(P0: TObject);
end;
implementation
procedure TW00851FEC_0.dep_00853448;
begin end;
procedure TV00851FEC.dep_0085208C;
begin end;
function TW00851FEC_2.dep_004056C0: Integer;
begin Result := 0; end;
function TW00851FEC_3.dep_004056C0: Integer;
begin Result := 0; end;
procedure TW00851FEC_4.dep_00854A08(P0: TObject);
begin end;
procedure TW00851FEC_4.dep_00854A64(P0: TObject);
begin end;
procedure TV00851FEC.sub_00851FEC;
begin
  F8.dep_00853448;
  if F8.F18.dep_004056C0 > 0 then begin
if F8.F1C.dep_004056C0 > 0 then begin
F10.dep_00854A08(F8.F18);
F10.dep_00854A64(F8.F1C);
end;
end;
  dep_0085208C;
end;
end.
