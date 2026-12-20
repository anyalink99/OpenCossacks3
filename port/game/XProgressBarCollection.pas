unit XProgressBarCollection;
{$I oc3.inc}

{ The list of the loading progress bars of the game (native unit XProgressBarCollection): name and file name of each
  bar, read from a parser file (root nodes with the attributes 'name' and 'filename'). Written from the disassembly
  of decomp/game-g/cossacks.exe, checked against this repository's decomp/ recovery. }

interface

uses
  Classes, SysUtils, OSWSerializer, OSWApplicationFileIO;

type
  { native VMT 0x5DC820, InstanceSize $14 }
  TXProgressBarCollectionItem = class(TCollectionItem)
  public
    FName: String;                               { 0C }
    FFileName: String;                           { 10 }
    constructor Create(ACollection: TCollection); override;      { 0x5DC9BC }
    procedure Assign(Source: TPersistent); override;             { 0x5DC988 }
    procedure Sub_005DCA04(Node: TOSWParserStruct);              { load from a parser node }
  end;

  { native VMT 0x5DC908, InstanceSize $1C }
  TXProgressBarCollection = class(TCollection)
  public
    FField18: LongInt;                           { 18 }
    constructor Create;                                          { 0x5DCAAC }
    destructor Destroy; override;                                { 0x5DCAEC }
    procedure Assign(Source: TPersistent); override;             { 0x5DCBD8 }
    procedure Sub_005DCB14(const FileName: AnsiString);          { load from a file }
    procedure Sub_005DCB74(Stream: TStream);                     { load from a stream }
    function Sub_005DCBE0: TXProgressBarCollectionItem;          { add }
    procedure Sub_005DCBEC(Index: Integer; var FileName: AnsiString);  { file name by index }
    function Sub_005DCC24(const Name: AnsiString): Integer;      { index by name (-1) }
    procedure Sub_005DCC9C(Index: Integer; var Name: AnsiString);      { name by index }
  end;

implementation

constructor TXProgressBarCollectionItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := '';
  FFileName := '';
end;

procedure TXProgressBarCollectionItem.Assign(Source: TPersistent);
begin
  if Source is TXProgressBarCollectionItem then
  begin
    FName := TXProgressBarCollectionItem(Source).FName;
    FFileName := TXProgressBarCollectionItem(Source).FFileName;
  end;
end;

procedure TXProgressBarCollectionItem.Sub_005DCA04(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FName := Node.Sub_00896BAC('name', '');
    FFileName := Node.Sub_00896BAC('filename', '');
  end;
end;

constructor TXProgressBarCollection.Create;
begin
  inherited Create(TXProgressBarCollectionItem);
  FField18 := 0;
end;

destructor TXProgressBarCollection.Destroy;
begin
  inherited Destroy;
end;

procedure TXProgressBarCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;

procedure TXProgressBarCollection.Sub_005DCB14(const FileName: AnsiString);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  S := Sub_004C32FC(FileName, fmShareDenyWrite, False);
  try
    Sub_005DCB74(S);
  finally
    S.Free;
  end;
end;

procedure TXProgressBarCollection.Sub_005DCB74(Stream: TStream);
var
  P: TOSWParserEx;
  I: Integer;
  Node: TOSWParserStruct;
begin
  P := TOSWParserEx.Create;
  Clear;
  if P.Sub_0089917C(Stream) then
    for I := 0 to P.Sub_0089909C - 1 do
    begin
      Node := P.Sub_008990A4(I);
      Sub_005DCBE0.Sub_005DCA04(Node);
    end;
  P.Free;
end;

function TXProgressBarCollection.Sub_005DCBE0: TXProgressBarCollectionItem;
begin
  Result := TXProgressBarCollectionItem(Add);
end;

procedure TXProgressBarCollection.Sub_005DCBEC(Index: Integer; var FileName: AnsiString);
begin
  if (Index < 0) or (Index >= Count) then
    FileName := ''
  else
    FileName := TXProgressBarCollectionItem(Items[Index]).FFileName;
end;

function TXProgressBarCollection.Sub_005DCC24(const Name: AnsiString): Integer;
begin
  for Result := 0 to Count - 1 do
    if SameText(TXProgressBarCollectionItem(Items[Result]).FName, Name) then Exit;
  Result := -1;
end;

procedure TXProgressBarCollection.Sub_005DCC9C(Index: Integer; var Name: AnsiString);
begin
  if (Index < 0) or (Index >= Count) then
    Name := ''
  else
    Name := TXProgressBarCollectionItem(Items[Index]).FName;
end;

end.
