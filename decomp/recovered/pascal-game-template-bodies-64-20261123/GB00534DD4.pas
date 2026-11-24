unit GB00534DD4;
interface
type TD0043C67C = class(TObject) constructor dep_0043C67C; end; TD0043C67CC = class of TD0043C67C;
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV00534DD4 = class;
TP00534DD4 = class(TObject) constructor Create(P0: Integer; P1: Integer; P2: Integer); end;
TV00534DD4 = class(TP00534DD4)
  Pad0: array[0..59] of Byte;
  F40: TD0043C67C;
  F44: TD00404544;
  F48: Byte;
  constructor Create(A: Integer; S0: Integer; S1: Integer);
end;
var dep_0043C4E4: TD0043C67CC;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TD0043C67C.dep_0043C67C;
begin end;
constructor TP00534DD4.Create(P0: Integer; P1: Integer; P2: Integer);
begin end;
constructor TV00534DD4.Create(A: Integer; S0: Integer; S1: Integer);
begin
  F40 := dep_0043C4E4.dep_0043C67C;
  F44 := dep_004229D8.dep_00404544;
  F48 := 0;
  inherited Create(A, S0, S1);
end;
end.
