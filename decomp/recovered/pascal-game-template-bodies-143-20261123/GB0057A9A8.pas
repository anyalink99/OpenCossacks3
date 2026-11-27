unit GB0057A9A8;
interface
type
TVideoMode = packed record
  Width: Word;
  Height: Word;
  ColorDepth: Word;
  Description: AnsiString;
end;
var
  dep_00903874: array of TVideoMode;
  dep_008F7020: Integer;
procedure dep_0057A958;
procedure sub_0057A9A8;
implementation
procedure dep_0057A958; begin end;
procedure sub_0057A9A8;
begin end;
initialization
finalization
  if dep_008F7020 <> 0 then dep_0057A958;
end.
