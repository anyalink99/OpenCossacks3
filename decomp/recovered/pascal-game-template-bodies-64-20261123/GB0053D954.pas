unit GB0053D954;
interface
type TS8 = set of 0..7;
type TD004E99CC = class(TObject) constructor dep_004E99CC(P0: TObject; P1: Integer; P2: Integer; P3: Integer); end; TD004E99CCC = class of TD004E99CC;
type
TV0053D954 = class;
TP0053D954 = class(TObject) constructor Create; end;
TV0053D954 = class(TP0053D954)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..118] of Byte;
  FB4: TD004E99CC;
  constructor Create;
end;
const dep_0053D9B4: Byte = 9;
var dep_004E6CA4: TD004E99CCC;
var dep_008FCE14: Integer;
implementation
constructor TD004E99CC.dep_004E99CC(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
begin end;
constructor TP0053D954.Create;
begin end;
constructor TV0053D954.Create;
begin
  inherited Create;
  F3C := Byte(TS8(F3C) + TS8(dep_0053D9B4));
  FB4 := dep_004E6CA4.dep_004E99CC(Self, dep_008FCE14, 0, 0);
end;
end.
