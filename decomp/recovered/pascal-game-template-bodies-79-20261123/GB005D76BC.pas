unit GB005D76BC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TD004A9B84 = class(TObject)
  Pad0: array[0..$19-$4-1] of Byte;
  F19: Boolean;
  constructor dep_004A9B84;
end;
TD004A9B84C = class of TD004A9B84;
TP005D76BC = class(TObject)
  constructor Create(ItemClass: TClass);
end;
{$A1}
TV005D76BC = class(TP005D76BC)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TObject;
  F1C: Boolean;
  Pad1: array[0..$20-$1D-1] of Byte;
  F20: TVec4;
  F30: TVec4;
  F40: Single;
  F44: Single;
  F48: Single;
  F4C: Single;
  F50: Boolean;
  Pad2: array[0..$54-$51-1] of Byte;
  F54: Single;
  F58: TD004A9B84;
  F5C: TD004A9B84;
  constructor Create(AOwner: TObject);
end;
{$A8}
var
  dep_004A89AC: TD004A9B84C;
  dep_005D66C0: TClass;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
constructor TD004A9B84.dep_004A9B84; begin end;
constructor TP005D76BC.Create(ItemClass: TClass); begin end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
constructor TV005D76BC.Create(AOwner: TObject);
begin
  F18 := AOwner;
  inherited Create(dep_005D66C0);
  F1C := True;
  F20 := dep_004A21E8(1, 0, 0, 0);
  F30 := dep_004A21E8(1, 0, 0, 1);
  F40 := 0.5;
  F44 := 0;
  F48 := 1;
  F4C := 0.5;
  F50 := False;
  F54 := 0.2617994;
  F58 := dep_004A89AC.dep_004A9B84;
  F58.F19 := False;
  F5C := dep_004A89AC.dep_004A9B84;
  F5C.F19 := False;
end;
end.
