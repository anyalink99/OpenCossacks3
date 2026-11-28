unit LwoSurfaceImport;
interface
uses Classes, SysUtils;

type
  TColorVector = packed array[0..3] of Single;
  TRgbVector = packed array[0..2] of Single;
  TColor = class
    procedure dep_004E9A90(const Value: TColorVector);
  end;
  TFaceProperties = class
    Reserved: array[$04..$17] of Byte;
    Ambient, Diffuse, Specular, Emission: TColor;
    procedure dep_004EA064(Value: Integer);
  end;
  TImage = class
    procedure Slot00; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot0C; virtual; abstract;
    procedure Slot10; virtual; abstract;
    procedure Slot14; virtual; abstract;
    procedure Slot18; virtual; abstract;
    procedure Slot1C; virtual; abstract;
    procedure Slot20; virtual; abstract;
    procedure LoadFromFile(const FileName: AnsiString); virtual; abstract;
  end;
  TTexture = class
    Reserved: array[$04..$23] of Byte;
    Image: TImage;
    procedure dep_004EC124(Value: Boolean);
    procedure dep_004EC250(Value: Byte);
    procedure dep_004EC114(Value: Byte);
  end;
  TMaterial = class
    Reserved: array[$04..$17] of Byte;
    FrontProperties: TFaceProperties;
    procedure dep_004EF134(Value: Byte);
    function dep_004EF108: TPersistent;
    function dep_004EF158: TTexture;
  end;
  TLibraryMaterial = class
    Reserved: array[$04..$17] of Byte;
    Material: TMaterial;
    procedure dep_004F0798(const Value: AnsiString);
    procedure dep_004F0888(const Value: AnsiString);
  end;
  TMaterialList = class
    function dep_004F0D48(const Name: AnsiString): TLibraryMaterial;
    function dep_004F0C24: TLibraryMaterial;
  end;
  TMaterialLibrary = class
    Reserved: array[$04..$33] of Byte;
    Materials: TMaterialList;
  end;
  TC004F6BEC = class(TPersistent)
  public
    Reserved: array[$04..$AB] of Byte;
    MaterialLibrary: TMaterialLibrary;
  end;
  TC004E9198 = class(Exception);
  TChunk = class
    procedure Slot00; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot0C; virtual; abstract;
    procedure Slot10; virtual; abstract;
    procedure Slot14; virtual; abstract;
    procedure Slot18; virtual; abstract;
    procedure Slot1C; virtual; abstract;
    function ParamAddr(Tag: Cardinal): PChar; virtual; abstract;
  end;
  TChunkFinder = function(Chunk: TChunk; Context: Pointer): Boolean;
  TChunkList = class
    function dep_00556C80(Find: TChunkFinder; Context: Pointer; Start: Integer): Integer;
    function dep_00555718(Index: Integer): TChunk;
  end;
  TSurface = class
    Reserved: array[$04..$1B] of Byte;
    Name: AnsiString;
    function dep_00556908(Tag: Cardinal): Single;
    procedure dep_00556D00(Tag: Cardinal; out Color: TRgbVector);
    function dep_00556D70(Tag: Cardinal): Word;
    function dep_00556D4C(Tag: Cardinal): Word;
    function dep_00556C58: TChunkList;
  end;
  TContentSearch = class
    function dep_00556EF8(const Path: AnsiString): AnsiString;
  end;
  TImportOwner = class
    Reserved: array[$04..$C5] of Byte;
    IgnoreMissingTextures: Boolean;
  end;
  TLwoVectorFile = class(TPersistent)
    function dep_005091FC: TImportOwner;
    procedure AddSurface(Surface: TSurface; Lwo: TObject);
  end;

implementation
uses GCLwoSurfaceImport;

