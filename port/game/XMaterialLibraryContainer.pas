unit XMaterialLibraryContainer;
{$I oc3.inc}

{ A material library with the list of its texture file names (native unit XMaterialLibraryContainer, code
  0x54333C..0x543AE7). Layout from port\decl\XMaterialLibraryContainer.pas; routines written from the disassembly of
  decomp/game-g/cossacks.exe. }

interface

uses
  Classes, SysUtils, OSWMisc, OSWTexture;

type
  TXMaterialLibraryContainer = class(TObject)
  public
    FMaterialLibrary: TOSWMaterialLibrary;       { 04 }
    FTextureFileNames: TStringList;              { 08 }
    constructor Create;                                              { 0x54333C }
    destructor Destroy; override;                                    { 0x543394 }
    procedure Sub_005433D0(Source: TXMaterialLibraryContainer);      { Assign }
    procedure Sub_005433F0;                                          { Clear }
    function Sub_00543408(const Name: AnsiString): Integer;          { material index by name (SameText) }
    function Sub_00543488(const Name, FileName: AnsiString): TOSWLibMaterial; { get or add a texture material }
    function Sub_0054353C(const Name, FileName: AnsiString): TOSWLibMaterial; { add or reload the image }
    procedure Sub_00543620(Stream: TStream);                         { load the library text }
    procedure Sub_00543A24(const FileName: AnsiString);              { load the file }
  end;

implementation

uses OSWVectorTypes, OSWGeometry, OSWApplicationFileIO, OSWSerializer;

{ 0x54333C: the library is created with the (still nil) field as owner }
constructor TXMaterialLibraryContainer.Create;
begin
  inherited Create;
  FMaterialLibrary := TOSWMaterialLibrary.Create(TComponent(FMaterialLibrary));
  FTextureFileNames := TStringList.Create;
end;

{ 0x543394 }
destructor TXMaterialLibraryContainer.Destroy;
begin
  FTextureFileNames.Free;
  FMaterialLibrary.Free;
  inherited Destroy;
end;

{ 0x5433D0 }
procedure TXMaterialLibraryContainer.Sub_005433D0(Source: TXMaterialLibraryContainer);
begin
  if Source <> nil then
  begin
    FMaterialLibrary.Assign(Source.FMaterialLibrary);
    FTextureFileNames.Assign(FTextureFileNames);   { as in the game: 0x5433E5 passes its own list }
  end;
end;

{ 0x5433F0 }
procedure TXMaterialLibraryContainer.Sub_005433F0;
begin
  FTextureFileNames.Clear;
  FMaterialLibrary.FMaterials.Clear;
end;

{ 0x543408 }
function TXMaterialLibraryContainer.Sub_00543408(const Name: AnsiString): Integer;
var
  L: TOSWLibMaterials;
begin
  L := FMaterialLibrary.FMaterials;
  for Result := 0 to L.Count - 1 do
    if SameText(L.Sub_004F0BE4(Result).Name, Name) then
      Exit;
  Result := -1;
end;

{ 0x543488: a new material only for an existing file (texture mode 1, enabled); the file name is listed in
  every case where the material did not exist }
function TXMaterialLibraryContainer.Sub_00543488(const Name, FileName: AnsiString): TOSWLibMaterial;
var
  T: TOSWTexture;
begin
  Result := FMaterialLibrary.FMaterials.Sub_004F0D48(Name);
  if Result = nil then
  begin
    if Sub_004C3618(FileName) then
    begin
      Result := FMaterialLibrary.Sub_004F1EF4(Name, FileName, False);
      T := Result.Material.Texture;
      T.TextureMode := TOSWTextureMode(1);
      T.Disabled := False;
    end;
    FTextureFileNames.Add(FileName);
  end;
end;

{ 0x54353C: an existing material reloads its image when the listed file name differs }
function TXMaterialLibraryContainer.Sub_0054353C(const Name, FileName: AnsiString): TOSWLibMaterial;
var
  I: Integer;
begin
  I := Sub_00543408(Name);
  if I > -1 then
  begin
    Result := FMaterialLibrary.FMaterials.Sub_004F0BE4(I);
    if Sub_004C3618(FileName) then
      if FTextureFileNames[I] <> FileName then
      begin
        Result.Material.Texture.Image.LoadFromFile(FileName);
        FTextureFileNames[I] := FileName;
      end;
  end
  else
    Result := Sub_00543488(Name, FileName);
end;

{ 0x543620: every root's 'Material' node with a name makes a texture material (Texture.Image) and reads Tag, the
  material definition, TextureOffset / TextureScale (defaults 0 and 1) or the pixel rectangle of TextureCoord,
  and the second texture }
procedure TXMaterialLibraryContainer.Sub_00543620(Stream: TStream);
var
  Doc: TOSWParserEx;
  N, C: TOSWParserStruct;
  P: TOSWLibMaterial;
  I, Tag, W, H: Integer;
  MatName, ImageName, Tex2: AnsiString;
  V: TVector;
begin
  FMaterialLibrary.FMaterials.Clear;
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  for I := 0 to Doc.Sub_0089909C - 1 do
  begin
    N := Doc.Sub_008990A4(I);
    N := N.Sub_008959F8('Material');
    MatName := '';
    if not N.Sub_00895F6C(MatName, 'name') then Continue;
    N.Sub_00895F6C(ImageName, 'Texture.Image');
    P := Sub_00543488(MatName, ImageName);
    if P = nil then Continue;
    if N.Sub_00895E58(Tag, 'Tag') then
      P.Tag := Tag;
    P.Material.Sub_004EEE8C(N);
    V := NullHmgVector;
    N.Sub_00896550(V, 'TextureOffset', 3);
    P.TextureOffset.Sub_00890CD0(V);
    V := XYZWHmgVector;
    N.Sub_00896550(V, 'TextureScale', 3);
    P.TextureScale.Sub_00890CD0(V);
    if N.Sub_0089847C('TextureCoord') then
    begin
      C := N.Sub_008959F8('TextureCoord');
      W := C.Sub_00896A8C('ImageW', 0);
      H := C.Sub_00896A8C('ImageH', 0);
      P.TextureOffset.Sub_00890D34(0, C.Sub_00896A8C('CoordX', 0) / W);
      P.TextureOffset.Sub_00890D34(1, 1 - C.Sub_00896A8C('CoordY', 0) / H);
      P.TextureScale.Sub_00890D34(0, C.Sub_00896A8C('CoordW', 0) / W);
      P.TextureScale.Sub_00890D34(1, C.Sub_00896A8C('CoordH', 0) / H);
    end;
    Tex2 := '[nil]';
    N.Sub_00895F6C(Tex2, 'Texture2Name');
    if (Tex2 <> '') and not SameText(Tex2, '[nil]') and not SameText(Tex2, 'null') then
    begin
      Sub_0054353C(Tex2, '');
      P.Texture2Name := Tex2;
    end;
  end;
  Doc.Free;
end;

{ 0x543A24 }
procedure TXMaterialLibraryContainer.Sub_00543A24(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_00543620(Stream);
  finally
    Stream.Free;
  end;
end;

end.
