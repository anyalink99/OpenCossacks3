unit GB005F4BB8;
interface
type
TF = class(TObject) Pad0: array[0..$20-5] of Byte; F20: Single; end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TF;
  Pad1: array[0..$F8-$48-1] of Byte;
  FF8: Single;
  Pad2: array[0..$190-$FC-1] of Byte;
  F190: Integer;
  Pad3: array[0..$274-$194-1] of Byte;
  F274: Integer;
  F278: Integer;
  F27C: Integer;
  function dep_005F5AE4: Integer;
  function sub_005F4BB8(Y: Integer): Integer;
end;
function dep_004A698C(S: Single): Integer;
type TXV = class(TObject) Pad0: array[0..$278-5] of Byte; G278: Integer; end;
implementation
function TX.dep_005F5AE4: Integer; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function TX.sub_005F4BB8(Y: Integer): Integer;
var M: Integer;
begin
  Self := Self;
  Self := Self;
  Y := Y + F190;
  Y := dep_004A698C((Y - F44.F20) / (F27C * FF8)) + TXV(Self).G278;
  M := F278;
  if M > Y then
    Y := M
  else if Y > M * 1 + F274 - 1 then
    Y := M * 1 + F274 - 1;
  if Y < 0 then
    Y := -1
  else if Y >= dep_005F5AE4 then
    Y := dep_005F5AE4 - 1;
  Result := Y;
end;
end.