procedure TColor.dep_004E9A90(const Value: TColorVector); begin end;
procedure TFaceProperties.dep_004EA064(Value: Integer); begin end;
procedure TTexture.dep_004EC124(Value: Boolean); begin end;
procedure TTexture.dep_004EC250(Value: Byte); begin end;
procedure TTexture.dep_004EC114(Value: Byte); begin end;
procedure TMaterial.dep_004EF134(Value: Byte); begin end;
function TMaterial.dep_004EF108: TPersistent; begin Result := nil; end;
function TMaterial.dep_004EF158: TTexture; begin Result := nil; end;
procedure TLibraryMaterial.dep_004F0798(const Value: AnsiString); begin end;
procedure TLibraryMaterial.dep_004F0888(const Value: AnsiString); begin end;
function TMaterialList.dep_004F0D48(const Name: AnsiString): TLibraryMaterial; begin Result := nil; end;
function TMaterialList.dep_004F0C24: TLibraryMaterial; begin Result := nil; end;
function TChunkList.dep_00556C80(Find: TChunkFinder; Context: Pointer; Start: Integer): Integer; begin Result := 0; end;
function TChunkList.dep_00555718(Index: Integer): TChunk; begin Result := nil; end;
function TSurface.dep_00556908(Tag: Cardinal): Single; begin Result := 0; end;
procedure TSurface.dep_00556D00(Tag: Cardinal; out Color: TRgbVector); begin end;
function TSurface.dep_00556D70(Tag: Cardinal): Word; begin Result := 0; end;
function TSurface.dep_00556D4C(Tag: Cardinal): Word; begin Result := 0; end;
function TSurface.dep_00556C58: TChunkList; begin Result := nil; end;
function TContentSearch.dep_00556EF8(const Path: AnsiString): AnsiString; begin Result := ''; end;
function dep_00554EB0(Chunk: TChunk; Context: Pointer): Boolean; begin Result := False; end;
function dep_00554E28(const Path: AnsiString): AnsiString; begin Result := ''; end;
function dep_00554E68: TContentSearch; begin Result := nil; end;
function dep_004C3618(const Path: AnsiString): Boolean; begin Result := False; end;
function dep_004EC1A4(Texture: TTexture): Boolean; begin Result := False; end;
function dep_0040D1C0(const Path: AnsiString): AnsiString; begin Result := ''; end;
function dep_004A6410(Power, Base: Single): Single; begin Result := 0; end;
function dep_004A6A5C(Value: Single): Integer; begin Result := 0; end;
function dep_004A21E8(Red, Green, Blue, Alpha: Single): TColorVector; begin end;

function TLwoVectorFile.dep_005091FC: TImportOwner; begin Result := nil; end;

procedure TLwoVectorFile.AddSurface(Surface: TSurface; Lwo: TObject);
var
  Library_: TMaterialLibrary;
  Material, ReflectionMaterial: TLibraryMaterial;
  Color: TRgbVector;
  Param, Transparency, Reflection: Single;
  Flags: Word;
  FileName: AnsiString;
  Index: Integer;
begin
  if GetOwner is TC004F6BEC then
  begin
    Library_ := TC004F6BEC(GetOwner).MaterialLibrary;
    if Assigned(Library_) then
    begin
      Material := Library_.Materials.dep_004F0D48(Surface.Name);
      if not Assigned(Material) then
      begin
        Material := Library_.Materials.dep_004F0C24;
        Material.dep_004F0798(Surface.Name);
        with Material.Material.FrontProperties do
        begin
          Transparency := Surface.dep_00556908(dep_008F6248);
          if Transparency <> 0 then
            Material.Material.dep_004EF134(1);
          Surface.dep_00556D00(dep_008F6234, Color);
          Ambient.dep_004E9A90(dep_004A21E8(0, 0, 0, 1));
          Param := Surface.dep_00556908(dep_008F623C);
          Diffuse.dep_004E9A90(dep_004A21E8(Color[0] * Param, Color[1] * Param, Color[2] * Param, Transparency));
          Param := Surface.dep_00556908(dep_008F6238);
          Emission.dep_004E9A90(dep_004A21E8(Color[0] * Param, Color[1] * Param, Color[2] * Param, 1));
          Param := Surface.dep_00556908(dep_008F6240);
          Specular.dep_004E9A90(dep_004A21E8(Color[0] * Param, Color[1] * Param, Color[2] * Param, 1));
          Param := Surface.dep_00556908(dep_008F624C);
          dep_004EA064(dep_004A6A5C(dep_004A6410(2, 7 * Param)));
          Flags := Surface.dep_00556D70(dep_008F6250);
          if (Flags and 2) = 2 then
            AssignTo(Material.Material.dep_004EF108);
          Reflection := Surface.dep_00556908(dep_008F6244);
          if Reflection > 0 then
          begin
            Flags := Surface.dep_00556D70(dep_008F6254);
            if Flags > 1 then
            begin
              Flags := Surface.dep_00556D4C(dep_008F6258);
              Index := Surface.dep_00556C58.dep_00556C80(dep_00554EB0, @Flags, 0);
              if Index <> -1 then
              begin
                FileName := Surface.dep_00556C58.dep_00555718(Index).ParamAddr(dep_008F6274);
                FileName := dep_00554E68.dep_00556EF8(dep_00554E28(FileName));
                if dep_004C3618(FileName) then
                try
                  if not dep_004EC1A4(Material.Material.dep_004EF158) then
                    ReflectionMaterial := Material
                  else
                    ReflectionMaterial := Library_.Materials.dep_004F0C24;
                  with ReflectionMaterial do
                  begin
                    Material.dep_004EF158.Image.LoadFromFile(FileName);
                    Material.dep_004EF158.dep_004EC124(False);
                    with Material.dep_004EF158 do
                    begin
                      dep_004EC250(4);
                      if Reflection < 100 then
                        dep_004EC114(2)
                      else
                        dep_004EC114(0);
                    end;
                  end;
                  Material.dep_004F0888('REFL_' + dep_0040D1C0(FileName));
                except
                  on E: TC004E9198 do begin
                    if not dep_005091FC.IgnoreMissingTextures then
                      raise;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
end.
