unit GB008EDE4C;
interface
type
TV = class(TObject)
  Pad0: array[0..$374-5] of Byte;
  F374, F378, F37C, F380, F384: Integer;
  procedure sub_008EDE4C;
end;
function dep_0040C758(V: Integer): AnsiString;
procedure dep_00440B90(const S: AnsiString);
implementation
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure dep_00440B90(const S: AnsiString); begin end;
procedure TV.sub_008EDE4C;
begin
  dep_00440B90(' CPU: ' + dep_0040C758(F374) + ' RAM: ' + dep_0040C758(F378) + ' VideoInd: ' + dep_0040C758(F37C) +
    ' VideoPoint: ' + dep_0040C758(F380) + ' dVideoPointSM20: ' + dep_0040C758(F384));
end;
end.
