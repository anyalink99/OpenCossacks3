unit GB008944C0_CA;
{ _Unit360: TOSWModDat.SaveToFile writes the Steam Workshop details of a mod (the SteamUGCDetails_t keys) as one
  structure of a new TOSWParserEx document and saves the document to FileName }
interface
uses SysUtils, Classes;
type
  { Delphi 7 has no unsigned 64-bit integer type: Steam's uint64 ids are a distinct type over Int64,
    converted to Int64 explicitly where they are printed }
  UInt64 = type Int64;

  { _Unit93 parser node TOSWParserStruct (VMT 0x894E08, size $1C), named by its vmtSelfPtr slot (TC00894DBC) }
  TC00894DBC = class(TObject)
  public
    procedure dep_008971C4(const Name, Value: string);                     { string value }
    procedure dep_008970B0(const Name: string; Value: Integer);            { integer value }
    procedure dep_00896E90(const Name: string; Value: Boolean);            { boolean value }
    procedure dep_00897C50(const Name, Value: string; Quoted: Boolean);    { text value }
  end;
  TOSWParserStruct = TC00894DBC;
  { _Unit93 parser TOSWParserEx (VMT 0x894EB4, size $10), named by its vmtSelfPtr slot (TC00894E68) }
  TC00894E68 = class(TObject)
  public
    constructor dep_008986C0;
    procedure dep_0089940C(const FileName: string);                       { save }
    function dep_00899DBC(Parent: TOSWParserStruct; const Name, Value, Comment: string): TOSWParserStruct;
  end;
  TOSWParserEx = TC00894E68;

  { _Unit360.TOSWModDat (VMT 0x892420, size 0x60): Workshop details of a mod (CL2/CL3, SteamUGCDetails_t keys) }
  TOSWModDat = class(TObject)
  private
    FChangeNote: AnsiString;           { 04 }
    FPublishedFileID: UInt64;          { 08 }
    FCreatorAppID: Integer;            { 10 }
    FConsumerAppID: Integer;           { 14 }
    FContentFolder: AnsiString;        { 18 }
    FPreviewFile: AnsiString;          { 1C }
    FOwnerSteamID: UInt64;             { 20 }
    FTimeCreated: Integer;             { 28 }
    FTimeUpdated: Integer;             { 2C }
    FVisibility: Integer;              { 30 }
    FBanned: Boolean;                  { 34 }
    FTitle: AnsiString;                { 38 }
    FDescription: AnsiString;          { 3C }
    FMetadata: AnsiString;             { 40 }
    FTags: TStringList;                { 44 }
    FFileName: AnsiString;             { 48 }
    FFileSize: Integer;                { 4C }
    FPreviewFileSize: Integer;         { 50 }
    FURL: AnsiString;                  { 54 }
    FFileType: Integer;                { 58 }
    FAcceptedForUse: Boolean;          { 5C }
  public
    procedure SaveToFile(const FileName: string);
  end;

implementation

procedure TC00894DBC.dep_008971C4(const Name, Value: string); begin end;
procedure TC00894DBC.dep_008970B0(const Name: string; Value: Integer); begin end;
procedure TC00894DBC.dep_00896E90(const Name: string; Value: Boolean); begin end;
procedure TC00894DBC.dep_00897C50(const Name, Value: string; Quoted: Boolean); begin end;
constructor TC00894E68.dep_008986C0; begin end;
procedure TC00894E68.dep_0089940C(const FileName: string); begin end;
function TC00894E68.dep_00899DBC(Parent: TOSWParserStruct; const Name, Value, Comment: string): TOSWParserStruct;
begin
  Result := nil;
end;

procedure TOSWModDat.SaveToFile(const FileName: string);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  try
    if FileName <> '' then
    begin
      Parser := TOSWParserEx.dep_008986C0;
      Node := Parser.dep_00899DBC(nil, '', '', '');
      Node.dep_008971C4('publishedfileid', IntToStr(Int64(FPublishedFileID)));
      Node.dep_008970B0('creatorappid', FCreatorAppID);
      Node.dep_008970B0('consumerappid', FConsumerAppID);
      Node.dep_008971C4('contentfolder', FContentFolder);
      Node.dep_008971C4('previewfile', FPreviewFile);
      Node.dep_008971C4('ownersteamid', IntToStr(Int64(FOwnerSteamID)));
      Node.dep_008970B0('timecreated', FTimeCreated);
      Node.dep_008970B0('timeupdated', FTimeUpdated);
      Node.dep_008970B0('visibility', FVisibility);
      Node.dep_00896E90('banned', FBanned);
      Node.dep_008971C4('title', FTitle);
      Node.dep_00897C50('description', FDescription, True);
      Node.dep_00897C50('metadata', FMetadata, True);
      Node.dep_008971C4('tags', FTags.CommaText);
      Node.dep_008971C4('filename', FFileName);
      Node.dep_008970B0('filesize', FFileSize);
      Node.dep_008970B0('previewfilesize', FPreviewFileSize);
      Node.dep_008971C4('url', FURL);
      Node.dep_008970B0('filetype', FFileType);
      Node.dep_00896E90('acceptedforuse', FAcceptedForUse);
      Node.dep_00897C50('changenote', FChangeNote, True);
      Parser.dep_0089940C(FileName);
      Parser.Free;
    end;
  except
  end;
end;

end.
