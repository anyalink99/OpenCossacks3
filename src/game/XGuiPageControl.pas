unit XGuiPageControl;

interface

uses Classes, OSWGui, OSWScene, OSWState, OSWTexture, XButton;

type
  TXGuiPageControl = class;

  TXGuiPageControlItem = class(TXButton) // @size $2A8
  public
    constructor Create(AOwner: TComponent); override; // @addr $5F6C54 @slot $2C
    destructor Destroy; override; // @addr $5F6C8C
    procedure Assign(Source: TPersistent); override; // @addr $5F6CB4 @slot $08
    procedure SetEnable(Value: Boolean); override; // @addr $5F6D24 @slot $170
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5F6D60 @slot $98
    function ChildHAlign(Alignment: TOSWHAlign; Scroll: Boolean): Integer; override; // @addr $5F6CDC @slot $DC
    function ChildVAlign(Alignment: TOSWVAlign; Scroll: Boolean): Integer; override; // @addr $5F6D00 @slot $E0
    function GetGUIPageControl: TXGuiPageControl; // @addr $5F6D94
  end;

  TXGuiPageControl = class(TOSWImageGuiControl) // @size $278
  public
    FActivePageName: AnsiString; // @offset $268
    FOnChange: TNotifyEvent; // @offset $270
    procedure RemovePage(const Name: AnsiString); // @addr $5F6AB0
    procedure SetActivePageName(const Name: AnsiString); // @addr $5F6B10
    function GetActivePage: TXGuiPageControlItem; // @addr $5F6AE4
    constructor Create(AOwner: TComponent); override; // @addr $5F69C0 @slot $2C
    destructor Destroy; override; // @addr $5F6A00
    function AddPage(const Name: AnsiString): TXGuiPageControlItem; // @addr $5F6A30
    procedure SetActivePage(Page: TXGuiPageControlItem); // @addr $5F6AF0
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); override; // @addr $5F6B98 @slot $168
    function GetPageByName(const Name: AnsiString): TXGuiPageControlItem; // @addr $5F6BF0
    procedure DoSelfInternalRender(var RCI: TRenderContextInfo); override; // @addr $5F6DB8 @slot $B8
    procedure DoOnSelectPage(Sender: TObject); // @addr $5F6DBC
  end;

implementation

uses SysUtils;

{ @routine $5F69C0 TXGuiPageControl_Create }
constructor TXGuiPageControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FActivePageName := '';
end;
{ @end $5F69C0 }

{ @routine $5F6A00 TXGuiPageControl_Destroy }
destructor TXGuiPageControl.Destroy;
begin
  FActivePageName := '';
  inherited Destroy;
end;
{ @end $5F6A00 }

{ @routine $5F6A30 TXGuiPageControl_AddPage }
function TXGuiPageControl.AddPage(const Name: AnsiString): TXGuiPageControlItem;
begin
  Result := GetPageByName(Name);
  if Result = nil then
  begin
    Result := TXGuiPageControlItem(AddNewChild(TXGuiPageControlItem));
    Result.FName := Name;
    Result.SetMaterialLibrary(GetMaterialLibrary);
    Result.FOnClick := DoOnSelectPage;
    Result.SetEnable(True);
    if (FActivePageName = '') and (Name <> '') then
      SetActivePageName(Name);
  end;
end;
{ @end $5F6A30 }

{ @routine $5F6AB0 TXGuiPageControl_RemovePage }
procedure TXGuiPageControl.RemovePage(const Name: AnsiString);
var
  Page: TXGuiPageControlItem;
begin
  Page := GetPageByName(Name);
  Page.Free;
  if SameText(Name, FActivePageName) then
    FActivePageName := '';
end;
{ @end $5F6AB0 }

{ @routine $5F6AE4 TXGuiPageControl_GetActivePage }
function TXGuiPageControl.GetActivePage: TXGuiPageControlItem;
begin
  Result := GetPageByName(FActivePageName);
end;
{ @end $5F6AE4 }

{ @routine $5F6AF0 TXGuiPageControl_SetActivePage }
procedure TXGuiPageControl.SetActivePage(Page: TXGuiPageControlItem);
begin
  if Page = nil then
    SetActivePageName('')
  else if Self = Page.FParent then
    SetActivePageName(Page.FName);
end;
{ @end $5F6AF0 }

