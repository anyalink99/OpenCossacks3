unit XMaterialLibraryInterface;
{$I oc3.inc}

{ Material library interfaces (native unit XMaterialLibraryInterface): a material library that can be shared
  (linked) between several interfaces, plus a collection of named interface files.
  Translated from this repository's decomp/ recovery and the game binary. }

interface

uses Classes, SysUtils, OSWVectorLists, OSWPersistentClasses, OSWTexture, OSWSerializer;

type
  TXMaterialLibraryInterface = class(TComponent)
  public   { PORT: fields read by other units }
    FTextureNames: TStringList;                  { 30 }
    FTextureFlags: TByteList;                    { 34 }
    FMaterialLibrary: TOSWMaterialLibrary;       { 38 }
    FFileNameMaterialLibrary: String;            { 3C }
    FLinkToMaterialLibraryInterface: TXMaterialLibraryInterface; { 40 }
    FLinkedInterfaces: TPersistentObjectList;    { 44 }
    function GetFileNameMaterialLibrary: String;                            { 0x8711C4 }
    procedure SetFileNameMaterialLibrary(const Value: String);              { 0x87119C }
    function GetLinked: Boolean;                                            { 0x8712BC }
    procedure SetLinkToMaterialLibraryInterface(Value: TXMaterialLibraryInterface); { 0x8711D8 }
    function GetCountMaterials: Integer;                                    { 0x8712A8 }
  public
    constructor Create(AOwner: TComponent); override;                       { 0x8707F0 }
    destructor Destroy; override;                                           { 0x870870 }
    procedure Sub_00870734(Enabled: Boolean);                               { update the linked interfaces }
    procedure Sub_008708D4(Source: TObject);                                { assign (link to Source's link) }
    function Sub_008708FC(const Name, ImageName: AnsiString): TOSWLibMaterial;   { add texture material }
    function Sub_00870974(const Name: AnsiString): TOSWLibMaterial;         { add empty material }
    function Sub_008709E8(const Name, ImageName: AnsiString): TOSWLibMaterial;   { update or add }
    function Sub_00870AB8(Index: Integer): AnsiString;                      { material name }
    function Sub_00870AE0(const Name: AnsiString): Integer;                 { material index or -1 }
    procedure Sub_00870AF4;                                                 { clear }
    function Sub_00870B20(const Name: AnsiString): TOSWLibMaterial;         { material by name }
    function Sub_00870B2C(Index: Integer): TOSWLibMaterial;                 { material by index }
    function Sub_00870B58(Index: Integer): Boolean;                         { valid index }
    procedure Sub_00870B7C(const FileName: AnsiString);                     { load from file }
    procedure Sub_00870BDC(Stream: TStream);                                { read definitions }
    procedure Sub_0087105C;
    procedure Sub_008710C8;
    procedure Sub_00871118;
    procedure Sub_00871168;
  published
    property FileNameMaterialLibrary: String read GetFileNameMaterialLibrary write SetFileNameMaterialLibrary;
    property Linked: Boolean read GetLinked;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
    property LinkToMaterialLibraryInterface: TXMaterialLibraryInterface read FLinkToMaterialLibraryInterface write SetLinkToMaterialLibraryInterface;
    property CountMaterials: Integer read GetCountMaterials;
  end;

  TXMaterialLibraryInterfaceItem = class(TCollectionItem)
  public
    FMaterialLibraryInterfaceName: String;                  { 0C }
    FMaterialLibraryInterfaceFileName: String;              { 10 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface;  { 14 }
    FMaterialLibraryInterfaceLoaded: Boolean;               { 18 }
    function Sub_008712C8: Boolean;                                         { load }
    procedure Sub_008712F4;                                                 { unload }
    procedure Sub_00871304;                                                 { release textures }
    procedure SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface);   { 0x871310 }
    procedure SetMaterialLibraryInterfaceLoaded(Value: Boolean);            { 0x87131C }
    function GetMaterialLibraryInterfaceLoaded: Boolean;                    { 0x871334 }
    procedure SetMaterialLibraryInterfaceFileName(const Value: String);     { 0x871338 }
    constructor Create(ACollection: TCollection); override;                 { 0x87136C }
    destructor Destroy; override;                                           { 0x871450 }
    procedure Assign(Source: TPersistent); override;                        { 0x871484 }
  published
    property MaterialLibraryInterfaceName: String read FMaterialLibraryInterfaceName write FMaterialLibraryInterfaceName;
    property MaterialLibraryInterfaceFileName: String read FMaterialLibraryInterfaceFileName write SetMaterialLibraryInterfaceFileName;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface write SetMaterialLibraryInterface;
    property MaterialLibraryInterfaceLoaded: Boolean read GetMaterialLibraryInterfaceLoaded write SetMaterialLibraryInterfaceLoaded;
  end;

  TXMaterialLibraryInterfaceCollection = class(TCollection)
  public
    constructor Create;                                                     { 0x8715F8 }
    destructor Destroy; override;                                           { 0x871634 }
    procedure Assign(Source: TPersistent); override;                        { 0x87165C }
    function Sub_008714CC(Index: Integer): TXMaterialLibraryInterfaceItem;
    function Sub_008714F4(Name: AnsiString): TXMaterialLibraryInterfaceItem;
    function Sub_00871580(LibraryName, MaterialName: AnsiString): TOSWLibMaterial;
    function Sub_00871678: TXMaterialLibraryInterfaceItem;
    procedure Sub_00871690(const FileName: AnsiString);
    procedure Sub_008716F0(Stream: TStream);
    procedure Sub_0087181C;
    procedure Sub_00871848;
  end;

implementation

uses OSWApplicationFileIO, OSWGeometry, OSWMisc, OSWVectorTypes;

{ TXMaterialLibraryInterface }

constructor TXMaterialLibraryInterface.Create(AOwner: TComponent);
begin
  inherited Create(nil);   { the game passes nil, not AOwner }
  FLinkedInterfaces := TPersistentObjectList.Create;
  FTextureNames := TStringList.Create;
  FTextureFlags := TByteList.Create;
  FMaterialLibrary := TOSWMaterialLibrary.Create(Self);
  FFileNameMaterialLibrary := '';
  FLinkToMaterialLibraryInterface := nil;
end;

destructor TXMaterialLibraryInterface.Destroy;
begin
  Sub_00870734(False);
  if not GetLinked then
  begin
    FTextureNames.Destroy;
    FTextureFlags.Destroy;
    FMaterialLibrary.Destroy;
  end;
  FLinkedInterfaces.Destroy;
  inherited Destroy;
end;

procedure TXMaterialLibraryInterface.Sub_00870734(Enabled: Boolean);
var
  I: Integer;
begin
  if not Enabled then
  begin
    if GetLinked then FLinkToMaterialLibraryInterface.FLinkedInterfaces.Sub_0089E038(Self);
    for I := FLinkedInterfaces.Count - 1 downto 0 do
      if TXMaterialLibraryInterface(FLinkedInterfaces.Sub_0089DF30(I)).FLinkToMaterialLibraryInterface = Self then
        TXMaterialLibraryInterface(FLinkedInterfaces.Sub_0089DF30(I)).SetLinkToMaterialLibraryInterface(nil);
  end
  else
  begin
    if GetLinked and (FLinkToMaterialLibraryInterface.FLinkedInterfaces.Sub_0089DF38(Self) = -1) then
      FLinkToMaterialLibraryInterface.FLinkedInterfaces.Sub_0089DD90(Self);
    for I := 0 to FLinkedInterfaces.Count - 1 do
      if TXMaterialLibraryInterface(FLinkedInterfaces.Sub_0089DF30(I)).FLinkToMaterialLibraryInterface = Self then
        TXMaterialLibraryInterface(FLinkedInterfaces.Sub_0089DF30(I)).SetLinkToMaterialLibraryInterface(Self);
  end;
end;

procedure TXMaterialLibraryInterface.Sub_008708D4(Source: TObject);
begin
  if (Source <> nil) and (Source is TXMaterialLibraryInterface) then
    SetLinkToMaterialLibraryInterface(TXMaterialLibraryInterface(Source).FLinkToMaterialLibraryInterface);
end;

function TXMaterialLibraryInterface.Sub_008708FC(const Name, ImageName: AnsiString): TOSWLibMaterial;
begin
  if not OSWApplicationFileIO.Sub_004C3618(ImageName) then
    Result := Sub_00870974(Name)
  else
  begin
    Result := FMaterialLibrary.Sub_004F1EF4(Name, ImageName, False);
    Result.Material.Texture.TextureMode := TOSWTextureMode(1);
    Result.Material.Texture.Disabled := False;
    Result.Material.Texture.Compression := TOSWTextureCompression(4);
    FTextureNames.Add(ImageName);
    FTextureFlags.Sub_004AA888(1);
  end;
end;

function TXMaterialLibraryInterface.Sub_00870974(const Name: AnsiString): TOSWLibMaterial;
begin
  Result := FMaterialLibrary.FMaterials.Sub_004F0C24;
  Result.Material.TextureLibrary := FMaterialLibrary.FTextureLibrary;
  Result.Material.Texture.TextureMode := TOSWTextureMode(1);
  Result.Material.Texture.Disabled := False;
  Result.Material.Texture.Compression := TOSWTextureCompression(4);
  Result.Name := Name;
  FTextureNames.Add('');
  FTextureFlags.Sub_004AA888(0);
end;

function TXMaterialLibraryInterface.Sub_008709E8(const Name, ImageName: AnsiString): TOSWLibMaterial;
var
  M: TOSWLibMaterial;
begin
  M := Sub_00870B20(Name);
  if M <> nil then
  begin
    if OSWApplicationFileIO.Sub_004C3618(ImageName) then
      if FTextureNames[M.Index] <> ImageName then
      begin
        M.Material.Texture.FImage.LoadFromFile(ImageName);   { virtual (VMT +$24) }
        FTextureNames[M.Index] := ImageName;
        FTextureFlags.Sub_004AA8B4(M.Index, 1);
      end;
  end
  else
    M := Sub_008708FC(Name, ImageName);
  Result := M;
end;

function TXMaterialLibraryInterface.Sub_00870AB8(Index: Integer): AnsiString;
var
  M: TOSWLibMaterial;
begin
  M := Sub_00870B2C(Index);
  if M <> nil then Result := M.FName else Result := '';
end;

function TXMaterialLibraryInterface.Sub_00870AE0(const Name: AnsiString): Integer;
var
  M: TOSWLibMaterial;
begin
  M := Sub_00870B20(Name);
  if M = nil then
    Result := -1
  else
    Result := M.Index;
end;

procedure TXMaterialLibraryInterface.Sub_00870AF4;
begin
  SetLinkToMaterialLibraryInterface(nil);
  FMaterialLibrary.FMaterials.Clear;
  FTextureNames.Clear;
  FTextureFlags.Sub_004A96C4;
end;

function TXMaterialLibraryInterface.Sub_00870B20(const Name: AnsiString): TOSWLibMaterial;
begin
  Result := FMaterialLibrary.FMaterials.Sub_004F0D48(Name);
end;

function TXMaterialLibraryInterface.Sub_00870B2C(Index: Integer): TOSWLibMaterial;
begin
  { the game leaves the result undefined for an invalid index }
  Result := nil;
  if Sub_00870B58(Index) then Result := FMaterialLibrary.FMaterials.Sub_004F0BE4(Index);
end;

function TXMaterialLibraryInterface.Sub_00870B58(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index < FMaterialLibrary.FMaterials.Count) then Result := True else Result := False;
end;

procedure TXMaterialLibraryInterface.Sub_00870B7C(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
    try
      Sub_00870BDC(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXMaterialLibraryInterface.Sub_00870BDC(Stream: TStream);
var
  I, N, W1, H1: Integer;
  D: TOSWParserEx;
  A, W: TOSWParserStruct;
  S1, S2, S3, T: AnsiString;
  M: TOSWLibMaterial;
  V: TVector;
begin
  Sub_00870AF4;
  D := TOSWParserEx.Create;
  D.Sub_0089917C(Stream);
  for I := 0 to D.Sub_0089909C - 1 do
  begin
    A := D.Sub_008990A4(I);
    A := A.Sub_008959F8('Material');
    S1 := '';
    S2 := '';
    if A.Sub_00895F6C(S1, 'name') then
    begin
      T := A.Sub_00896BAC('LibTextureName', '');
      if T = '' then
      begin
        A.Sub_00895F6C(S2, 'Texture.Image');
        M := Sub_008709E8(S1, S2);
      end
      else
        M := Sub_008709E8(S1, '');
      M.Material.Sub_004EEE8C(A);
      V := NullHmgVector;
      A.Sub_00896550(V, 'TextureOffset', 3);
      M.FTextureOffset.Sub_00890CD0(V);
      V := XYZWHmgVector;
      A.Sub_00896550(V, 'TextureScale', 3);
      M.FTextureScale.Sub_00890CD0(V);
      if A.Sub_0089847C('TextureCoord') then
      begin
        W := A.Sub_008959F8('TextureCoord');
        W1 := W.Sub_00896A8C('ImageW', 0);
        H1 := W.Sub_00896A8C('ImageH', 0);
        M.FTextureOffset.Sub_00890D34(0, W.Sub_00896A8C('CoordX', 0) / W1);
        M.FTextureOffset.Sub_00890D34(1, 1 - W.Sub_00896A8C('CoordY', 0) / H1);
        M.FTextureScale.Sub_00890D34(0, W.Sub_00896A8C('CoordW', 0) / W1);
        M.FTextureScale.Sub_00890D34(1, W.Sub_00896A8C('CoordH', 0) / H1);
      end;
      N := 0;
      A.Sub_00895E58(N, 'Tag');
      M.FTag := N;
      S3 := '[nil]';
      A.Sub_00895F6C(S3, 'Texture2Name');
      if (S3 <> '') and not SameText(S3, '[nil]') and not SameText(S3, 'null') then
      begin
        Sub_008709E8(S3, '');
        M.Texture2Name := S3;
      end;
      M.FShaderTexEx.Sub_004EED04(A.Sub_008959F8('ShaderTexEx'));
    end;
  end;
  D.Free;
  Sub_00871168;
  Sub_00870734(True);
end;

procedure TXMaterialLibraryInterface.Sub_0087105C;
var
  I: Integer;
begin
  for I := FMaterialLibrary.FMaterials.Count - 1 downto 0 do
    if not FMaterialLibrary.FMaterials.Sub_004F0BE4(I).Material.Texture.Sub_004ED140 then
    begin
      FMaterialLibrary.FMaterials.Sub_004F0BE4(I).Material.Texture.Sub_004ED14C;   { virtual (VMT +$14) }
      FMaterialLibrary.FMaterials.Sub_004F0BE4(I).Requested := True;
    end;
end;

procedure TXMaterialLibraryInterface.Sub_008710C8;
var
  I: Integer;
begin
  for I := FMaterialLibrary.FMaterials.Count - 1 downto 0 do
  begin
    FMaterialLibrary.FMaterials.Sub_004F0BE4(I).Material.Texture.Sub_004ED22C;
    FMaterialLibrary.FMaterials.Sub_004F0BE4(I).Requested := False;
  end;
end;

procedure TXMaterialLibraryInterface.Sub_00871118;
var
  I: Integer;
begin
  for I := FMaterialLibrary.FMaterials.Count - 1 downto 0 do
    if FMaterialLibrary.FMaterials.Sub_004F0BE4(I).FRequested then
      FMaterialLibrary.FMaterials.Sub_004F0BE4(I).Material.Texture.Sub_004ED14C;   { virtual (VMT +$14) }
end;

procedure TXMaterialLibraryInterface.Sub_00871168;
var
  I: Integer;
begin
  for I := FMaterialLibrary.FMaterials.Count - 1 downto 0 do
    FMaterialLibrary.FMaterials.Sub_004F0BE4(I).Requested := False;
end;

procedure TXMaterialLibraryInterface.SetFileNameMaterialLibrary(const Value: String);
begin
  if OSWApplicationFileIO.Sub_004C3618(Value) then
  begin
    Sub_00870B7C(Value);
    FFileNameMaterialLibrary := Value;
  end;
end;

function TXMaterialLibraryInterface.GetFileNameMaterialLibrary: String;
begin
  Result := FFileNameMaterialLibrary;
end;

procedure TXMaterialLibraryInterface.SetLinkToMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
begin
  if Value <> nil then
  begin
    if not GetLinked then
    begin
      FTextureNames.Destroy;
      FTextureFlags.Destroy;
      FMaterialLibrary.Destroy;
    end
    else
      FLinkToMaterialLibraryInterface.FLinkedInterfaces.Sub_0089E038(Self);
    FLinkToMaterialLibraryInterface := Value;
    FTextureNames := Value.FTextureNames;
    FTextureFlags := Value.FTextureFlags;
    FMaterialLibrary := Value.FMaterialLibrary;
    FFileNameMaterialLibrary := Value.FFileNameMaterialLibrary;
    Sub_00870734(True);
  end
  else
  begin
    if GetLinked then
    begin
      FTextureNames := TStringList.Create;
      FTextureFlags := TByteList.Create;
      FMaterialLibrary := TOSWMaterialLibrary.Create(Self);
      FLinkToMaterialLibraryInterface.FLinkedInterfaces.Sub_0089E038(Self);
    end;
    FLinkToMaterialLibraryInterface := nil;
    FFileNameMaterialLibrary := '';
    Sub_00870734(True);
  end;
end;

function TXMaterialLibraryInterface.GetCountMaterials: Integer;
begin
  if FMaterialLibrary <> nil then Result := FMaterialLibrary.FMaterials.Count else Result := 0;
end;

function TXMaterialLibraryInterface.GetLinked: Boolean;
begin
  if FLinkToMaterialLibraryInterface <> nil then Result := True else Result := False;
end;

{ TXMaterialLibraryInterfaceItem }

function TXMaterialLibraryInterfaceItem.Sub_008712C8: Boolean;
begin
  if OSWApplicationFileIO.Sub_004C3618(FMaterialLibraryInterfaceFileName) then
  begin
    FMaterialLibraryInterface.SetFileNameMaterialLibrary(FMaterialLibraryInterfaceFileName);
    FMaterialLibraryInterfaceLoaded := True;
    Result := True;
  end
  else
  begin
    FMaterialLibraryInterfaceLoaded := False;
    Result := False;
  end;
end;

procedure TXMaterialLibraryInterfaceItem.Sub_008712F4;
begin
  FMaterialLibraryInterfaceLoaded := False;
  FMaterialLibraryInterface.Sub_00870AF4;
end;

procedure TXMaterialLibraryInterfaceItem.Sub_00871304;
begin
  FMaterialLibraryInterface.Sub_008710C8;
end;

procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
begin
  FMaterialLibraryInterface.Sub_008708D4(Value);
end;

procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterfaceLoaded(Value: Boolean);
begin
  if Value <> FMaterialLibraryInterfaceLoaded then
    if Value then Sub_008712C8 else Sub_008712F4;
end;

function TXMaterialLibraryInterfaceItem.GetMaterialLibraryInterfaceLoaded: Boolean;
begin
  Result := FMaterialLibraryInterfaceLoaded;
end;

procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterfaceFileName(const Value: String);
begin
  if not SameText(FMaterialLibraryInterfaceFileName, Value) then
  begin
    FMaterialLibraryInterfaceFileName := Value;
    if GetMaterialLibraryInterfaceLoaded then Sub_008712C8;
  end;
end;

constructor TXMaterialLibraryInterfaceItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FMaterialLibraryInterfaceName := Format('MaterialLibraryInterface%d', [ACollection.Count]);
  FMaterialLibraryInterfaceFileName := '';
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  FMaterialLibraryInterfaceLoaded := False;
end;

destructor TXMaterialLibraryInterfaceItem.Destroy;
begin
  FMaterialLibraryInterface.Destroy;
  FMaterialLibraryInterface := nil;
  inherited Destroy;
end;

procedure TXMaterialLibraryInterfaceItem.Assign(Source: TPersistent);
begin
  if Source is TXMaterialLibraryInterfaceItem then
  begin
    FMaterialLibraryInterfaceName := TXMaterialLibraryInterfaceItem(Source).FMaterialLibraryInterfaceName;
    FMaterialLibraryInterfaceFileName := TXMaterialLibraryInterfaceItem(Source).FMaterialLibraryInterfaceFileName;
    FMaterialLibraryInterface.Sub_008708D4(TXMaterialLibraryInterfaceItem(Source).FMaterialLibraryInterface);
    FMaterialLibraryInterfaceLoaded := TXMaterialLibraryInterfaceItem(Source).FMaterialLibraryInterfaceLoaded;
  end;
end;

{ TXMaterialLibraryInterfaceCollection }

constructor TXMaterialLibraryInterfaceCollection.Create;
begin
  inherited Create(TXMaterialLibraryInterfaceItem);
end;

destructor TXMaterialLibraryInterfaceCollection.Destroy;
begin
  inherited Destroy;
end;

procedure TXMaterialLibraryInterfaceCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;

function TXMaterialLibraryInterfaceCollection.Sub_008714CC(Index: Integer): TXMaterialLibraryInterfaceItem;
begin
  Result := nil;   { the game leaves it undefined for an invalid index }
  if (Index >= 0) and (Index < Count) then Result := TXMaterialLibraryInterfaceItem(GetItem(Index));
end;

function TXMaterialLibraryInterfaceCollection.Sub_008714F4(Name: AnsiString): TXMaterialLibraryInterfaceItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_008714CC(I).FMaterialLibraryInterfaceName, Name) then
    begin
      Result := Sub_008714CC(I);
      Break;
    end;
end;

function TXMaterialLibraryInterfaceCollection.Sub_00871580(LibraryName, MaterialName: AnsiString): TOSWLibMaterial;
var
  Entry: TXMaterialLibraryInterfaceItem;
begin
  Entry := Sub_008714F4(LibraryName);
  if Entry <> nil then
    Result := Entry.FMaterialLibraryInterface.Sub_00870B20(MaterialName)
  else
    Result := nil;
end;

function TXMaterialLibraryInterfaceCollection.Sub_00871678: TXMaterialLibraryInterfaceItem;
begin
  Result := inherited Add as TXMaterialLibraryInterfaceItem;
end;

procedure TXMaterialLibraryInterfaceCollection.Sub_00871690(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
    try
      Sub_008716F0(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXMaterialLibraryInterfaceCollection.Sub_008716F0(Stream: TStream);
var
  Doc: TOSWParserEx;
  I: Integer;
  Text: AnsiString;
  Node: TOSWParserStruct;
  Entry: TXMaterialLibraryInterfaceItem;
begin
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  for I := 0 to Doc.Sub_0089909C - 1 do
  begin
    Node := Doc.Sub_008990A4(I);
    Entry := Sub_00871678;
    if Node.Sub_00895F6C(Text, 'MaterialLibraryInterfaceName') then
      Entry.FMaterialLibraryInterfaceName := Text;
    if Node.Sub_00895F6C(Text, 'MaterialLibraryInterfaceFileName') then
      Entry.SetMaterialLibraryInterfaceFileName(Text);
  end;
  Doc.Destroy;
end;

procedure TXMaterialLibraryInterfaceCollection.Sub_0087181C;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do Sub_008714CC(I).Sub_008712F4;
end;

procedure TXMaterialLibraryInterfaceCollection.Sub_00871848;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do Sub_008714CC(I).Sub_00871304;
end;

end.
