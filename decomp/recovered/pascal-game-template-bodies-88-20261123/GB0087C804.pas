unit GB0087C804;
interface
type
PStrArr = ^TStrArr;
TStrArr = array[0..255] of AnsiString;
TS = class(TObject)
  Pad0: array[0..$E6-5] of Byte;
  FE6: Byte;
  FE7: Byte;
  FE8: AnsiString;
  procedure sub_0087C804(const N: AnsiString; var R: AnsiString);
end;
var dep_008FC658: PStrArr;
  dep_008FC288: PStrArr;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TS.sub_0087C804(const N: AnsiString; var R: AnsiString);
begin
  if dep_0040BE30(N, 'BlendingMode') then R := dep_008FC658^[FE6]
  else if dep_0040BE30(N, 'LibMaterialName') then R := FE8
  else if dep_0040BE30(N, 'SpritesPerTexture') then R := dep_008FC288^[FE7];
end;
end.