{ @routine $5F6B10 TXGuiPageControl_SetActivePageName }
procedure TXGuiPageControl.SetActivePageName(const Name: AnsiString);
var
  Page: TXGuiPageControlItem;
begin
  if not SameText(Name, FActivePageName) then
  begin
    Page := GetPageByName(FActivePageName);
    if Assigned(Page) then
      Page.SetEnable(True);
    FActivePageName := Name;
    Page := GetPageByName(FActivePageName);
    if Assigned(Page) then
    begin
      Page.BringToFront;
      Page.SetEnable(False);
    end;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;
{ @end $5F6B10 }

{ @routine $5F6B98 TXGuiPageControl_SetMaterialLibrary }
procedure TXGuiPageControl.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  Index: Integer;
begin
  inherited SetMaterialLibrary(Value);
  for Index := 0 to GetCount - 1 do
    if Get(Index) is TXGuiPageControlItem then
      TXGuiPageControlItem(Get(Index)).SetMaterialLibrary(Value);
end;
{ @end $5F6B98 }

{ @routine $5F6BF0 TXGuiPageControl_GetPageByName }
function TXGuiPageControl.GetPageByName(const Name: AnsiString): TXGuiPageControlItem;
var
  Index: Integer;
begin
  for Index := 0 to GetCount - 1 do
    if (Get(Index) is TXGuiPageControlItem) and
      SameText(TXGuiPageControlItem(Get(Index)).FName, Name) then
    begin
      Result := TXGuiPageControlItem(Get(Index));
      Exit;
    end;
  Result := nil;
end;
{ @end $5F6BF0 }

{ @routine $5F6C54 TXGuiPageControlItem_Create }
constructor TXGuiPageControlItem.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;
{ @end $5F6C54 }

{ @routine $5F6C8C TXGuiPageControlItem_Destroy }
destructor TXGuiPageControlItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $5F6C8C }

{ @routine $5F6CB4 TXGuiPageControlItem_Assign }
procedure TXGuiPageControlItem.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  SetEnable(GetGUIPageControl.GetActivePage <> Self);
end;
{ @end $5F6CB4 }

{ @routine $5F6CDC TXGuiPageControlItem_ChildHAlign }
function TXGuiPageControlItem.ChildHAlign(Alignment: TOSWHAlign; Scroll: Boolean): Integer;
begin
  Result := GetGUIPageControl.ChildHAlign(Alignment, Scroll);
end;
{ @end $5F6CDC }

{ @routine $5F6D00 TXGuiPageControlItem_ChildVAlign }
function TXGuiPageControlItem.ChildVAlign(Alignment: TOSWVAlign; Scroll: Boolean): Integer;
begin
  Result := GetGUIPageControl.ChildVAlign(Alignment, Scroll);
end;
{ @end $5F6D00 }

{ @routine $5F6D24 TXGuiPageControlItem_SetEnable }
procedure TXGuiPageControlItem.SetEnable(Value: Boolean);
var
  Index: Integer;
begin
  inherited SetEnable(Value);
  for Index := 0 to GetCount - 1 do
    Get(Index).SetVisible(not FEnabled);
end;
{ @end $5F6D24 }

{ @routine $5F6D60 TXGuiPageControlItem_DoRender }
procedure TXGuiPageControlItem.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  inherited DoRender(RCI, True, SameText(FName, GetGUIPageControl.FActivePageName));
end;
{ @end $5F6D60 }

{ @routine $5F6D94 TXGuiPageControlItem_GetGUIPageControl }
function TXGuiPageControlItem.GetGUIPageControl: TXGuiPageControl;
begin
  if FParent is TXGuiPageControl then
    Result := TXGuiPageControl(FParent)
  else
    Result := nil;
end;
{ @end $5F6D94 }

{ @routine $5F6DB8 TXGuiPageControl_DoSelfInternalRender }
procedure TXGuiPageControl.DoSelfInternalRender(var RCI: TRenderContextInfo);
begin
end;
{ @end $5F6DB8 }

{ @routine $5F6DBC TXGuiPageControl_DoOnSelectPage }
procedure TXGuiPageControl.DoOnSelectPage(Sender: TObject);
begin
  if Sender is TXGuiPageControlItem then
    SetActivePage(TXGuiPageControlItem(Sender));
end;
{ @end $5F6DBC }

// @unit-initialization $5F6E10
// @unit-finalization $5F6DE0
initialization
  RegisterGuiClass(TXGuiPageControl);
end.
