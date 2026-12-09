unit OSWApplicationFileIO;
{ OSWVFOBuildList revision companion (wave 14 ANON15): the native unit OSWApplicationFileIO as far as this layer needs
  it, joined from two accepted declarations:
  * TDataFile, the parent of TVectorFile, with the fields of class-metadata-witness-6 (FOwner is evidenced by the
    installed constructor and GetOwner, FResourceName by the native InitTable: a String at offset 8; names of the
    GLScene ancestor ApplicationFileIO.TDataFile); methods are outside this description;
  * the file-stream factory 0x4C32FC as the boundary dep_004C32FC of the OSWPersistentClasses source revision's
    companion (name not evidenced; called by TPersistentObject.SaveToFile/LoadFromFile, not installed here). }
interface
uses Classes;
type
  TDataFile = class(TPersistent)
  private
    FOwner: TPersistent;
    FResourceName: String;
  end;

function dep_004C32FC(const FileName: AnsiString; Mode: Word; Option: Boolean = False): TStream;
implementation
function dep_004C32FC(const FileName: AnsiString; Mode: Word; Option: Boolean): TStream; begin Result := nil; end;
end.
