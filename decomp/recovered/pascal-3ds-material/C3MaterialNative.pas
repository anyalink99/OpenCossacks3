unit C3MaterialNative;
{ Explicit native ABI views. Uninstalled service models support owned CPU fixtures. }
{$C-}{$ALIGN ON}{$R-}
interface
uses Classes,SysUtils,C3ImportNative;
type
 TVector=array[0..3]of Single;
 TShininess=0..128;
 TTextureChanges=set of (tcImage,tcParams);
 TTextureMode=(tmDecal,tmModulate,tmBlend,tmReplace);
 ETexture=class(Exception);
 TMaterialUpdateable=class(TPersistent)
 public
  FOwner:TPersistent;OnNotifyChange:TNotifyEvent;UpdateCount:Integer;Updating:Boolean;
  constructor Create(AOwner:TPersistent);virtual;
  procedure NotifyChange(Sender:TObject);virtual;
 end;
 TMipmapView=class(TPersistent)
 public
  Owner:TPersistent;BaseLevel,MaxLevel:Integer;MinLOD,MaxLOD:Single;
  constructor Create(AOwner:TPersistent);
  procedure SetBaseLevel(Value:Integer);procedure SetMaxLevel(Value:Integer);
  procedure SetMinLOD(Value:Single);procedure SetMaxLOD(Value:Single);
  class function DefaultBaseLevel:Integer;class function DefaultMaxLevel:Integer;
  class function DefaultMinLOD:Single;class function DefaultMaxLOD:Single;
 end;
 TCoordinateView=class(TPersistent);
 TTextureItemView=class(TPersistent)
 public procedure NotifyTexMapChange(Sender:TObject);
 end;
 TMaterialTexture=class;
 TTexturePacketView=class(TPersistent)
 public NativePrefix:array[0..7]of Byte;Texture:TMaterialTexture;
 end;
 TShaderTexturesView=class(TPersistent)
 public procedure SetRequested(const Value:Boolean);
 end;
 TMaterialColor=class(TMaterialUpdateable)
 public
 FColor:TVector;DefaultColor:Pointer;
  procedure SetColor(const Value:TVector);
  procedure SetVector(X,Y,Z,W:Single);
  property Color:TVector read FColor write SetColor;
 end;
 TMaterialFace=class(TMaterialUpdateable)
 public

  Ambient,Diffuse,Specular,Emission:TMaterialColor;PolygonMode:Byte;FShininess:TShininess;
  constructor Create(AOwner:TPersistent);override;
  procedure SetShininess(const Value:TShininess);
  procedure SetPolygonMode(const Value:Byte);
  procedure SetAmbient(const Value:TMaterialColor);procedure SetDiffuse(const Value:TMaterialColor);
  procedure SetEmission(const Value:TMaterialColor);procedure SetSpecular(const Value:TMaterialColor);
  property Shininess:TShininess write SetShininess;
 end;
 TMaterialImage=class(TMaterialUpdateable)
 public
  NativeBase:array[0..15]of Byte;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure LoadFromFile(const Name:AnsiString);virtual;abstract;
 end;
 TMaterialTexture=class(TMaterialUpdateable)
 public
 Handle:Pointer;
  FTextureMode:TTextureMode;Wrap,Target,Format,MinFilter,MagFilter:Byte;Changes:TTextureChanges;
  FDisabled:Boolean;Image:TMaterialImage;
  ImageAlpha:Byte;Pad:array[0..2]of Byte;Brightness,Gamma:Single;
  MappingMode:Byte;Pad2:array[0..2]of Byte;SCoord,TCoord,RCoord,QCoord:TCoordinateView;
  NativeMiddle:array[0..15]of Byte;FilteringQuality:Byte;
  NativeMore:array[0..122]of Byte;EnvColor:TMaterialColor;NormalMapScale:Single;Mipmap:TMipmapView;
  constructor Create(AOwner:TPersistent);override;
  procedure NotifyImageChange;procedure NotifyParamsChange;
  function GetEnabled:Boolean;
  procedure SetEnvColor(const Value:TMaterialColor);procedure SetNormalMapScale(const Value:Single);
  procedure SetMagFilter(const Value:Byte);procedure SetFilteringQuality(const Value:Byte);
  function MipmapControlEnabledStored:Boolean;
  function GetMipmapControlEnabled:Boolean;procedure SetMipmapControlEnabled(const Value:Boolean);
  function GetMipmapControlBaseLevel:Integer;procedure SetMipmapControlBaseLevel(const Value:Integer);
  function GetMipmapControlMaxLevel:Integer;procedure SetMipmapControlMaxLevel(const Value:Integer);
  function GetMipmapControlMinLOD:Single;procedure SetMipmapControlMinLOD(const Value:Single);
  function GetMipmapControlMaxLOD:Single;procedure SetMipmapControlMaxLOD(const Value:Single);
  function GetMappingSCoordinates:TCoordinateView;procedure SetMappingSCoordinates(const Value:TCoordinateView);
  function GetMappingTCoordinates:TCoordinateView;procedure SetMappingTCoordinates(const Value:TCoordinateView);
  function GetMappingRCoordinates:TCoordinateView;procedure SetMappingRCoordinates(const Value:TCoordinateView);
  function GetMappingQCoordinates:TCoordinateView;procedure SetMappingQCoordinates(const Value:TCoordinateView);
  procedure SetDisabled(const Value:Boolean);
  procedure SetTextureMode(const Value:TTextureMode);
  property Disabled:Boolean read FDisabled write SetDisabled;
  property TextureMode:TTextureMode read FTextureMode write SetTextureMode;
 end;
 TSurfaceMaterial=class(TMaterialUpdateable)
 public

  FrontProperties,BackProperties:TMaterialFace;BlendingMode:Byte;Pad:array[0..2]of Byte;
  TextureLibrary:Pointer;LibTextureName:AnsiString;LibTexture:TTexturePacketView;FTexture:TMaterialTexture;TextureEx:Pointer;MaterialLibrary:Pointer;
  LibMaterialName:AnsiString;MaterialOptions,FaceCulling:Byte;Pad2:array[0..1]of Byte;
  LibMaterial:Pointer;RegUserEnabled,NotifyTexEnabled:Boolean;
  function GetTexture:TMaterialTexture;
  procedure NotifyTexMapChange(Sender:TObject);
  procedure SetBackProperties(const Value:TMaterialFace);procedure SetFrontProperties(const Value:TMaterialFace);
  procedure SetBlendingMode(const Value:Byte);procedure SetFaceCulling(const Value:Byte);
  property Texture:TMaterialTexture read GetTexture;
 end;
 TLibraryMaterial=class(TCollectionItem)
 public
  Users:Pointer;FName:AnsiString;NameHash:Integer;Material:TSurfaceMaterial;
  TextureOffset,TextureScale:Pointer;TextureMatrixIsIdentity:Boolean;Pad:array[0..2]of Byte;
  TextureMatrix:array[0..15]of Single;Texture2Name:AnsiString;Shader:Pointer;
  Notifying:Boolean;Pad2:array[0..2]of Byte;Texture2Cache:Pointer;Tag:Integer;
  FRequested:Boolean;Pad3:array[0..2]of Byte;ShaderTextures:TShaderTexturesView;
  constructor Create(Collection:TCollection);override;
  procedure SetName(const Value:AnsiString);
  class function ComputeNameHashKey(const Name:AnsiString):Integer;
  procedure SetRequested(const Value:Boolean);
  property Name:AnsiString read FName write SetName;
 end;
 TLibraryMaterials=class(TOwnedCollection)
 public
  function Add:TLibraryMaterial;
  function GetLibMaterialByName(const Name:AnsiString):TLibraryMaterial;
  function GetLibMaterialIndexByName(const Name:AnsiString):Integer;
 end;
 TMaterialLibraryView=class(TPersistent)
 public
  NativePrefix:array[0..47]of Byte;Materials:TLibraryMaterials;
 end;
 TMaterialMeshView=class(TImportOwner);
