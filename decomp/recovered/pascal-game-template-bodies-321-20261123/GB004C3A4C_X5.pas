unit GB004C3A4C_X5;
interface
uses SysUtils, Classes;
type
  { OSWPersistentClasses (GLScene PersistentClasses): the list type of FItems/FPaks }
  TPersistentObjectList = class(TPersistent)
  end;
  { _Unit360.TOSWModLibrary (VMT 0x892370, size 0x28) }
  TOSWModLibrary = class(TObject)
  end;
  { _Unit88.TOSWPakCollection (VMT 0x89C098, size 8) }
  TOSWPakCollection = class(TObject)
  private
    FPaks: TPersistentObjectList;      { 04 }
  end;
  { OSWApplicationFileIO.TOSWApplicationFileIO (VMT 0x4C2F0C, size 0x40) }
  TOSWApplicationFileIO = class(TComponent)
  private
    FDlcLibrary: TOSWModLibrary;       { 30 }
    FModLibrary: TOSWModLibrary;       { 34 }
    FPakCollect: TOSWPakCollection;    { 38 }
    FPakPath: AnsiString;              { 3C  cleared by the ctor }
    procedure dep_004C39CC(List: TStrings);
  public
    procedure ScanPaks(const Path: string; Recursive: Boolean);
  published
    property DlcLibrary: TOSWModLibrary read FDlcLibrary;
    property ModLibrary: TOSWModLibrary read FModLibrary;
    property PakCollect: TOSWPakCollection read FPakCollect;
  end;
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer;  { FindFirst wrapper }
function dep_004C31C4(var F: TSearchRec): Integer;  { FindNext wrapper }
procedure dep_004C31CC(var F: TSearchRec);  { FindClose wrapper }

implementation
uses GC004C3A4D_X5;
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer; begin Result := 0; end;
function dep_004C31C4(var F: TSearchRec): Integer; begin Result := 0; end;
procedure dep_004C31CC(var F: TSearchRec); begin end;

procedure TOSWApplicationFileIO.dep_004C39CC(List: TStrings); begin end;

procedure TOSWApplicationFileIO.ScanPaks(const Path: string; Recursive: Boolean);
var
  List: TStringList;

  procedure AddPaks(Dir: string; L: TStrings);
  var
    S: string;
    F: TSearchRec;
  begin
    S := dep_004A17E8(Dir);
    if dep_004C3198(StringReplace(S + PathDelim + '*', PathDelim + PathDelim, PathDelim, [rfReplaceAll, rfIgnoreCase]), -1, F) = 0 then
    begin
      repeat
        if (F.Attr and faDirectory) = faDirectory then
        begin
          if (F.Name <> '.') and (F.Name <> '..') then
            if Recursive then
              AddPaks(S + PathDelim + F.Name + PathDelim, L);
        end
        else if SameText('.pak', ExtractFileExt(F.Name)) then
          L.Add(S + F.Name);
      until dep_004C31C4(F) <> 0;
      dep_004C31CC(F);
    end;
  end;

begin
  FPakPath := Path;
  List := TStringList.Create;
  List.CaseSensitive := False;
  List.Sorted := True;
  List.BeginUpdate;
  AddPaks(Path, List);
  List.EndUpdate;
  dep_004C39CC(List);
  List.Free;
end;
end.
