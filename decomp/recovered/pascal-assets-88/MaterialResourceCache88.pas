unit MaterialResourceCache88;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses Classes,SysUtils,DDSBuffers88,MaterialDefinitions88;
type
 TTextureCompressionMode=(tcDefault,tcNone,tcStandard,tcHighQuality,tcHighSpeed);
 TMaterialResourceView=class;
 TPersistentTextureImageTag=class(TObject);
 TFileTextureImageTag=class(TObject)
  procedure SetPictureFileName(const Name:AnsiString);
 end;
 TDDSTextureImageView=class(TObject)
  Reserved004:array[0..47]of Byte;IgnoreDDSDetailLevel:Boolean;Reserved035:array[0..2]of Byte;
  procedure SetDDSFileName(const Name:AnsiString);
 end;
 TTextureImageFileView=class(TObject)
 public
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure LoadFromFile(const Name:AnsiString);virtual;abstract;
 end;
 TResourceTextureView=class(TObject)
 public
  Reserved004:array[0..30]of Byte;Disabled:Boolean;Image:TTextureImageFileView;
  Reserved028:array[0..11]of Byte;MappingMode:Byte;Reserved035:array[0..2]of Byte;
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  function RequireHandle:Cardinal;virtual;abstract;
  procedure SetTextureMode(Value:Byte);procedure SetDisabled(Value:Boolean);procedure SetCompression(Value:TTextureCompressionMode);
  procedure SetImageClassName(const Value:AnsiString);procedure SetMinFilter(Value:Byte);procedure SetMagFilter(Value:Byte);
  function HandleAllocated:Boolean;procedure ReleaseImage;
 end;
 TResourceSurfaceView=class(TObject)
 public
  Reserved004:array[0..71]of Byte;
  function GetTexture:TResourceTextureView;
  procedure SetTextureLibrary(Value:Pointer);
 end;
 TResourceMaterialView=class(TCollectionItem)
 public
  Users:Pointer;Name:AnsiString;Hash:Integer;Surface:TResourceSurfaceView;
  TextureOffset,TextureScale:Pointer;MatrixIdentity:Boolean;Reserved025:array[0..2]of Byte;
  TextureMatrix:array[0..15]of Single;Texture2Name:AnsiString;Shader:Pointer;
  Notifying:Boolean;Reserved071:array[0..2]of Byte;Texture2Cache:Pointer;Tag:Integer;Requested:Boolean;Reserved07D:array[0..2]of Byte;ShaderTextures:Pointer;
  procedure SetName(const Value:AnsiString);procedure SetRequested(Value:Boolean);
 end;
 TResourceMaterialItemsView=class(TCollection)
 public
  Owner:Pointer;
  function Item(Index:Integer):TResourceMaterialView;
  function Add:TResourceMaterialView;
 end;
 TResourceLibraryView=class(TComponent)
 public
  Reserved030:Integer;Items:TResourceMaterialItemsView;TexturePaths:AnsiString;
  Reserved03C:array[0..19]of Byte;TextureLibrary:Pointer;
  constructor Create(AOwner:TComponent);override;
  function AddTextureMaterial(const Name,FileName:AnsiString;Persistent:Boolean):TResourceMaterialView;
 end;
 TRequestFlagsView=class(TObject)
 public
  constructor Create;
  procedure Clear;function Add(Value:Boolean):Integer;procedure SetItem(Index:Integer;Value:Boolean);
 end;
 TResourceUsersView=class(TObject)
  function Remove(Item:TObject):Integer;
 end;
 TMaterialResourceView=class(TComponent)
 public
  FileNames:TStrings;Requests:TRequestFlagsView;Materials:TResourceLibraryView;FileName:AnsiString;
  SharedOwner:TMaterialResourceView;NativeUsers:TResourceUsersView;
  procedure Assign(Source:TObject);
  procedure SetSharedOwner(Value:TMaterialResourceView);
  function IsShared:Boolean;procedure SharingChanged(Value:Boolean);
  function AddMaterial(const Name,ImageName:AnsiString):TResourceMaterialView;
  function AddEmpty(const Name:AnsiString):TResourceMaterialView;
  function UpdateMaterial(const Name,ImageName:AnsiString):TResourceMaterialView;
  function FindMaterial(const Name:AnsiString):TResourceMaterialView;
  function IsValidIndex(Index:Integer):Boolean;
  function Material(Index:Integer):TResourceMaterialView;
  function MaterialName(Index:Integer):AnsiString;
  function Count:Integer;
  procedure Clear;
  procedure ReleaseUnused;procedure ReleaseAll;procedure PrepareRequested;procedure ClearRequests;
  procedure LoadFromFile(const Name:AnsiString);
  procedure ReadDefinitions(Stream:TStream);
  procedure LoadFileIfExists(const Name:AnsiString);
 end;
 TMaterialResourceItemView=class(TCollectionItem)
 public
  Name,FileName:AnsiString;Resource:TMaterialResourceView;Active:Boolean;Reserved019:array[0..2]of Byte;
  procedure Assign(Source:TPersistent);override;
  function Load:Boolean;procedure Unload;procedure Release;procedure AssignResource(Source:TObject);
  function IsActive:Boolean;procedure SetActive(Value:Boolean);procedure SetFileName(const Value:AnsiString);
 end;
