unit GB00892C68_I4;
{ _Unit360 (OSWMod): the file list of one installed mod - every file under the mod folder except the library's
  mod.ini, sub-folders walked recursively }
interface
uses Classes, SysUtils;
type
  { _Unit360.TOSWModLibrary (Create 0x8933D8, instance size 0x28; strings at +8, +18, +1C, +20) }
  TOSWModLibrary = class(TObject)
  private
    FOwner: TObject;               // 04
    FName: AnsiString;             // 08
    FData: TObject;                // 0C
    FLoaded: Boolean;              // 10
    FChanged: Boolean;             // 11
    FFileCount: Integer;           // 14 sum of the mods' file counts
    FTitle: AnsiString;            // 18
    FPath: AnsiString;             // 1C
    FIniName: AnsiString;          // 20 'mod.ini'
  end;

  { _Unit360.TOSWModLib (Create 0x8929BC, instance size 0x20; fields as in the accepted GB00705024_CL2 view) }
  TOSWModLib = class(TObject)
  private
    FFolder: AnsiString;           // 04
    FPublishedFileID: Int64;       // 08
    FDetails: TObject;             // 10
    FDisabled: Boolean;            // 14
    FFiles: TStringList;           // 18
    FLibrary: TOSWModLibrary;      // 1C
  public
    procedure dep_00892A90;        { clears the file list }
    procedure dep_00892EEC;
    procedure RefreshFiles;
  end;

implementation

uses GC00892C68_I4;

procedure TOSWModLib.dep_00892A90; begin end;
procedure TOSWModLib.dep_00892EEC; begin end;

procedure TOSWModLib.RefreshFiles;

  procedure ScanFolder(Folder: string);
  var
    Path, Mask: string;
    SR: TSearchRec;
  begin
    if Folder = '' then
    begin
      Path := '';
      Mask := FFolder;
    end
    else
    begin
      Path := Folder + '\';
      Mask := FFolder + '\' + Folder;
    end;
    if dep_004C3198(Mask + '\' + '*', -1, SR) = 0 then
    begin
      repeat
        if (SR.Attr and faDirectory) = faDirectory then
        begin
          if (SR.Name <> '.') and (SR.Name <> '..') then
            ScanFolder(Path + SR.Name);
        end
        else
          if not dep_0040BE30(Path + SR.Name, FLibrary.FIniName) then
            FFiles.Add(Path + SR.Name);
      until dep_004C31C4(SR) <> 0;
      dep_004C31CC(SR);
    end;
  end;

begin
  try
    dep_00892A90;
    if FFolder <> '' then
    begin
      ScanFolder('');
      dep_00892EEC;
    end;
  except
  end;
end;

end.
