unit GB0071830C;
//sym GB0071830C
{$G+}
interface
uses GC0071830C;
var dep_008FA50C: Boolean;
  dep_008FA504: Integer;
function dep_00891E10(const S: AnsiString; var X: Integer): Boolean;
procedure sub_0071830C;
implementation
function dep_00891E10(const S: AnsiString; var X: Integer): Boolean; begin Result := False; end;
procedure sub_0071830C;
begin end;
initialization
  dep_008FA50C := False;
  if not dep_00891E10(dep_00900034.dep_0047CF44, dep_008FA504) then
    dep_00891E10('editor.exe', dep_008FA504);
end.
