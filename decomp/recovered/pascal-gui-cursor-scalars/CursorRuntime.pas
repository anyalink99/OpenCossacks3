unit CursorRuntime;
interface
uses Classes;
type
 { Borrowed prefixes only: no Create/NewInstance, managed copying or Free. }
 TCursorResourceView=class
 private Pad004:array[0..$13]of Byte;
 public Material:Pointer;                          { +$18 }
 end;
 TCursorItemView=class(TCollectionItem)
 public CursorID:Integer;Name:AnsiString;           { +$0C,+$10 }
 private Pad014:array[0..7]of Byte;
 public Resource:TCursorResourceView;Width,Height:Integer; { +$1C,+$20,+$24 }
 end;
 TCursorCatalogView=class(TCollection)
 public FileName:AnsiString;UseIcons:Boolean;       { +$18,+$1C }
  function CursorAt(Index:Integer):TCursorItemView;
  function FindByID(ID:Integer):TCursorItemView;
 end;
 TCursorHostView=class
  procedure SetIconNative(Index:SmallInt);
 end;
 TCursorRuntimeView=class
 private Pad004:array[0..$5F]of Byte;
 public Visible:Boolean;                          { +$64 }
 private Pad065:array[0..$122]of Byte;
 public CursorIndex:Integer;Host:TCursorHostView;Enabled:Boolean;
 private Pad191:array[0..2]of Byte;
 public Catalog:TCursorCatalogView;                { +$194 }
  procedure V00;virtual;procedure V04;virtual;procedure V08;virtual;procedure V0C;virtual;
  procedure V10;virtual;procedure V14;virtual;procedure V18;virtual;procedure V1C;virtual;
  procedure V20;virtual;procedure V24;virtual;procedure V28;virtual;procedure V2C;virtual;
  procedure V30;virtual;procedure V34;virtual;
  procedure SetVisibleNative(Value:Boolean);virtual;
  procedure SetMaterialNative(Value:Pointer);
  procedure SetWidthNative(Value:Single);
  procedure SetHeightNative(Value:Single);
  procedure AttachCatalog(Value:TCursorCatalogView);
  procedure AttachHost(Value:TCursorHostView);
  procedure Refresh;
 end;
{$IFDEF CURSOR_RUNTIME_FIXTURE}
var Events:AnsiString;LastIcon:SmallInt;LastMaterial:Pointer;
 LastWidth,LastHeight:Single;BoundarySelf:Pointer;
{$ENDIF}
implementation
function TCursorCatalogView.CursorAt(Index:Integer):TCursorItemView;
begin Result:=TCursorItemView(inherited GetItem(Index));end;
function TCursorCatalogView.FindByID(ID:Integer):TCursorItemView;
var I:Integer;
begin
 Result:=nil;
 for I:=0 to Count-1 do if ID=CursorAt(I).CursorID then begin Result:=CursorAt(I);Exit;end;
end;
procedure TCursorRuntimeView.AttachCatalog(Value:TCursorCatalogView);
begin Catalog:=Value;Refresh;end;
procedure TCursorRuntimeView.AttachHost(Value:TCursorHostView);
begin Host:=Value;Refresh;end;
procedure TCursorRuntimeView.Refresh;
var Item:TCursorItemView;
begin
 if(Host<>nil)and(Catalog<>nil)then begin
  if Catalog.UseIcons then begin
   if Enabled then Host.SetIconNative(SmallInt(CursorIndex))else Host.SetIconNative(-1);
   SetVisibleNative(False);
  end else begin
   Host.SetIconNative(-1);
   if Enabled then begin
    Item:=Catalog.FindByID(CursorIndex);
    SetVisibleNative(Item<>nil);
    if Visible and(Item.Resource<>nil)then begin
     SetMaterialNative(Item.Resource.Material);
     SetWidthNative(Item.Width);SetHeightNative(Item.Height);
    end else SetMaterialNative(nil);
   end else SetVisibleNative(False);
  end;
 end;
end;
{ Uninstalled compiler anchors for existing native services and VMT slots. }
procedure TCursorHostView.SetIconNative(Index:SmallInt);
begin {$IFDEF CURSOR_RUNTIME_FIXTURE}Events:=Events+'I';LastIcon:=Index;BoundarySelf:=Self;{$ENDIF}end;
procedure TCursorRuntimeView.SetMaterialNative(Value:Pointer);
begin {$IFDEF CURSOR_RUNTIME_FIXTURE}Events:=Events+'M';LastMaterial:=Value;{$ENDIF}end;
procedure TCursorRuntimeView.SetWidthNative(Value:Single);
begin {$IFDEF CURSOR_RUNTIME_FIXTURE}Events:=Events+'W';LastWidth:=Value;{$ENDIF}end;
procedure TCursorRuntimeView.SetHeightNative(Value:Single);
begin {$IFDEF CURSOR_RUNTIME_FIXTURE}Events:=Events+'H';LastHeight:=Value;{$ENDIF}end;
procedure TCursorRuntimeView.SetVisibleNative(Value:Boolean);
begin {$IFDEF CURSOR_RUNTIME_FIXTURE}Events:=Events+'V';Visible:=Value;{$ENDIF}end;
procedure TCursorRuntimeView.V00;begin end;procedure TCursorRuntimeView.V04;begin end;
procedure TCursorRuntimeView.V08;begin end;procedure TCursorRuntimeView.V0C;begin end;
procedure TCursorRuntimeView.V10;begin end;procedure TCursorRuntimeView.V14;begin end;
procedure TCursorRuntimeView.V18;begin end;procedure TCursorRuntimeView.V1C;begin end;
procedure TCursorRuntimeView.V20;begin end;procedure TCursorRuntimeView.V24;begin end;
procedure TCursorRuntimeView.V28;begin end;procedure TCursorRuntimeView.V2C;begin end;
procedure TCursorRuntimeView.V30;begin end;procedure TCursorRuntimeView.V34;begin end;
end.
