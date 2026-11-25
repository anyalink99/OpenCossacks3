//binds {"GB0087E9D0.TP0087E9D0.Create": 5032356}
unit GB0087E9D0;
{$G+}
interface
uses GC0087E9D0;
type
TP0087E9D0 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD00890888 = class(TObject)
  constructor dep_00890888(AOwner: TObject; const R: TR0087E9D0; N: Integer);
end; TD00890888C = class of TD00890888;
TD004E9988 = class(TObject)
  constructor dep_004E9988(AOwner: TObject);
  procedure dep_004E9A58(const R: TR0087E9D0);
  procedure dep_004E9A9C(A: Integer; B: Single);
end; TD004E9988C = class of TD004E9988;
TV0087E9D0 = class(TP0087E9D0)
  Pad0: array[0..$14-5] of Byte;
  F14: TD00890888;
  F18: Pointer;
  F1C: TD00890888;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: TD004E9988;
  F34: TD004E9988;
  F38: TD004E9988;
  F3C: Boolean;
  F3D: Boolean;
  F3E: Boolean;
  F3F: Boolean;
  Pad1: array[0..7] of Byte;
  F48: Byte;
  F49: Byte;
  F4C: AnsiString;
  constructor Create(AOwner: TObject);
end;
var dep_00890314: TD00890888C; dep_004E6CA4: TD004E9988C;
function dep_004A21E8(A, B, C, D: Single): TR0087E9D0;
implementation
constructor TP0087E9D0.Create(AOwner: TObject);
begin end;
constructor TD00890888.dep_00890888(AOwner: TObject; const R: TR0087E9D0; N: Integer); begin end;
constructor TD004E9988.dep_004E9988(AOwner: TObject); begin end;
procedure TD004E9988.dep_004E9A58(const R: TR0087E9D0); begin end;
procedure TD004E9988.dep_004E9A9C(A: Integer; B: Single); begin end;
function dep_004A21E8(A, B, C, D: Single): TR0087E9D0; begin Result.A := 0; end;
constructor TV0087E9D0.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F18 := nil;
  F14 := dep_00890314.dep_00890888(Self, dep_004A21E8(0, 1, 0, 0), 2);
  F1C := dep_00890314.dep_00890888(Self, dep_004A21E8(0, 0, 0, 0), 2);
  F20 := 0.2;
  F24 := 0.05;
  F28 := 0;
  F2C := 1;
  F30 := dep_004E6CA4.dep_004E9988(Self);
  F30.dep_004E9A58(dep_008F590C);
  F34 := dep_004E6CA4.dep_004E9988(Self);
  F34.dep_004E9A58(dep_008F598C);
  F34.dep_004E9A9C(3, 0);
  F38 := dep_004E6CA4.dep_004E9988(Self);
  F38.dep_004E9A58(dep_008F590C);
  F3C := True;
  F3D := True;
  F3E := False;
  F3F := True;
  F4C := '';
  F48 := 0;
  F49 := 2;
end;
end.
