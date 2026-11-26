unit GB005BB228;
interface
type
TQ = class(TObject) public
  FPad: array[0..$13] of Byte; F18: Byte;
end;
TD0089DD0C = class(TQ) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP005BB228 = class(TObject) public
  FPad: array[0..10] of Byte; F0F: Byte; FPad2: array[0..$2F] of Byte;
  constructor Create(S: Boolean);
  procedure dep_0042E0D4(B: Boolean);
  procedure dep_0042E2EC;
end;
TSendDataThread = class(TP005BB228) public
  F40: TQ; F44: Integer; F48: Integer;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TP005BB228.Create(S: Boolean); begin end;
procedure TP005BB228.dep_0042E0D4(B: Boolean); begin end;
procedure TP005BB228.dep_0042E2EC; begin end;
constructor TSendDataThread.Create;
begin
  inherited Create(True);
  F40 := dep_0089D1DC.dep_0089DD0C;
  F40.F18 := 0;
  dep_0042E0D4(True);
  F0F := 0;
  F48 := 10;
  dep_0042E2EC;
end;
end.
