unit MaterialDefinitions88;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses Classes,SysUtils,C3MaterialNative;
type
 TDefinitionNode=class(TObject)
 public
  Reserved004:array[0..15]of Byte;Name:AnsiString;Reserved018:Integer;
  function FindChild(const Name:AnsiString):TDefinitionNode;
  function Count:Integer;
  function Item(Index:Integer):TDefinitionNode;
  function ReadParamString(var Value:AnsiString;const Name:AnsiString):Boolean;
  function ReadString(const Name,Default:AnsiString):AnsiString;
  function ReadInteger(const Name:AnsiString;Default:Integer):Integer;
  function ReadParamInteger(var Value:Integer;const Name:AnsiString):Boolean;
  function ReadParamFloat(var Value:Single;const Name:AnsiString):Boolean;
  function ReadParamBoolean(var Value:Boolean;const Name:AnsiString):Boolean;
  function ReadVector(var Value:TVector;const Name:AnsiString;Count:Integer):Boolean;
  function HasChild(const Name:AnsiString):Boolean;
  function VectorOrDefault(const Name:AnsiString;const Default:TVector;Count:Integer):TVector;
  function ReadBoolean(const Name:AnsiString;Default:Boolean):Boolean;
  function ReadFloat(const Name:AnsiString;Default:Single):Single;
  procedure ReadSet(const Name:AnsiString;const Names:array of AnsiString;var Value;Size:Integer);
  procedure WriteSet(const Name:AnsiString;const Names:array of AnsiString;const Value;Size:Integer);
  procedure WriteBoolean(const Name:AnsiString;Value:Boolean);
  procedure WriteFloat(const Name:AnsiString;Value:Single);
  procedure WriteInteger(const Name:AnsiString;Value:Integer);
  procedure WriteString(const Name,Value:AnsiString);
 end;
 TLinkedTexturePacketView=class(TTexturePacketView)
 public
  LibName:AnsiString;RefCount:Integer;
  procedure AddRef;procedure Release;
 end;
 TLinkedTextureLibraryView=class(TObject)
  function Find(const Name:AnsiString):TTexturePacketView;
 end;
 TLinkedMaterialLibraryView=class(TObject)
  Reserved004:array[0..75]of Byte;TextureLibrary:Pointer;
 end;
 TLinkedMaterialView=class(TCollectionItem)
 public
  Users:Pointer;Name:AnsiString;
  procedure RegisterUser(User:TObject);procedure UnregisterUser(User:TObject);
 end;
 TTextureExtrasView=class(TObject)
  procedure Notify;
 end;
 TMaterialOption=(moIgnoreFog,moNoLighting);
 TMaterialOptions=set of TMaterialOption;
 TSurfaceDefinitionView=class(TMaterialUpdateable)
 public
  { Native76-byte material; the older C3 owning fixture adapter uses A8/80. }
  FrontProperties,BackProperties:TMaterialFace;BlendingMode:Byte;Reserved021:array[0..2]of Byte;
  TextureLibrary:Pointer;LibTextureName:AnsiString;LibTexture:TTexturePacketView;
  FTexture:TMaterialTexture;TextureEx,MaterialLibrary:Pointer;LibMaterialName:AnsiString;
  MaterialOptions:TMaterialOptions;FaceCulling:Byte;Reserved042:array[0..1]of Byte;LibMaterial:Pointer;
  RegUserEnabled,NotifyTexEnabled:Boolean;
  Reserved04A:array[0..1]of Byte;
  procedure SetBlendingMode(const Value:Byte);
  procedure SetFaceCulling(const Value:Byte);
  function GetTexture:TMaterialTexture;
  property Texture:TMaterialTexture read GetTexture;
  procedure SetOptions(const Value:TMaterialOptions);
  procedure SetTextureName(const Value:AnsiString);
  function GetBack:TMaterialFace;
  function GetTextureLibrary:Pointer;procedure SetTextureLibrary(Value:Pointer);
  procedure SetLibTexture(Value:TTexturePacketView);procedure SetMaterialLibrary(Value:Pointer);
  procedure SetMaterialName(const Value:AnsiString);procedure SetLibMaterial(Value:Pointer);
  procedure ClearLibReferences;procedure NotifyTextureExtras;procedure NotifyTextureMap(Sender:TObject);
  function ReadNode(Node:TDefinitionNode):Boolean;
 end;
 TDefinitionDocument=class(TObject)
 public
  Reserved004:array[0..11]of Byte;
  constructor Create;
  procedure LoadFromFile(const Name:AnsiString);
  function LoadFromStream(Stream:TStream):Boolean;
  function Count:Integer;
  function Item(Index:Integer):TDefinitionNode;
 end;
 TLibraryDefinitionView=class(TLibraryMaterial)
 public procedure SetTexture2Name(const Value:AnsiString);
 end;
 TMaterialLibraryDefinitionView=class(TMaterialLibraryView)
 public
  function FindMaterial(const Name:AnsiString):TLibraryDefinitionView;
  function AddTextureMaterial(const Name,ImageName:AnsiString;Persistent:Boolean):TLibraryDefinitionView;
  procedure LoadDefinitions(const FileName:AnsiString);
 end;
