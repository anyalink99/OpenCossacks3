unit GB00484A18_V2;
interface
uses Windows, Messages, Classes, Graphics, Contnrs, GC00484A18_V2;
type
  TMenuItem = class;
  TMenu = class;
  TMenuBreak = (mbNone, mbBreak, mbBarBreak);
  TMenuChangeEvent = procedure (Sender: TObject; Source: TMenuItem; Rebuild: Boolean) of object;
  TMenuDrawItemEvent = procedure (Sender: TObject; ACanvas: TCanvas;
    ARect: TRect; Selected: Boolean) of object;
  TAdvancedMenuDrawItemEvent = procedure (Sender: TObject; ACanvas: TCanvas;
    ARect: TRect; State: TOwnerDrawState) of object;
  TMenuMeasureItemEvent = procedure (Sender: TObject; ACanvas: TCanvas;
    var Width, Height: Integer) of object;
  TMenuItemAutoFlag = (maAutomatic, maManual, maParent);
  TMenuAutoFlag = maAutomatic..maManual;

  { ImgList and Menus classes that the fields refer to }
  TImageIndex = type Integer;
  TChangeLink = class(TObject);
  TCustomImageList = class(TComponent);
  TMenuActionLink = class(TBasicActionLink);

  { Menus.TMenuItem: its fields in declaration order }
  TMenuItem = class(TComponent)
  private
    FCaption: string;
    FHandle: HMENU;
    FChecked: Boolean;
    FEnabled: Boolean;
    FDefault: Boolean;
    FAutoHotkeys: TMenuItemAutoFlag;
    FAutoLineReduction: TMenuItemAutoFlag;
    FRadioItem: Boolean;
    FVisible: Boolean;
    FGroupIndex: Byte;
    FImageIndex: TImageIndex;
    FActionLink: TMenuActionLink;
    FBreak: TMenuBreak;
    FBitmap: TBitmap;
    FCommand: Word;
    FHelpContext: THelpContext;
    FHint: string;
    FItems: TList;
    FShortCut: TShortCut;
    FParent: TMenuItem;
    FMerged: TMenuItem;
    FMergedWith: TMenuItem;
    FMenu: TMenu;
    FStreamedRebuild: Boolean;
    FImageChangeLink: TChangeLink;
    FSubMenuImages: TCustomImageList;
    FOnChange: TMenuChangeEvent;
    FOnClick: TNotifyEvent;
    FOnDrawItem: TMenuDrawItemEvent;
    FOnAdvancedDrawItem: TAdvancedMenuDrawItemEvent;
    FOnMeasureItem: TMenuMeasureItemEvent;
    FAutoCheck: Boolean;

    procedure dep_00483928;                    { InitiateActions }
  protected
    procedure AdvancedDrawItem(ACanvas: TCanvas; ARect: TRect;
      State: TOwnerDrawState; TopLevel: Boolean); virtual; abstract;
    procedure DrawItem(ACanvas: TCanvas; ARect: TRect; Selected: Boolean); virtual; abstract;
    procedure MeasureItem(ACanvas: TCanvas; var Width, Height: Integer); virtual; abstract;
    procedure MenuChanged(Rebuild: Boolean); virtual; abstract;
  public
    procedure InitiateAction; virtual; abstract;
    procedure Click; virtual; abstract;
    property Parent: TMenuItem read FParent;
  published
    property Enabled: Boolean read FEnabled default True;
    property ShortCut: TShortCut read FShortCut default 0;
  end;

  TFindItemKind = (fkCommand, fkHandle, fkShortCut);

  { Menus.TMenuItemStack }
  TMenuItemStack = class(TStack);

  { Menus.TMenu: its fields in declaration order up to FItems and the members IsShortCut uses }
  TMenu = class(TComponent)
  private
    FBiDiMode: TBiDiMode;
    FItems: TMenuItem;
  public
    function dep_00484880(Value: Integer; Kind: TFindItemKind): TMenuItem;   { FindItem }
    function IsShortCut(var Message: TWMKey): Boolean; dynamic;
  end;

