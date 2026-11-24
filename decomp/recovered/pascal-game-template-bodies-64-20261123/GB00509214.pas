unit GB00509214;
interface
type TS8 = set of 0..7;
type TD004FAC98 = class(TObject) constructor dep_004FAC98(P0: TObject); end; TD004FAC98C = class of TD004FAC98;
type TD004F8B14 = class(TObject) constructor dep_004F8B14(P0: TObject); end; TD004F8B14C = class of TD004F8B14;
type TD00890888 = class(TObject) constructor dep_00890888(P0: TObject; P1: Integer; P2: Integer); end; TD00890888C = class of TD00890888;
type
TV00509214 = class;
TP00509214 = class(TObject) constructor Create; end;
TV00509214 = class(TP00509214)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..118] of Byte;
  FB4: Integer;
  Pad2: array[0..11] of Byte;
  FC4: Byte;
  Pad3: array[0..1] of Byte;
  FC7: Byte;
  FC8: TD00890888;
  Pad4: array[0..7] of Byte;
  FD4: TD004FAC98;
  FD8: TD004F8B14;
  constructor Create;
end;
const dep_005092C8: Byte = 2;
var dep_004F608C: TD004FAC98C;
var dep_004F5EC0: TD004F8B14C;
const dep_005092CC: Byte = 0;
var dep_00890314: TD00890888C;
var dep_008FC6C8: Integer;
implementation
constructor TD00890888.dep_00890888(P0: TObject; P1: Integer; P2: Integer);
begin end;
constructor TD004F8B14.dep_004F8B14(P0: TObject);
begin end;
constructor TD004FAC98.dep_004FAC98(P0: TObject);
begin end;
constructor TP00509214.Create;
begin end;
constructor TV00509214.Create;
begin
  inherited Create;
  F3C := Byte(TS8(F3C) + TS8(dep_005092C8));
  if FD4 = nil then begin
FD4 := dep_004F608C.dep_004FAC98(Self);
end;
  if FD8 = nil then begin
FD8 := dep_004F5EC0.dep_004F8B14(Self);
end;
  FC4 := 1;
  FC7 := dep_005092CC;
  FB4 := -1082130432;
  FC8 := dep_00890314.dep_00890888(Self, dep_008FC6C8, 0);
end;
end.
