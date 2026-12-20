unit XGuiPageControl;

{$I oc3.inc}

{ The GUI page control of the native unit XGuiPageControl (RTTI unit name), ported from the recovered routines.
  TXGuiPageControl (InstanceSize $278) keeps the name of its active page (+$268) and a change event (+$270): both
  are descriptive names, the class publishes no own property. Pages are TXGuiPageControlItem children identified
  by their GUI name. Virtual overrides are named after the method of the class that introduced the slot. }

interface

uses Classes, SysUtils, OSWScene, OSWGui, OSWTexture, XButton;

type
  TXGuiPageControl = class;

  TXGuiPageControlItem = class(TXButton)
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    { slot $98 (TOSWBaseSceneObject 0x4CBF58, the render method): children are rendered only for the active page }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); override;
    { slot $DC (TOSWBaseGui 0x868580): answered by the page control }
    function Sub_00868580(A: TOSWHAlign; B: Boolean): Integer; override;
    { slot $E0 (TOSWBaseGui 0x868674): answered by the page control }
    function Sub_00868674(A: TOSWVAlign; B: Boolean): Integer; override;
    { slot $170 (TXButton 0x57E218, enable): page children are visible while the page button is disabled }
    procedure Sub_0057E218(Value: Boolean); override;
    { the page control that owns this page, or nil (0x5F6D94) }
    function Sub_005F6D94: TXGuiPageControl;
  end;

  TXGuiPageControl = class(TOSWImageGuiControl)
  private
    FField264: Integer;                          { 264, not referenced by this unit }
    FActivePage: AnsiString;                     { 268 }
    FOnChangePage: TNotifyEvent;                 { 270 }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    { slot $B8 (TOSWBaseGui 0x8691C0): nothing to do for the page control (0x5F6DB8) }
    procedure Sub_008691C0(var rci: TRenderContextInfo); override;
    { slot $168 (TOSWImageGuiControl 0x86C830, material library): passed on to the pages (0x5F6B98) }
    procedure Sub_0086C830(Value: TOSWMaterialLibrary); override;
    { adds a page named S, or returns the existing one (0x5F6A30) }
    function Sub_005F6A30(const S: AnsiString): TXGuiPageControlItem;
    { deletes the page named S (0x5F6AB0) }
    procedure Sub_005F6AB0(const S: AnsiString);
    { the active page (0x5F6AE4) }
    function Sub_005F6AE4: TXGuiPageControlItem;
    { activates Item when it is a page of this control; nil deactivates (0x5F6AF0) }
    procedure Sub_005F6AF0(Item: TXGuiPageControlItem);
    { activates the page named S (0x5F6B10) }
    procedure Sub_005F6B10(const S: AnsiString);
    { the page named S, or nil (0x5F6BF0) }
    function Sub_005F6BF0(const S: AnsiString): TXGuiPageControlItem;
    { click handler of the page buttons (0x5F6DBC) }
    procedure Sub_005F6DBC(Sender: TObject);
    property OnChangePage: TNotifyEvent read FOnChangePage write FOnChangePage;
  end;

implementation

{ TXGuiPageControl }

constructor TXGuiPageControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FActivePage := '';
end;

destructor TXGuiPageControl.Destroy;
begin
  FActivePage := '';
  inherited Destroy;
end;

function TXGuiPageControl.Sub_005F6A30(const S: AnsiString): TXGuiPageControlItem;
begin
  Result := Sub_005F6BF0(S);
  if Result = nil then
  begin
    Result := TXGuiPageControlItem(Sub_004C9EE4(TXGuiPageControlItem));
    Result.FGuiName := S;
    Result.Sub_0086C830(Sub_0086C8C4);
    Result.FOnButtonClick := Sub_005F6DBC;
    Result.Sub_0057E218(True);
    if (FActivePage = '') and (S <> '') then
      Sub_005F6B10(S);
  end;
end;

procedure TXGuiPageControl.Sub_005F6AB0(const S: AnsiString);
begin
  Sub_005F6BF0(S).Free;
  if SameText(S, FActivePage) then
    FActivePage := '';