procedure CopyVector(var D:TVector;const S:TVector);
function VectorMake(X,Y,Z,W:Single):TVector;
procedure ScaleVector(var V:TVector;Factor:Single);
function RoundSingle(Value:Single):Integer;
type TFixtureImageFactory=function:TMaterialImage;
var FixtureImageFactory:TFixtureImageFactory;
implementation
constructor TMaterialFace.Create(AOwner:TPersistent);begin inherited Create(AOwner);FShininess:=1;end;
constructor TMaterialTexture.Create(AOwner:TPersistent);
begin inherited Create(AOwner);FDisabled:=True;if Assigned(FixtureImageFactory)then Image:=FixtureImageFactory;end;
constructor TMaterialUpdateable.Create(AOwner:TPersistent);begin inherited Create;FOwner:=AOwner;end;
procedure TMaterialUpdateable.NotifyChange(Sender:TObject);begin if Assigned(OnNotifyChange)then OnNotifyChange(Sender);end;
constructor TMipmapView.Create(AOwner:TPersistent);begin inherited Create;Owner:=AOwner;BaseLevel:=DefaultBaseLevel;MaxLevel:=DefaultMaxLevel;MinLOD:=DefaultMinLOD;MaxLOD:=DefaultMaxLOD;end;
procedure TMipmapView.SetBaseLevel(Value:Integer);begin BaseLevel:=Value;end;
procedure TMipmapView.SetMaxLevel(Value:Integer);begin MaxLevel:=Value;end;
procedure TMipmapView.SetMinLOD(Value:Single);begin MinLOD:=Value;end;
procedure TMipmapView.SetMaxLOD(Value:Single);begin MaxLOD:=Value;end;
class function TMipmapView.DefaultBaseLevel:Integer;begin Result:=0;end;
class function TMipmapView.DefaultMaxLevel:Integer;begin Result:=1000;end;
class function TMipmapView.DefaultMinLOD:Single;begin Result:=-1000;end;
class function TMipmapView.DefaultMaxLOD:Single;begin Result:=1000;end;
procedure TTextureItemView.NotifyTexMapChange(Sender:TObject);begin end;
procedure TShaderTexturesView.SetRequested(const Value:Boolean);begin end;
procedure CopyVector(var D:TVector;const S:TVector);begin D:=S;end;
procedure TMaterialColor.SetColor(const Value:TVector);begin CopyVector(FColor,Value);end;
procedure TMaterialColor.SetVector(X,Y,Z,W:Single);begin FColor[0]:=X;FColor[1]:=Y;FColor[2]:=Z;FColor[3]:=W;end;
procedure TMaterialFace.SetShininess(const Value:TShininess);begin if FShininess<>Value then if Value=0 then FShininess:=1 else FShininess:=Value;end;
procedure TMaterialFace.SetPolygonMode(const Value:Byte);begin if PolygonMode<>Value then PolygonMode:=Value;end;
procedure TMaterialFace.SetAmbient(const Value:TMaterialColor);begin Ambient.FColor:=Value.FColor;end;
procedure TMaterialFace.SetDiffuse(const Value:TMaterialColor);begin Diffuse.FColor:=Value.FColor;end;
procedure TMaterialFace.SetEmission(const Value:TMaterialColor);begin Emission.FColor:=Value.FColor;end;
procedure TMaterialFace.SetSpecular(const Value:TMaterialColor);begin Specular.FColor:=Value.FColor;end;
procedure TMaterialTexture.NotifyImageChange;begin Include(Changes,tcImage);end;
procedure TMaterialTexture.NotifyParamsChange;begin Include(Changes,tcParams);end;
procedure TMaterialTexture.SetDisabled(const Value:Boolean);
begin
 if FDisabled<>Value then begin
  FDisabled:=Value;
  if (FOwner<>nil)or(FOwner is TSurfaceMaterial)or(FOwner is TTextureItemView)then begin
   if FOwner is TSurfaceMaterial then TSurfaceMaterial(FOwner).NotifyTexMapChange(Self);
   if FOwner is TTextureItemView then TTextureItemView(FOwner).NotifyTexMapChange(Self);
  end;
 end;