var
  dep_00900064: TMenuItemStack;   { ShortCutItems }

implementation
procedure TMenuItem.dep_00483928; begin end;
function TMenu.dep_00484880(Value: Integer; Kind: TFindItemKind): TMenuItem; begin end;

function TMenu.IsShortCut(var Message: TWMKey): Boolean;
type
  TClickResult = (crDisabled, crClicked, crShortCutMoved, crShortCutFreed);
const
  AltMask = $20000000;
{$IFDEF LINUX}
  CtrlMask = $10000000;
  ShiftMask = $08000000;
{$ENDIF}
var
  ShortCut: TShortCut;
  ClickResult: TClickResult;
  MyItems: TMenuItem;
  ShortCutItem: TMenuItem;

  function NthParentOf(Item: TMenuItem; N: Integer): TMenuItem;
  begin
    Result := Item;
    while (N > 0) and (Result <> nil) do
    begin
      Result := Result.Parent;
      Dec(N);
    end;
  end;

  function DoClick(var Item: TMenuItem; Level: Integer): TClickResult;
  var
    ItemParent: TMenuItem;
  begin
    Result := crClicked;
    ItemParent := Item.Parent;
    // Assert(Item = NthParentOf(ShortCutItem, Level));
    if ItemParent <> nil then Result := DoClick(ItemParent, Level + 1);
    if Result in [crDisabled, crShortCutFreed] then Exit;
    if Result = crShortCutMoved then
    begin
      // Shortcut moved, we need to refind the shortcut and restore Item
      // to point to the parent at the right level, if possible
      if (ShortCutItem = nil) or (ShortCutItem.ShortCut <> ShortCut) then
      begin
        ShortCutItem := dep_00484880(ShortCut, fkShortCut);
        if ShortCutItem = nil then
        begin
          Result := crShortCutFreed;
          Exit; // Shortcut item could not be found
        end;
      end;
      Item := NthParentOf(ShortCutItem, Level);
      if (Item = nil) or (Item.Parent <> ItemParent) then
        Exit; // Shortcut moved in structure, level not correct
      if Level = 0 then Result := crClicked;
    end;
    if Item.Enabled then
      try
        if not (csDesigning in ComponentState) then Item.dep_00483928;
        Item.Click;
        if (ShortCutItem = nil) or
          ((Item <> ShortCutItem) and (ShortCutItem.ShortCut <> ShortCut)) then
          Result := crShortCutMoved;
      except
        dep_00900034.dep_0047C984(Self);
      end
    else Result := crDisabled;
  end;

begin
//! Moved checking FWindowHandle to TWinControl and TForm.  This way we can
//! call this method on menus which aren't necessarily allocated.  More
//! specifically, we can make toolbar menus much more dynamic. [rbr]

  Result := False;
//!  if FWindowHandle <> 0 then
  begin
    ShortCut := Byte(Message.CharCode);
    if ShortCut = 0 then exit;
    if GetKeyState(VK_SHIFT) < 0 then Inc(ShortCut, scShift);
    if GetKeyState(VK_CONTROL) < 0 then Inc(ShortCut, scCtrl);
    if Message.KeyData and AltMask <> 0 then Inc(ShortCut, scAlt);
{$IFDEF LINUX}
    if Message.KeyData and CtrlMask <> 0 then Inc(ShortCut, scCtrl);
    if Message.KeyData and ShiftMask <> 0 then Inc(ShortCut, scShift);
{$ENDIF}
    MyItems := FItems;
    dep_00900064.Push(@MyItems);
    try
      repeat
        ClickResult := crDisabled;
        ShortCutItem := dep_00484880(ShortCut, fkShortCut);
        if ShortCutItem <> nil then
        begin
          dep_00900064.Push(@ShortCutItem);
          try
            ClickResult := DoClick(ShortCutItem, 0);
          finally
            dep_00900064.Pop;
          end;
        end;
      until (MyItems = nil) or (ClickResult <> crShortCutMoved);
    finally
      dep_00900064.Pop;
    end;
    Result := (ShortCutItem <> nil) or (MyItems = nil);
  end;
end;

end.