end;

function TXGuiPageControl.Sub_005F6AE4: TXGuiPageControlItem;
begin
  Result := Sub_005F6BF0(FActivePage);
end;

procedure TXGuiPageControl.Sub_005F6AF0(Item: TXGuiPageControlItem);
begin
  if Item = nil then
    Sub_005F6B10('')
  else if Item.FParent = Self then
    Sub_005F6B10(Item.FGuiName);
end;

procedure TXGuiPageControl.Sub_005F6B10(const S: AnsiString);
var
  P: TXGuiPageControlItem;
begin
  if SameText(S, FActivePage) then Exit;
  P := Sub_005F6BF0(FActivePage);
  if P <> nil then
    P.Sub_0057E218(True);
  FActivePage := S;
  P := Sub_005F6BF0(FActivePage);
  if P <> nil then
  begin
    P.Sub_00869CD4;
    P.Sub_0057E218(False);
  end;
  if Assigned(FOnChangePage) then
    FOnChangePage(Self);
end;

procedure TXGuiPageControl.Sub_0086C830(Value: TOSWMaterialLibrary);
var
  Count, I: Integer;
begin
  inherited Sub_0086C830(Value);
  Count := Sub_004C9D90;
  for I := 0 to Count - 1 do
    if Sub_004C9D70(I) is TXGuiPageControlItem then
      TXGuiPageControlItem(Sub_004C9D70(I)).Sub_0086C830(Value);
end;

function TXGuiPageControl.Sub_005F6BF0(const S: AnsiString): TXGuiPageControlItem;
var
  Count, I: Integer;
begin
  Count := Sub_004C9D90;
  for I := 0 to Count - 1 do
    if (Sub_004C9D70(I) is TXGuiPageControlItem) and
      SameText(TXGuiPageControlItem(Sub_004C9D70(I)).FGuiName, S) then
    begin
      Result := TXGuiPageControlItem(Sub_004C9D70(I));
      Exit;
    end;
  Result := nil;
end;

procedure TXGuiPageControl.Sub_008691C0(var rci: TRenderContextInfo);
begin
  { 0x5F6DB8: empty override }
end;

procedure TXGuiPageControl.Sub_005F6DBC(Sender: TObject);
begin
  if not (Sender is TXGuiPageControlItem) then Exit;
  Sub_005F6AF0(TXGuiPageControlItem(Sender));
end;

{ TXGuiPageControlItem }

constructor TXGuiPageControlItem.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TXGuiPageControlItem.Destroy;
begin
  inherited Destroy;
end;

procedure TXGuiPageControlItem.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  { as in the game: the owner page control is not checked for nil here }
  Sub_0057E218(Self <> Sub_005F6D94.Sub_005F6AE4);
end;

function TXGuiPageControlItem.Sub_00868580(A: TOSWHAlign; B: Boolean): Integer;
begin
  Result := Sub_005F6D94.Sub_00868580(A, B);
end;

function TXGuiPageControlItem.Sub_00868674(A: TOSWVAlign; B: Boolean): Integer;
begin
  Result := Sub_005F6D94.Sub_00868674(A, B);
end;

procedure TXGuiPageControlItem.Sub_0057E218(Value: Boolean);
var
  Count, I: Integer;
begin
  inherited Sub_0057E218(Value);
  Count := Sub_004C9D90;
  for I := 0 to Count - 1 do
    Sub_004C9D70(I).Visible := not FEnable;
end;

procedure TXGuiPageControlItem.Sub_004CBF58(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean);
var
  Active: Boolean;
begin
  Active := SameText(FGuiName, Sub_005F6D94.FActivePage);
  inherited Sub_004CBF58(rci, True, Active);
end;

function TXGuiPageControlItem.Sub_005F6D94: TXGuiPageControl;
begin
  if FParent is TXGuiPageControl then
    Result := TXGuiPageControl(FParent)
  else
    Result := nil;
end;

initialization
  { 0x5F6E10: register the class with the GUI class registry of OSWGui }
  Sub_00867F3C(TXGuiPageControl);

end.