end;
procedure TMaterialTexture.SetTextureMode(const Value:TTextureMode);begin if FTextureMode<>Value then begin FTextureMode:=Value;NotifyParamsChange;end;end;
function TMaterialTexture.GetEnabled:Boolean;begin Result:=not FDisabled;end;
procedure TMaterialTexture.SetEnvColor(const Value:TMaterialColor);begin EnvColor.Assign(Value);NotifyParamsChange;end;
procedure TMaterialTexture.SetMagFilter(const Value:Byte);begin if MagFilter<>Value then begin MagFilter:=Value;NotifyParamsChange;end;end;
procedure TMaterialTexture.SetFilteringQuality(const Value:Byte);begin if FilteringQuality<>Value then begin FilteringQuality:=Value;NotifyParamsChange;end;end;
procedure TMaterialTexture.SetNormalMapScale(const Value:Single);begin if Value<>NormalMapScale then begin NormalMapScale:=Value;if Format=12 then NotifyImageChange;end;end;
function TMaterialTexture.MipmapControlEnabledStored:Boolean;begin Result:=Assigned(Mipmap);end;
function TMaterialTexture.GetMipmapControlEnabled:Boolean;begin Result:=MipmapControlEnabledStored;end;
procedure TMaterialTexture.SetMipmapControlEnabled(const Value:Boolean);
begin if Value and not MipmapControlEnabledStored then begin Mipmap:=TMipmapView.Create(Self);NotifyParamsChange;end
 else if not Value and MipmapControlEnabledStored then begin FreeAndNil(Mipmap);NotifyParamsChange;end;end;
