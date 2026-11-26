unit GB0087BE0C;
//va=87BE0C
//size=201
//sym=TX.sub_0087BE0C
//keep=@TX.sub_0087BE0C
interface
type
TG = record A, B: Integer; end;
PG = ^TG;
TX = class(TObject)
  Pad0: array[0..$E6-5] of Byte;
  FE6: Byte;
  FE7: Byte;
  FE8: string;
  procedure sub_0087BE0C(const Name: string; Value: string);
end;
var dep_008FC658: PG; dep_008FC288: PG;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_00895358(const G: TG; K: Integer; const V: string; D: Integer): Byte;
implementation
function dep_00895358(const G: TG; K: Integer; const V: string; D: Integer): Byte; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_0087BE0C(const Name: string; Value: string);
begin
  if dep_0040BE30(Name, 'BlendingMode') then
    FE6 := dep_00895358(dep_008FC658^, 5, Value, FE6)
  else if dep_0040BE30(Name, 'LibMaterialName') then
    FE8 := Value
  else if dep_0040BE30(Name, 'SpritesPerTexture') then
    FE7 := dep_00895358(dep_008FC288^, 1, Value, FE7);
end;
end.
