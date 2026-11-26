unit GB006D3940;
//va=6D3940
//size=233
//sym=TX.sub_006D3940
//keep=@TX.sub_006D3940
interface
type
TG = record A, B: Integer; end;
PG = ^TG;
TX = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
  Pad1: array[0..$74-$12-1] of Byte;
  F74: Byte;
  F75: Byte;
  procedure dep_006D2BE8(const V: string);
  procedure sub_006D3940(const Name: string; Value: string);
end;
var dep_008FC114: PG; dep_008FC658: PG; dep_008FC26C: PG;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_00895358(const G: TG; K: Integer; const V: string; D: Integer): Byte;
implementation
procedure TX.dep_006D2BE8(const V: string); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_00895358(const G: TG; K: Integer; const V: string; D: Integer): Byte; begin Result := 0; end;
procedure TX.sub_006D3940(const Name: string; Value: string);
begin
  if dep_0040BE30(Name, 'LibMaterialName') then
    dep_006D2BE8(Value)
  else if dep_0040BE30(Name, 'MapTexCoordMode') then
    F11 := dep_00895358(dep_008FC114^, 5, Value, F11)
  else if dep_0040BE30(Name, 'BlendingMode') then
    F74 := dep_00895358(dep_008FC658^, 5, Value, F74)
  else if dep_0040BE30(Name, 'FaceCulling') then
    F75 := dep_00895358(dep_008FC26C^, 2, Value, F75);
end;
end.