type
 TMaterialResourceItemsView=class(TCollection)
 public
  function Item(Index:Integer):TMaterialResourceItemView;
  function Find(Name:AnsiString):TMaterialResourceItemView;
  function Resolve(LibraryName,MaterialName:AnsiString):TResourceMaterialView;
  function AddResource:TMaterialResourceItemView;
  procedure LoadFromFile(const Name:AnsiString);procedure ReadDefinitions(Stream:TStream);
  procedure UnloadAll;procedure ReleaseAll;
 end;
function ResourceFileExists(const Name:AnsiString):Boolean;
implementation
function ResourceFileExists(const Name:AnsiString):Boolean;begin raise Exception.Create('Native resource filesystem boundary');end;
procedure TResourceTextureView.SetTextureMode(Value:Byte);begin raise Exception.Create('Native texture mode');end;
procedure TResourceTextureView.SetDisabled(Value:Boolean);begin raise Exception.Create('Native texture enable');end;
procedure TResourceTextureView.SetCompression(Value:TTextureCompressionMode);begin raise Exception.Create('Native texture compression');end;
function TResourceTextureView.HandleAllocated:Boolean;begin raise Exception.Create('Native texture handle state');end;
procedure TResourceTextureView.ReleaseImage;begin raise Exception.Create('Native texture image release');end;
function TResourceSurfaceView.GetTexture:TResourceTextureView;begin raise Exception.Create('Native lazy texture view');end;
procedure TResourceSurfaceView.SetTextureLibrary(Value:Pointer);begin raise Exception.Create('Native material texture-library binding');end;
procedure TResourceMaterialView.SetName(const Value:AnsiString);begin raise Exception.Create('Native material naming');end;
procedure TResourceMaterialView.SetRequested(Value:Boolean);begin raise Exception.Create('Native material request');end;
function TResourceMaterialItemsView.Item(Index:Integer):TResourceMaterialView;begin Result:=TResourceMaterialView(GetItem(Index));end;
function TResourceMaterialItemsView.Add:TResourceMaterialView;begin raise Exception.Create('Native material collection allocation');end;
procedure TFileTextureImageTag.SetPictureFileName(const Name:AnsiString);begin raise Exception.Create('Native file-reference texture image');end;
procedure TDDSTextureImageView.SetDDSFileName(const Name:AnsiString);begin raise Exception.Create('Native DDS texture-image loader');end;
procedure TResourceTextureView.SetImageClassName(const Value:AnsiString);begin raise Exception.Create('Native texture image class registry');end;
procedure TResourceTextureView.SetMinFilter(Value:Byte);begin raise Exception.Create('Native texture minification filter');end;
procedure TResourceTextureView.SetMagFilter(Value:Byte);begin raise Exception.Create('Native texture magnification filter');end;
function TResourceLibraryView.AddTextureMaterial(const Name,FileName:AnsiString;Persistent:Boolean):TResourceMaterialView;
var Texture:TResourceTextureView;
begin
 Result:=Items.Add;Result.SetName(Name);Texture:=Result.Surface.GetTexture;
 Texture.SetMinFilter(5);Texture.SetMagFilter(1);Texture.SetTextureMode(1);Texture.SetDisabled(False);
 if Persistent then begin
  Texture.SetImageClassName(TPersistentTextureImageTag.ClassName);
  if FileName<>''then Texture.Image.LoadFromFile(FileName);
 end else if IsDDSFile(FileName)then begin
  Texture.SetImageClassName(TDDSTextureImageView.ClassName);TDDSTextureImageView(Texture.Image).SetDDSFileName(FileName);
 end else begin
  Texture.SetImageClassName(TFileTextureImageTag.ClassName);TFileTextureImageTag(Texture.Image).SetPictureFileName(FileName);
 end;