procedure TMaterialTexture.SetMipmapControlBaseLevel(const Value:Integer);begin if MipmapControlEnabledStored then Mipmap.SetBaseLevel(Value);end;
procedure TMaterialTexture.SetMipmapControlMaxLevel(const Value:Integer);begin if MipmapControlEnabledStored then Mipmap.SetMaxLevel(Value);end;
procedure TMaterialTexture.SetMipmapControlMinLOD(const Value:Single);begin if MipmapControlEnabledStored then Mipmap.SetMinLOD(Value);end;
procedure TMaterialTexture.SetMipmapControlMaxLOD(const Value:Single);begin if MipmapControlEnabledStored then Mipmap.SetMaxLOD(Value);end;
function TMaterialTexture.GetMipmapControlBaseLevel:Integer;begin if MipmapControlEnabledStored then Result:=Mipmap.BaseLevel else Result:=TMipmapView.DefaultBaseLevel;end;
function TMaterialTexture.GetMipmapControlMaxLevel:Integer;begin if MipmapControlEnabledStored then Result:=Mipmap.MaxLevel else Result:=TMipmapView.DefaultMaxLevel;end;
function TMaterialTexture.GetMipmapControlMinLOD:Single;begin if MipmapControlEnabledStored then Result:=Mipmap.MinLOD else Result:=TMipmapView.DefaultMinLOD;end;
function TMaterialTexture.GetMipmapControlMaxLOD:Single;begin if MipmapControlEnabledStored then Result:=Mipmap.MaxLOD else Result:=TMipmapView.DefaultMaxLOD;end;
function TMaterialTexture.GetMappingSCoordinates:TCoordinateView;begin Result:=SCoord;end;
function TMaterialTexture.GetMappingTCoordinates:TCoordinateView;begin Result:=TCoord;end;
function TMaterialTexture.GetMappingRCoordinates:TCoordinateView;begin Result:=RCoord;end;
function TMaterialTexture.GetMappingQCoordinates:TCoordinateView;begin Result:=QCoord;end;
procedure TMaterialTexture.SetMappingSCoordinates(const Value:TCoordinateView);begin GetMappingSCoordinates.Assign(Value);end;
procedure TMaterialTexture.SetMappingTCoordinates(const Value:TCoordinateView);begin GetMappingTCoordinates.Assign(Value);end;
procedure TMaterialTexture.SetMappingRCoordinates(const Value:TCoordinateView);begin GetMappingRCoordinates.Assign(Value);end;
procedure TMaterialTexture.SetMappingQCoordinates(const Value:TCoordinateView);begin GetMappingQCoordinates.Assign(Value);end;
procedure TSurfaceMaterial.NotifyTexMapChange(Sender:TObject);begin end;
function TSurfaceMaterial.GetTexture:TMaterialTexture;
begin if Assigned(LibTexture)then Result:=LibTexture.Texture
 else begin if FTexture=nil then FTexture:=TMaterialTexture.Create(Self);Result:=FTexture;end;end;
