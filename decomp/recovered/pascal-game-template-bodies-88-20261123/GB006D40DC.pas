unit GB006D40DC;
interface
type
PStrArr = ^TStrArr;
TStrArr = array[0..255] of AnsiString;
TS = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
  Pad1: array[0..1] of Byte;
  F14: AnsiString;
  Pad2: array[0..$74-$18-1] of Byte;
  F74: Byte;
  F75: Byte;
  procedure sub_006D40DC(const N: AnsiString; var R: AnsiString);
end;
var dep_008FC114: PStrArr;
  dep_008FC658: PStrArr;
  dep_008FC26C: PStrArr;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TS.sub_006D40DC(const N: AnsiString; var R: AnsiString);
begin
  if dep_0040BE30(N, 'LibMaterialName') then R := F14
  else if dep_0040BE30(N, 'MapTexCoordMode') then R := dep_008FC114^[F11]
  else if dep_0040BE30(N, 'BlendingMode') then R := dep_008FC658^[F74]
  else if dep_0040BE30(N, 'FaceCulling') then R := dep_008FC26C^[F75]
  else R := '';
end;
end.