end;
procedure TRequestFlagsView.Clear;begin raise Exception.Create('Native request flags clear');end;
function TRequestFlagsView.Add(Value:Boolean):Integer;begin raise Exception.Create('Native request append');end;
procedure TRequestFlagsView.SetItem(Index:Integer;Value:Boolean);begin raise Exception.Create('Native request mutation');end;
constructor TResourceLibraryView.Create(AOwner:TComponent);begin raise Exception.Create('Native owning material library factory');end;
constructor TRequestFlagsView.Create;begin raise Exception.Create('Native owning byte-list factory');end;
function TResourceUsersView.Remove(Item:TObject):Integer;begin raise Exception.Create('Native shared-resource users');end;
function TMaterialResourceView.IsShared:Boolean;begin raise Exception.Create('Native resource sharing predicate');end;
procedure TMaterialResourceView.SharingChanged(Value:Boolean);begin raise Exception.Create('Native resource ownership callback');end;
procedure TMaterialResourceView.SetSharedOwner(Value:TMaterialResourceView);
begin
 if Value<>nil then begin
  if not IsShared then begin FileNames.Destroy;Requests.Destroy;Materials.Destroy;end
  else SharedOwner.NativeUsers.Remove(Self);
  SharedOwner:=Value;FileNames:=Value.FileNames;Requests:=Value.Requests;Materials:=Value.Materials;FileName:=Value.FileName;SharingChanged(True);Exit;
 end else begin
  if IsShared then begin
  FileNames:=TStringList.Create;Requests:=TRequestFlagsView.Create;Materials:=TResourceLibraryView.Create(Self);
  SharedOwner.NativeUsers.Remove(Self);
  end;
  SharedOwner:=nil;FileName:='';SharingChanged(True);
 end;
end;
function TMaterialResourceView.FindMaterial(const Name:AnsiString):TResourceMaterialView;begin raise Exception.Create('Native material name lookup');end;
function OpenResourceStream(const Name:AnsiString;Mode:Word;Flags:Integer):TStream;begin raise Exception.Create('Native owned read-only resource stream factory');end;
procedure TMaterialResourceView.LoadFromFile(const Name:AnsiString);
var Stream:TStream;
begin
 if ResourceFileExists(Name)then begin
  Stream:=OpenResourceStream(Name,$20,0);
  try ReadDefinitions(Stream);finally Stream.Free;end;
 end;
end;
procedure TMaterialResourceView.ReadDefinitions(Stream:TStream);begin raise Exception.Create('Retained native material definition stream reader');end;
function TMaterialResourceItemView.IsActive:Boolean;begin raise Exception.Create('Native resource-item active state');end;
procedure TMaterialResourceView.Assign(Source:TObject);
begin if(Source<>nil)and(Source is TMaterialResourceView)then SetSharedOwner(TMaterialResourceView(Source).SharedOwner);end;
function TMaterialResourceView.AddMaterial(const Name,ImageName:AnsiString):TResourceMaterialView;
begin
 if not ResourceFileExists(ImageName)then Result:=AddEmpty(Name)
 else begin
  Result:=Materials.AddTextureMaterial(Name,ImageName,False);
  Result.Surface.GetTexture.SetTextureMode(1);Result.Surface.GetTexture.SetDisabled(False);Result.Surface.GetTexture.SetCompression(tcHighSpeed);
  FileNames.Add(ImageName);Requests.Add(True);
 end;
end;
function TMaterialResourceView.AddEmpty(const Name:AnsiString):TResourceMaterialView;
begin
 Result:=Materials.Items.Add;Result.Surface.SetTextureLibrary(Materials.TextureLibrary);
 Result.Surface.GetTexture.SetTextureMode(1);Result.Surface.GetTexture.SetDisabled(False);Result.Surface.GetTexture.SetCompression(tcHighSpeed);
 Result.SetName(Name);FileNames.Add('');Requests.Add(False);
end;
function TMaterialResourceView.UpdateMaterial(const Name,ImageName:AnsiString):TResourceMaterialView;
var Material:TResourceMaterialView;
begin
 Material:=FindMaterial(Name);
 if Material<>nil then begin
  if ResourceFileExists(ImageName)then if FileNames[Material.Index]<>ImageName then begin
   Material.Surface.GetTexture.Image.LoadFromFile(ImageName);FileNames[Material.Index]:=ImageName;Requests.SetItem(Material.Index,True);
  end;
 end else Material:=AddMaterial(Name,ImageName);
 Result:=Material;
end;
function TMaterialResourceView.IsValidIndex(Index:Integer):Boolean;
begin if(Index>=0)and(Index<Materials.Items.Count)then Result:=True else Result:=False;end;
function TMaterialResourceView.Material(Index:Integer):TResourceMaterialView;
begin if IsValidIndex(Index)then Result:=Materials.Items.Item(Index);end;
function TMaterialResourceView.MaterialName(Index:Integer):AnsiString;
var M:TResourceMaterialView;
begin M:=Material(Index);if M<>nil then Result:=M.Name else Result:='';end;
function TMaterialResourceView.Count:Integer;
begin if Materials<>nil then Result:=Materials.Items.Count else Result:=0;end;
procedure TMaterialResourceView.Clear;
begin SetSharedOwner(nil);Materials.Items.Clear;FileNames.Clear;Requests.Clear;end;
procedure TMaterialResourceView.ReleaseUnused;
var I:Integer;
begin for I:=Materials.Items.Count-1 downto 0 do if not Materials.Items.Item(I).Surface.GetTexture.HandleAllocated then begin
 Materials.Items.Item(I).Surface.GetTexture.RequireHandle;Materials.Items.Item(I).SetRequested(True);end;end;