procedure TSurfaceMaterial.SetBackProperties(const Value:TMaterialFace);begin if BackProperties=nil then BackProperties:=TMaterialFace.Create(Self);BackProperties.Assign(Value);end;
procedure TSurfaceMaterial.SetFrontProperties(const Value:TMaterialFace);begin FrontProperties.Assign(Value);end;
procedure TSurfaceMaterial.SetBlendingMode(const Value:Byte);begin if BlendingMode<>Value then BlendingMode:=Value;end;
procedure TSurfaceMaterial.SetFaceCulling(const Value:Byte);begin if FaceCulling<>Value then FaceCulling:=Value;end;
procedure TLibraryMaterial.SetName(const Value:AnsiString);begin FName:=Value;NameHash:=ComputeNameHashKey(Value);end;
constructor TLibraryMaterial.Create(Collection:TCollection);
begin inherited Create(Collection);Material:=TSurfaceMaterial.Create(Self);Material.FrontProperties:=TMaterialFace.Create(Material);
 with Material.FrontProperties do begin Ambient:=TMaterialColor.Create(Self);Diffuse:=TMaterialColor.Create(Self);Specular:=TMaterialColor.Create(Self);Emission:=TMaterialColor.Create(Self);end;
end;
class function TLibraryMaterial.ComputeNameHashKey(const Name:AnsiString):Integer;
var I,N:Integer;
begin N:=Length(Name);Result:=N;for I:=1 to N do Result:=(Result shl 1)+Byte(Name[I]);end;
procedure TLibraryMaterial.SetRequested(const Value:Boolean);
begin if FRequested<>Value then begin FRequested:=Value;ShaderTextures.SetRequested(Value);end;end;
function TLibraryMaterials.Add:TLibraryMaterial;begin Result:=inherited Add as TLibraryMaterial;end;
function TLibraryMaterials.GetLibMaterialByName(const Name:AnsiString):TLibraryMaterial;
var I,HK:Integer;LM:TLibraryMaterial;
begin HK:=TLibraryMaterial.ComputeNameHashKey(Name);
 for I:=0 to Count-1 do begin LM:=TLibraryMaterial(inherited Items[I]);
  if(LM.NameHash=HK)and(LM.Name=Name)then begin Result:=LM;Result.SetRequested(True);Exit;end;
 end;Result:=nil;
end;
function TLibraryMaterials.GetLibMaterialIndexByName(const Name:AnsiString):Integer;
var LM:TLibraryMaterial;
begin LM:=GetLibMaterialByName(Name);if Assigned(LM)then Result:=LM.Index else Result:=-1;end;
function VectorMake(X,Y,Z,W:Single):TVector;begin Result[0]:=X;Result[1]:=Y;Result[2]:=Z;Result[3]:=W;end;
procedure ScaleVector(var V:TVector;Factor:Single);var I:Integer;begin for I:=0 to 3 do V[I]:=V[I]*Factor;end;
function RoundSingle(Value:Single):Integer;begin Result:=Round(Value);end;
end.
