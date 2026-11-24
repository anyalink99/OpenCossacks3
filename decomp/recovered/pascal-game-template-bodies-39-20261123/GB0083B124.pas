unit GB0083B124;
interface
type TD00849FCC = class(TObject) constructor dep_00849FCC(P0: Integer; P1: Integer); end; TD00849FCCC = class of TD00849FCC;
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV0083B124 = class;
TP0083B124 = class(TObject) constructor Create; end;
TV0083B124 = class(TP0083B124)
  Pad0: array[0..27] of Byte;
  F20: TD00849FCC;
  Pad1: array[0..7] of Byte;
  F2C: TD00404544;
  Pad2: array[0..3] of Byte;
  F34: TD00404544;
  procedure dep_0083B118(P0: Byte);
  constructor Create;
end;
var dep_00849924: TD00849FCCC;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TD00849FCC.dep_00849FCC(P0: Integer; P1: Integer);
begin end;
procedure TV0083B124.dep_0083B118(P0: Byte);
begin end;
constructor TP0083B124.Create;
begin end;
constructor TV0083B124.Create;
begin
  inherited Create;
  F20 := dep_00849924.dep_00849FCC(0, 0);
  F2C := dep_004229D8.dep_00404544;
  F34 := dep_004229D8.dep_00404544;
  dep_0083B118(1);
end;
end.
