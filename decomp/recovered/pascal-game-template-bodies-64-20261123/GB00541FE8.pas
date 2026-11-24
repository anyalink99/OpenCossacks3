unit GB00541FE8;
interface
type TS8 = set of 0..7;
type TD00541DF8 = class(TObject) constructor dep_00541DF8(P0: TObject); end; TD00541DF8C = class of TD00541DF8;
type
TV00541FE8 = class;
TP00541FE8 = class(TObject) constructor Create; end;
TV00541FE8 = class(TP00541FE8)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..122] of Byte;
  FB8: TD00541DF8;
  FBC: TD00541DF8;
  FC0: TD00541DF8;
  FC4: TD00541DF8;
  FC8: Byte;
  constructor Create;
end;
const dep_00542084: Byte = 2;
var dep_00541868: TD00541DF8C;
implementation
constructor TD00541DF8.dep_00541DF8(P0: TObject);
begin end;
constructor TP00541FE8.Create;
begin end;
constructor TV00541FE8.Create;
begin
  inherited Create;
  F3C := Byte(TS8(F3C) + TS8(dep_00542084));
  FB8 := dep_00541868.dep_00541DF8(Self);
  FBC := dep_00541868.dep_00541DF8(Self);
  FC0 := dep_00541868.dep_00541DF8(Self);
  FC4 := dep_00541868.dep_00541DF8(Self);
  FC8 := dep_00542084;
end;
end.