function FindEnum(const Names:array of AnsiString;const Value:AnsiString;Default:Integer):Integer;
function TryFindEnum(const Names:array of AnsiString;Value:TDefinitionNode;var Index:Integer):Boolean;
procedure ReadFace(Face:TMaterialFace;Node:TDefinitionNode);
procedure ReadShaderTextures(Shaders:TShaderTexturesView;Node:TDefinitionNode);
procedure SetCoordinate(Coordinate:Pointer;const Value:TVector);
procedure SetCoordinateComponent(Coordinate:Pointer;Index:Integer;const Value:Single);
var BlendNames:array[0..5]of AnsiString;
 CullNames:array[0..2]of AnsiString;
 OptionNames:array[0..1]of AnsiString;
type
 TTextureLibraryItemView=class(TPersistent)
 public
  Reserved004:array[0..11]of Byte;TextureIndex:Integer;
  Reserved014:array[0..19]of Byte;Tag:Integer;
  procedure SetLibName(const Value:AnsiString);
  procedure ReadNode(Node:TDefinitionNode);
 end;
 TTexturePacketDefinitionView=class(TTexturePacketView)
 public
  LibTextureName:AnsiString;
  procedure ReadNode(Node:TDefinitionNode);
 end;
procedure ReadTexture(Texture:TMaterialTexture;Node:TDefinitionNode);
implementation
function TDefinitionNode.ReadParamFloat(var Value:Single;const Name:AnsiString):Boolean;begin raise Exception.Create('Native float parameter reader');end;
function TDefinitionNode.ReadParamBoolean(var Value:Boolean;const Name:AnsiString):Boolean;begin raise Exception.Create('Native boolean parameter reader');end;
function TDefinitionNode.VectorOrDefault(const Name:AnsiString;const Default:TVector;Count:Integer):TVector;begin raise Exception.Create('Retained native vector result reader');end;
function TDefinitionDocument.LoadFromStream(Stream:TStream):Boolean;begin raise Exception.Create('Retained native stream document parser');end;
procedure TSurfaceDefinitionView.SetBlendingMode(const Value:Byte);begin raise Exception.Create('Retained native blending mode setter');end;
procedure TSurfaceDefinitionView.SetFaceCulling(const Value:Byte);begin raise Exception.Create('Retained native face culling setter');end;
function TSurfaceDefinitionView.GetTexture:TMaterialTexture;begin raise Exception.Create('Retained native texture getter');end;
function TDefinitionNode.ReadBoolean(const Name:AnsiString;Default:Boolean):Boolean;begin raise Exception.Create('Retained native Boolean reader');end;
function TDefinitionNode.ReadFloat(const Name:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained native float reader');end;
procedure TDefinitionNode.ReadSet(const Name:AnsiString;const Names:array of AnsiString;var Value;Size:Integer);begin raise Exception.Create('Retained native set reader');end;
procedure TDefinitionNode.WriteSet(const Name:AnsiString;const Names:array of AnsiString;const Value;Size:Integer);begin raise Exception.Create('Retained native set writer');end;
procedure TDefinitionNode.WriteBoolean(const Name:AnsiString;Value:Boolean);begin raise Exception.Create('Retained native Boolean writer');end;
procedure TDefinitionNode.WriteFloat(const Name:AnsiString;Value:Single);begin raise Exception.Create('Retained native float writer');end;
procedure TDefinitionNode.WriteInteger(const Name:AnsiString;Value:Integer);begin raise Exception.Create('Retained native integer writer');end;
procedure TDefinitionNode.WriteString(const Name,Value:AnsiString);begin raise Exception.Create('Retained native string writer');end;
constructor TDefinitionDocument.Create;begin raise Exception.Create('Retained native document factory');end;
procedure TDefinitionDocument.LoadFromFile(const Name:AnsiString);begin raise Exception.Create('Retained native document loader');end;
function TDefinitionDocument.Count:Integer;begin raise Exception.Create('Retained native document count');end;
function TDefinitionDocument.Item(Index:Integer):TDefinitionNode;begin raise Exception.Create('Retained native document item');end;
procedure TLibraryDefinitionView.SetTexture2Name(const Value:AnsiString);begin raise Exception.Create('Retained native second-texture setter');end;
function TMaterialLibraryDefinitionView.FindMaterial(const Name:AnsiString):TLibraryDefinitionView;begin raise Exception.Create('Retained native material lookup');end;
function TMaterialLibraryDefinitionView.AddTextureMaterial(const Name,ImageName:AnsiString;Persistent:Boolean):TLibraryDefinitionView;begin raise Exception.Create('Retained native material factory');end;
procedure ReadShaderTextures(Shaders:TShaderTexturesView;Node:TDefinitionNode);begin raise Exception.Create('Retained native shader texture reader');end;
procedure SetCoordinate(Coordinate:Pointer;const Value:TVector);begin raise Exception.Create('Retained native coordinate setter');end;
procedure SetCoordinateComponent(Coordinate:Pointer;Index:Integer;const Value:Single);begin raise Exception.Create('Retained native coordinate component setter');end;
function TDefinitionNode.ReadParamInteger(var Value:Integer;const Name:AnsiString):Boolean;begin raise Exception.Create('Retained native integer parameter');end;
function TDefinitionNode.ReadVector(var Value:TVector;const Name:AnsiString;Count:Integer):Boolean;begin raise Exception.Create('Retained native vector parameter');end;
function TDefinitionNode.HasChild(const Name:AnsiString):Boolean;begin raise Exception.Create('Retained native child predicate');end;
procedure TMaterialLibraryDefinitionView.LoadDefinitions(const FileName:AnsiString);begin raise Exception.Create('Retained native material library definition loader');end;

function TDefinitionNode.FindChild(const Name:AnsiString):TDefinitionNode;begin raise Exception.Create('Retained native XML child reader');end;
function TDefinitionNode.Count:Integer;begin raise Exception.Create('Retained native XML count');end;
function TDefinitionNode.Item(Index:Integer):TDefinitionNode;begin raise Exception.Create('Retained native XML borrowed item');end;
function TDefinitionNode.ReadParamString(var Value:AnsiString;const Name:AnsiString):Boolean;begin raise Exception.Create('Retained native XML parameter');end;
function FindEnum(const Names:array of AnsiString;const Value:AnsiString;Default:Integer):Integer;begin raise Exception.Create('Retained native enum lookup');end;
function TryFindEnum(const Names:array of AnsiString;Value:TDefinitionNode;var Index:Integer):Boolean;begin raise Exception.Create('Retained native enum lookup');end;
procedure ReadFace(Face:TMaterialFace;Node:TDefinitionNode);begin raise Exception.Create('Retained native face definition reader');end;
procedure TSurfaceDefinitionView.SetOptions(const Value:TMaterialOptions);
begin raise Exception.Create('Retained native material link boundary');end;
procedure TLinkedTexturePacketView.AddRef;begin raise Exception.Create('Native shared texture reference');end;
procedure TLinkedTexturePacketView.Release;begin raise Exception.Create('Native texture reference release');end;
function TLinkedTextureLibraryView.Find(const Name:AnsiString):TTexturePacketView;begin raise Exception.Create('Native texture library lookup');end;
procedure TLinkedMaterialView.RegisterUser(User:TObject);begin raise Exception.Create('Native material user registration');end;
procedure TLinkedMaterialView.UnregisterUser(User:TObject);begin raise Exception.Create('Native material user removal');end;
procedure TTextureExtrasView.Notify;begin raise Exception.Create('Native texture extras notification');end;
procedure ReleaseNativeTexture(var Texture:TMaterialTexture);begin raise Exception.Create('Native texture disposal');end;
procedure TSurfaceDefinitionView.SetMaterialName(const Value:AnsiString);begin raise Exception.Create('Native material-name lookup');end;
procedure TSurfaceDefinitionView.NotifyTextureMap(Sender:TObject);begin raise Exception.Create('Native material observer');end;
function TSurfaceDefinitionView.GetTextureLibrary:Pointer;
begin raise Exception.Create('Retained native material link boundary');end;
procedure TSurfaceDefinitionView.SetTextureLibrary(Value:Pointer);
begin if Value<>TextureLibrary then begin TextureLibrary:=nil;if Value<>GetTextureLibrary then TextureLibrary:=Value;SetTextureName(LibTextureName);end;end;
procedure TSurfaceDefinitionView.SetTextureName(const Value:AnsiString);
var NewTexture:TTexturePacketView;
begin
 if GetTextureLibrary<>nil then NewTexture:=TLinkedTextureLibraryView(GetTextureLibrary).Find(Value)else NewTexture:=nil;
 LibTextureName:=Value;
 if NewTexture<>LibTexture then begin
  if LibTexture<>nil then TLinkedTexturePacketView(LibTexture).Release;
  LibTexture:=NewTexture;
  if LibTexture<>nil then begin TLinkedTexturePacketView(LibTexture).AddRef;ReleaseNativeTexture(FTexture);end;
 end;
end;
procedure TSurfaceDefinitionView.SetLibTexture(Value:TTexturePacketView);
begin if(GetTextureLibrary<>nil)and(Value<>LibTexture)then begin
 if LibTexture<>nil then TLinkedTexturePacketView(LibTexture).Release;
 LibTexture:=Value;
 if LibTexture<>nil then begin TLinkedTexturePacketView(LibTexture).AddRef;ReleaseNativeTexture(FTexture);LibTextureName:=TLinkedTexturePacketView(LibTexture).LibName;end
 else LibTextureName:='';
end;end;
procedure TSurfaceDefinitionView.SetMaterialLibrary(Value:Pointer);
begin if Value<>MaterialLibrary then begin MaterialLibrary:=Value;SetMaterialName(LibMaterialName);end;end;
procedure TSurfaceDefinitionView.SetLibMaterial(Value:Pointer);
begin raise Exception.Create('Retained native material link boundary');end;
procedure TSurfaceDefinitionView.ClearLibReferences;
begin MaterialLibrary:=nil;LibMaterialName:='';LibMaterial:=nil;SetLibTexture(nil);end;
procedure TSurfaceDefinitionView.NotifyTextureExtras;
begin raise Exception.Create('Retained native material link boundary');end;
function TSurfaceDefinitionView.GetBack:TMaterialFace;begin raise Exception.Create('Retained native lazy back face');end;
function TSurfaceDefinitionView.ReadNode(Node:TDefinitionNode):Boolean;
var OptionsNode:TDefinitionNode;I:Integer;Text:AnsiString;OptionIndex:Integer;Options:TMaterialOptions;
begin
 Result:=False;
 if Node<>nil then begin
  Text:='';Node.ReadParamString(Text,'BlendingMode');
  SetBlendingMode(FindEnum(BlendNames,Text,BlendingMode));
  Text:='';Node.ReadParamString(Text,'FaceCulling');
  SetFaceCulling(FindEnum(CullNames,Text,FaceCulling));
  Options:=[];OptionsNode:=Node.FindChild('MaterialOptions');
  if OptionsNode<>nil then for I:=0 to OptionsNode.Count-1 do
   if TryFindEnum(OptionNames,OptionsNode.Item(I),OptionIndex)then
    Options:=Options+[TMaterialOption(OptionIndex)];
  SetOptions(Options);
  SetTextureName(Node.ReadString('LibTextureName',''));
  if Length(LibTextureName)=0 then ReadTexture(Texture,Node.FindChild('Texture'));
  ReadFace(GetBack,Node.FindChild('BackProperties'));
  ReadFace(FrontProperties,Node.FindChild('FrontProperties'));
  Result:=True;
 end;
end;
function TDefinitionNode.ReadString(const Name,Default:AnsiString):AnsiString;
begin raise Exception.Create('Retained native XML string reader');end;
function TDefinitionNode.ReadInteger(const Name:AnsiString;Default:Integer):Integer;
begin raise Exception.Create('Retained native XML integer reader');end;
procedure TTextureLibraryItemView.SetLibName(const Value:AnsiString);
begin raise Exception.Create('Retained native library-name setter');end;
procedure ReadTexture(Texture:TMaterialTexture;Node:TDefinitionNode);
begin raise Exception.Create('Retained native texture definition reader');end;
procedure TTextureLibraryItemView.ReadNode(Node:TDefinitionNode);
begin
 if Node<>nil then begin
  SetLibName(Node.ReadString('LibName',''));
  TextureIndex:=Node.ReadInteger('TexIndex',0);
  Tag:=Node.ReadInteger('Tag',0);
 end;
end;
procedure TTexturePacketDefinitionView.ReadNode(Node:TDefinitionNode);
begin
 LibTextureName:=Node.ReadString('LibTextureName','');
 ReadTexture(Texture,Node);
end;
end.
