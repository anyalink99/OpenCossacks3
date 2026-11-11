unit ShaderTextureBindings88;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses Classes,SysUtils,C3MaterialNative,MaterialDefinitions88,ScriptResourceNames88;
type
 TBindingRenderContext=record Reserved:array[0..103]of Byte;end;
 TShaderBindingCollectionView=class;
 TLibraryMaterialBindingView=class;
 TTextureBindingView=class(TObject)
  Reserved004:array[0..30]of Byte;Disabled:Boolean;
  Reserved024:array[0..15]of Byte;MappingMode:Byte;Reserved035:array[0..170]of Byte;
  function MultiTextureEnabled:Boolean;
  procedure ApplyAsTexture2(TextureIndex:Integer;var Context:TBindingRenderContext;Material:Pointer);
  procedure UnapplyAsTexture2(TextureIndex:Integer;var Context:TBindingRenderContext;Material:Pointer);
  procedure NotifyMappingChange;
 end;
 TMaterialBindingView=class(TObject)
  Reserved004:array[0..71]of Byte;
  function GetTexture:TTextureBindingView;
 end;
 TLibraryMaterialBindingView=class(TObject)
  Reserved004:array[0..11]of Byte;Name:AnsiString;Hash:Integer;Material:TMaterialBindingView;
  Reserved01C:array[0..103]of Byte;
  procedure SetHandleRequested(Value:Boolean);
  procedure PrepareBuildList;
 end;
 TShaderApplyEvent=procedure(Sender:TObject;var Context:TBindingRenderContext)of object;
 TShaderBindingItemView=class(TObject)
  Owner:TShaderBindingCollectionView;LibMaterialName:AnsiString;LibMaterial:TLibraryMaterialBindingView;
  TextureIndex:Integer;Reserved014:Integer;OnApply,OnUnapply:TShaderApplyEvent;
  Tag:Integer;Applied:Boolean;Reserved02D:array[0..2]of Byte;
  procedure SetLibName(const Value:AnsiString);
  function ResolveMaterial:TLibraryMaterialBindingView;
  procedure SetHandleRequested(Value:Boolean);
  procedure Assign(Source:TShaderBindingItemView);
  procedure Apply(var Context:TBindingRenderContext);
  procedure Unapply(var Context:TBindingRenderContext);
  procedure PrepareBuildList;
  procedure ReadNode(Node:TDefinitionNode);
 end;
 TBindingListView=class(TObject)
  Reserved004:Integer;Items:PPointerList;Count:Integer;
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;
  procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;
  procedure V38;virtual;abstract;
  procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;
  procedure V44;virtual;abstract;
  procedure V48;virtual;abstract;
  procedure Clear;virtual;abstract;
 end;
 TShaderBindingCollectionView=class(TObject)
  Items:TBindingListView;Owner:Pointer;
  procedure Clear;
  function Item(Index:Integer):TShaderBindingItemView;
  function Count:Integer;
  function Add:TShaderBindingItemView;
  procedure Assign(Source:TShaderBindingCollectionView);
  procedure Unapply(var Context:TBindingRenderContext);
  procedure ReadNode(Node:TDefinitionNode);
  procedure PrepareBuildList;
 end;
implementation
procedure TTextureBindingView.NotifyMappingChange;begin raise Exception.Create('Native texture invalidation');end;
function TTextureBindingView.MultiTextureEnabled:Boolean;begin raise Exception.Create('Native texture multitexture test');end;
procedure TTextureBindingView.ApplyAsTexture2(TextureIndex:Integer;var Context:TBindingRenderContext;Material:Pointer);begin raise Exception.Create('Native texture unit application');end;
procedure TTextureBindingView.UnapplyAsTexture2(TextureIndex:Integer;var Context:TBindingRenderContext;Material:Pointer);begin raise Exception.Create('Native texture unit release');end;
function TMaterialBindingView.GetTexture:TTextureBindingView;begin raise Exception.Create('Native material texture');end;
procedure TLibraryMaterialBindingView.SetHandleRequested(Value:Boolean);begin raise Exception.Create('Native material request');end;
procedure TLibraryMaterialBindingView.PrepareBuildList;begin raise Exception.Create('Native material display list preparation');end;
function TShaderBindingItemView.ResolveMaterial:TLibraryMaterialBindingView;begin raise Exception.Create('Native material resolution');end;
function TShaderBindingCollectionView.Add:TShaderBindingItemView;begin raise Exception.Create('Native shader binding allocation');end;
function TShaderBindingCollectionView.Count:Integer;begin raise Exception.Create('Native binding count');end;
procedure TShaderBindingItemView.ReadNode(Node:TDefinitionNode);begin raise Exception.Create('Native shader binding definition');end;
procedure TShaderBindingItemView.SetLibName(const Value:AnsiString);
begin if Value<>LibMaterialName then begin LibMaterial:=nil;LibMaterialName:=Value;end;end;
procedure TShaderBindingItemView.SetHandleRequested(Value:Boolean);
begin if ResolveMaterial<>nil then ResolveMaterial.SetHandleRequested(Value);end;
procedure TShaderBindingItemView.Assign(Source:TShaderBindingItemView);
begin
 LibMaterialName:=Source.LibMaterialName;LibMaterial:=Source.LibMaterial;TextureIndex:=Source.TextureIndex;
 OnApply:=Source.OnApply;OnUnapply:=Source.OnUnapply;Tag:=Source.Tag;Applied:=Source.Applied;
end;
procedure TShaderBindingItemView.Apply(var Context:TBindingRenderContext);
begin
 Applied:=False;
 if Assigned(OnApply)then OnApply(Self,Context)
 else if ResolveMaterial<>nil then
  if ResolveMaterial.Material.GetTexture.MultiTextureEnabled then begin
   ResolveMaterial.Material.GetTexture.ApplyAsTexture2(TextureIndex+1,Context,ResolveMaterial);Applied:=True;
  end;
end;
procedure TShaderBindingItemView.Unapply(var Context:TBindingRenderContext);
begin if Applied then begin ResolveMaterial.Material.GetTexture.UnapplyAsTexture2(TextureIndex+1,Context,ResolveMaterial);Applied:=False;end;end;
procedure TShaderBindingItemView.PrepareBuildList;
begin if ResolveMaterial<>nil then ResolveMaterial.PrepareBuildList;end;
procedure TShaderBindingCollectionView.Clear;begin Items.Clear;end;
function TShaderBindingCollectionView.Item(Index:Integer):TShaderBindingItemView;
begin Result:=TShaderBindingItemView(Items.Items^[Index]);end;
procedure TShaderBindingCollectionView.Assign(Source:TShaderBindingCollectionView);
var I:Integer;
begin Clear;for I:=0 to Source.Count-1 do Add.Assign(Source.Item(I));end;
procedure TShaderBindingCollectionView.Unapply(var Context:TBindingRenderContext);
var I:Integer;
begin if MultitextureSupport then for I:=0 to Count-1 do Item(I).Unapply(Context);end;
procedure TShaderBindingCollectionView.ReadNode(Node:TDefinitionNode);
var List:TDefinitionNode;I:Integer;
begin
 Clear;if Node<>nil then begin List:=Node.FindChild('List');if List<>nil then for I:=0 to List.Count-1 do Add.ReadNode(List.Item(I));end;
end;
procedure TShaderBindingCollectionView.PrepareBuildList;
var I:Integer;
begin for I:=0 to Count-1 do Item(I).PrepareBuildList;end;
end.