procedure TMaterialResourceView.ReleaseAll;
var I:Integer;
begin for I:=Materials.Items.Count-1 downto 0 do begin Materials.Items.Item(I).Surface.GetTexture.ReleaseImage;Materials.Items.Item(I).SetRequested(False);end;end;
procedure TMaterialResourceView.PrepareRequested;
var I:Integer;
begin for I:=Materials.Items.Count-1 downto 0 do if Materials.Items.Item(I).Requested then Materials.Items.Item(I).Surface.GetTexture.RequireHandle;end;
procedure TMaterialResourceView.ClearRequests;
var I:Integer;
begin for I:=Materials.Items.Count-1 downto 0 do Materials.Items.Item(I).SetRequested(False);end;
procedure TMaterialResourceView.LoadFileIfExists(const Name:AnsiString);
begin if ResourceFileExists(Name)then begin LoadFromFile(Name);FileName:=Name;end;end;
function TMaterialResourceItemView.Load:Boolean;
begin if ResourceFileExists(FileName)then begin Resource.LoadFileIfExists(FileName);Active:=True;Result:=True;end else begin Active:=False;Result:=False;end;end;
procedure TMaterialResourceItemView.Unload;begin Active:=False;Resource.Clear;end;
procedure TMaterialResourceItemView.Release;begin Resource.ReleaseAll;end;
procedure TMaterialResourceItemView.AssignResource(Source:TObject);begin Resource.Assign(Source);end;
procedure TMaterialResourceItemView.SetActive(Value:Boolean);
begin if Value<>Active then if Value then Load else Unload;end;
procedure TMaterialResourceItemView.SetFileName(const Value:AnsiString);
begin if not SameText(FileName,Value)then begin FileName:=Value;if IsActive then Load;end;end;
procedure TMaterialResourceItemView.Assign(Source:TPersistent);
begin if Source is TMaterialResourceItemView then with TMaterialResourceItemView(Source)do begin
 Self.Name:=Name;Self.FileName:=FileName;Self.Resource.Assign(Resource);Self.Active:=Active;
end;end;
function TMaterialResourceItemsView.Item(Index:Integer):TMaterialResourceItemView;
begin if(Index>=0)and(Index<Count)then Result:=TMaterialResourceItemView(GetItem(Index));end;
function TMaterialResourceItemsView.Find(Name:AnsiString):TMaterialResourceItemView;
var I:Integer;
begin Result:=nil;for I:=0 to Count-1 do if SameText(Item(I).Name,Name)then begin Result:=Item(I);Break;end;end;
function TMaterialResourceItemsView.Resolve(LibraryName,MaterialName:AnsiString):TResourceMaterialView;
var Entry:TMaterialResourceItemView;
begin Entry:=Find(LibraryName);if Entry<>nil then Result:=Entry.Resource.FindMaterial(MaterialName)else Result:=nil;end;
function TMaterialResourceItemsView.AddResource:TMaterialResourceItemView;
begin Result:=inherited Add as TMaterialResourceItemView;end;
procedure TMaterialResourceItemsView.LoadFromFile(const Name:AnsiString);
var Stream:TStream;
begin if ResourceFileExists(Name)then begin Stream:=OpenResourceStream(Name,$20,0);try ReadDefinitions(Stream);finally Stream.Free;end;end;end;
procedure TMaterialResourceItemsView.ReadDefinitions(Stream:TStream);
var Doc:TDefinitionDocument;I:Integer;Text:AnsiString;Node:TDefinitionNode;Entry:TMaterialResourceItemView;
begin
 Doc:=TDefinitionDocument.Create;Doc.LoadFromStream(Stream);
 for I:=0 to Doc.Count-1 do begin
  Node:=Doc.Item(I);Entry:=AddResource;
  if Node.ReadParamString(Text,'MaterialLibraryInterfaceName')then Entry.Name:=Text;
  if Node.ReadParamString(Text,'MaterialLibraryInterfaceFileName')then Entry.SetFileName(Text);
 end;
 Doc.Destroy;
end;
procedure TMaterialResourceItemsView.UnloadAll;
var I:Integer;begin for I:=0 to Count-1 do Item(I).Unload;end;
procedure TMaterialResourceItemsView.ReleaseAll;
var I:Integer;begin for I:=0 to Count-1 do Item(I).Release;end;
end.
