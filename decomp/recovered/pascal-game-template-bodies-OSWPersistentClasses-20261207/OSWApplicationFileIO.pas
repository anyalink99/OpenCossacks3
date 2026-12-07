unit OSWApplicationFileIO;
{ Companion of the OSWPersistentClasses source revision: the file-IO manager unit's file-stream factory (native
  0x4C32FC, called by TPersistentObject.SaveToFile/LoadFromFile) as the boundary dep_004C32FC (name not evidenced;
  not installed here). }
interface
uses Classes;
function dep_004C32FC(const FileName: AnsiString; Mode: Word; Option: Boolean = False): TStream;
implementation
function dep_004C32FC(const FileName: AnsiString; Mode: Word; Option: Boolean): TStream; begin Result := nil; end;
end.
