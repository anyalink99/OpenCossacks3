unit GB0087F1F4;
//sym TX.sub_0087F1F4
interface
type
TStrArr = array[Byte] of AnsiString;
PStrArr = ^TStrArr;
TX = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48: Byte;
  F49: Byte;
  F4C: AnsiString;
  function sub_0087F1F4(const Name: AnsiString): AnsiString;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
var dep_008FC658: PStrArr;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0087F1F4(const Name: AnsiString): AnsiString;
begin
  if dep_0040BE30(Name, 'CoreBlendingMode') then
    Result := dep_008FC658^[F48]
  else if dep_0040BE30(Name, 'GlowBlendingMode') then
    Result := dep_008FC658^[F49]
  else if dep_0040BE30(Name, 'OnCalcPointState') then
    Result := F4C
  else
    Result := '';
end;
end.
