unit GB00833DF0;
interface
type
TV00833DF0 = class;
TW00833DF0_1 = class;
TW00833DF0_2 = class;
TP00833DF0 = class(TObject) constructor Create; end;
TV00833DF0 = class(TP00833DF0)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..98] of Byte;
  FA0: TW00833DF0_1;
  Pad2: array[0..35] of Byte;
  FC8: AnsiString;
  procedure dep_00879250(P0: Single);
  constructor Create;
end;
TW00833DF0_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00833DF0_2;
  function dep_004EF108: Integer;
end;
TW00833DF0_2 = class(TObject)
  procedure dep_004EA058(P0: Byte);
end;
const dep_00833E68: Byte = 1;
procedure dep_004EA058(P0: Integer; P1: Byte);
implementation
procedure TV00833DF0.dep_00879250(P0: Single);
begin end;
function TW00833DF0_1.dep_004EF108: Integer;
begin Result := 0; end;
procedure TW00833DF0_2.dep_004EA058(P0: Byte);
begin end;
procedure dep_004EA058(P0: Integer; P1: Byte);
begin end;
constructor TP00833DF0.Create;
begin end;
constructor TV00833DF0.Create;
begin
  inherited Create;
  FC8 := '';
  dep_00879250(1.0);
  dep_004EA058(FA0.dep_004EF108, 1);
  FA0.F18.dep_004EA058(1);
  F3C := dep_00833E68;
end;
end.
