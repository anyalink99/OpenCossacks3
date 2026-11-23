unit GB0085637C;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type TD00858E14 = class(TObject) constructor dep_00858E14; end; TD00858E14C = class of TD00858E14;
type TD00853EBC = class(TObject) constructor dep_00853EBC; end; TD00853EBCC = class of TD00853EBC;
type
TV0085637C = class;
TP0085637C = class(TObject) constructor Create; end;
TV0085637C = class(TP0085637C)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..178] of Byte;
  FF0: Integer;
  FF4: TD00853EBC;
  Pad2: array[0..115] of Byte;
  F16C: TD0089DD0C;
  F170: Byte;
  Pad3: array[0..6] of Byte;
  F178: AnsiString;
  F17C: AnsiString;
  F180: AnsiString;
  Pad4: array[0..7] of Byte;
  F18C: TD00858E14;
  procedure dep_00856080;
  procedure dep_00855D5C;
  procedure dep_00855D90;
  procedure dep_008574A4(P0: Integer; P1: Integer);
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
var dep_00857D00: TD00858E14C;
var dep_008535C4: TD00853EBCC;
implementation
constructor TD00853EBC.dep_00853EBC;
begin end;
constructor TD00858E14.dep_00858E14;
begin end;
constructor TD0089DD0C.dep_0089DD0C;
begin end;
procedure TV0085637C.dep_00856080;
begin end;
procedure TV0085637C.dep_00855D5C;
begin end;
procedure TV0085637C.dep_00855D90;
begin end;
procedure TV0085637C.dep_008574A4(P0: Integer; P1: Integer);
begin end;
constructor TP0085637C.Create;
begin end;
constructor TV0085637C.Create;
begin
  inherited Create;
  F3C := 2;
  F16C := dep_0089D1DC.dep_0089DD0C;
  F18C := dep_00857D00.dep_00858E14;
  FF4 := dep_008535C4.dep_00853EBC;
  FF0 := 0;
  dep_00856080;
  dep_00855D5C;
  dep_00855D90;
  dep_008574A4(512, 512);
  F170 := 0;
  F178 := '';
  F17C := '';
  F180 := '';
end;
end.
