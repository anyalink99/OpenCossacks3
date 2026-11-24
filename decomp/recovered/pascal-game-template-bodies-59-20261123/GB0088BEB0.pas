unit GB0088BEB0;
interface
type TD004E99CC = class(TObject) constructor dep_004E99CC(P0: TObject; P1: Integer; P2: Integer; P3: Integer); end; TD004E99CCC = class of TD004E99CC;
type
TV0088BEB0 = class;
TP0088BEB0 = class(TObject) constructor Create; end;
TV0088BEB0 = class(TP0088BEB0)
  Pad0: array[0..7] of Byte;
  FC: TD004E99CC;
  F10: TD004E99CC;
  F14: Single;
  F18: Integer;
  Pad1: array[0..3] of Byte;
  F20: Single;
  Pad2: array[0..3] of Byte;
  F28: Single;
  constructor Create;
end;
var dep_004E6CA4: TD004E99CCC;
var dep_008FBD00: Integer;
implementation
constructor TD004E99CC.dep_004E99CC(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
begin end;
constructor TP0088BEB0.Create;
begin end;
constructor TV0088BEB0.Create;
begin
  inherited Create;
  FC := dep_004E6CA4.dep_004E99CC(Self, dep_008FBD00, 0, 0);
  F10 := dep_004E6CA4.dep_004E99CC(Self, dep_008FBD00, 0, 0);
  F14 := 1.0;
  F18 := 1065353216;
  F20 := 1.0;
  F28 := 0.0;
end;
end.
