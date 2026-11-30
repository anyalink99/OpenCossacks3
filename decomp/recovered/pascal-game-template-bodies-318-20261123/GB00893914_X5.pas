unit GB00893914_X5;
{ _Unit360 (OSW mod library): TOSWModLibrary.ScanFolder - rebuilds the list of mods from the subfolders of FPath }

interface

uses SysUtils;

type
  { _Unit360.TOSWModLibrary (VMT 0x892370, size 0x28): the mods of one folder (fields as reconstructed by wave5/CL3) }
  TOSWModLibrary = class(TObject)
  private
    FFindIndex: Integer;               { 04  reset to -1 by 0x893538 }
    FFindName: AnsiString;             { 08  reset to '' by 0x893538 }
    FFindCount: Integer;               { 0C  reset to 0 by 0x893538 }
    FLoading: Boolean;                 { 10  False in the ctor }
    FModified: Boolean;                { 11  False in the ctor; tested before saving }
    FUpdateCount: Integer;             { 14  zeroed by Clear 0x893588 }
    FFileName: AnsiString;             { 18  passed to SaveToFile }
    FPath: AnsiString;                 { 1C  set by 0x893300 (StringReplace of the folder) }
    FMask: AnsiString;                 { 20  literal assigned in the ctor }
    FItems: TObject;                   { 24  TPersistentObjectList }
    procedure dep_00893554;                          { publishes the library state to the game globals }
    procedure dep_00893588;                          { Clear: reset the search, FItems.Clear, FUpdateCount := 0 }
    procedure dep_008936E0(const Folder: string);    { AddMod: TOSWModLib.Create(Folder, Self) added to FItems }
  public
    procedure ScanFolder;
  end;

implementation

uses GC00893914_X5;

procedure TOSWModLibrary.dep_00893554;
begin
end;

procedure TOSWModLibrary.dep_00893588;
begin
end;

procedure TOSWModLibrary.dep_008936E0(const Folder: string);
begin
end;

procedure TOSWModLibrary.ScanFolder;
var
  Mask: string;
  SearchRec: TSearchRec;
begin
  try
    dep_00893588;
    Mask := FPath + '\' + '*';
    if dep_004C3198(Mask, -1, SearchRec) = 0 then
    begin
      repeat
        if ((SearchRec.Attr and faDirectory) = faDirectory) and (SearchRec.Name <> '.')
          and (SearchRec.Name <> '..') then
          dep_008936E0(FPath + '\' + SearchRec.Name);
      until dep_004C31C4(SearchRec) <> 0;
      dep_004C31CC(SearchRec);
    end;
    dep_00893554;
  except
  end;
end;

end.
