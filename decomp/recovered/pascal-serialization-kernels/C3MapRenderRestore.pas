unit C3MapRenderRestore;
interface
uses SysUtils;
type
 TTexture=class
 Gap004:array[0..30]of Byte;Ready:Boolean;Handle:Pointer;
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;procedure V10;virtual;abstract;procedure Prepare;virtual;abstract;
 end;
 TTextures=class Gap004:array[0..187]of Byte;
 Texture0:TTexture;
 Texture1:TTexture;
 Texture2:TTexture;
 Texture3:TTexture;
 Texture4:TTexture;
 Texture5:TTexture;
 Texture6:TTexture;
 Texture7:TTexture;
 Texture8:TTexture;
 Texture9:TTexture;
 Texture10:TTexture;
 procedure Prepare;
 end;
 TDrawSource=class
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
 procedure Draw(const Context;A,B:Pointer;Item:TObject);virtual;abstract;
 end;
 TDrawItem=class Gap004:Integer;Source:TDrawSource;Gap00C:Integer;A,B:Pointer;function Visible(Context:Pointer;NearPlane,FarPlane:Single):Boolean;function Prepared:Boolean;end;
 TItems=class Gap004:Integer;Data:Pointer;Count:Integer;function Get(Index:Integer):TObject;end;
 TContainer=class Gap004:array[0..51]of Byte;Items:TItems;end;
 TRenderLayer=class Gap004:array[0..23]of Byte;Container:TContainer;Enabled:Boolean;end;
 TRenderer=class Gap004:array[0..343]of Byte;Current:Integer;
 function Count:Integer;procedure Select(Index:Integer);procedure PrepareLayer(Context:Pointer);function Layer(Index:Integer):TRenderLayer;
 procedure Prepare(Context:Pointer);
 end;
implementation
procedure Boundary;begin raise Exception.Create('Retained native map render service');end;
function TDrawItem.Visible(Context:Pointer;NearPlane,FarPlane:Single):Boolean;begin Boundary;Result:=False;end;
function TDrawItem.Prepared:Boolean;begin Boundary;Result:=False;end;
function TItems.Get(Index:Integer):TObject;begin Boundary;Result:=nil;end;
function TRenderer.Count:Integer;begin Boundary;Result:=0;end;
procedure TRenderer.Select(Index:Integer);begin Boundary;end;
procedure TRenderer.PrepareLayer(Context:Pointer);begin Boundary;end;
function TRenderer.Layer(Index:Integer):TRenderLayer;begin Boundary;Result:=nil;end;
procedure TTextures.Prepare;
begin
 if not Texture0.Ready and(Texture0.Handle<>nil)then Texture0.Prepare;
 if not Texture1.Ready and(Texture1.Handle<>nil)then Texture1.Prepare;
 if not Texture2.Ready and(Texture2.Handle<>nil)then Texture2.Prepare;
 if not Texture3.Ready and(Texture3.Handle<>nil)then Texture3.Prepare;
 if not Texture4.Ready and(Texture4.Handle<>nil)then Texture4.Prepare;
 if not Texture5.Ready and(Texture5.Handle<>nil)then Texture5.Prepare;
 if not Texture6.Ready and(Texture6.Handle<>nil)then Texture6.Prepare;
 if not Texture7.Ready and(Texture7.Handle<>nil)then Texture7.Prepare;
 if not Texture8.Ready and(Texture8.Handle<>nil)then Texture8.Prepare;
 if not Texture9.Ready and(Texture9.Handle<>nil)then Texture9.Prepare;
 if not Texture10.Ready and(Texture10.Handle<>nil)then Texture10.Prepare;
end;
procedure TRenderer.Prepare(Context:Pointer);
var I,J,Saved:Integer;L:TRenderLayer;Item:TDrawItem;
begin Saved:=Current;for I:=Count-1 downto 0 do begin Select(I);PrepareLayer(Context);L:=Layer(I);if L.Enabled and(L.Container<>nil)then for J:=L.Container.Items.Count-1 downto 0 do begin Item:=TDrawItem(L.Container.Items.Get(J));if not Item.Visible(Context,0.2,4000)or not Item.Prepared then Item.Source.Draw(PByte(Context)^,Item.A,Item.B,Item);end;end;Select(Saved);end;
end.
