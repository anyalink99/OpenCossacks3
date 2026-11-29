unit GB0046C604_P7;
interface
uses Classes;
type
  { Controls.TControl: borrowed view; its dynamic methods in DMT order (-17..-56) }
  TControl = class(TComponent)
  private
    FUnknown30: array[$30..$15B] of Byte;
  protected
    procedure ActionChange; dynamic; abstract;   { -17 }
    procedure AdjustSize; dynamic; abstract;   { -18 }
    procedure BeginAutoDrag; dynamic; abstract;   { -19 }
    procedure ChangeScale; dynamic; abstract;   { -20 }
    procedure Click; dynamic; abstract;   { -21 }
    procedure DesignWndProc; dynamic; abstract;   { -22 }
    procedure DblClick; dynamic; abstract;   { -23 }
    procedure DefaultDockImage; dynamic; abstract;   { -24 }
    procedure DockTrackNoTarget; dynamic; abstract;   { -25 }
    procedure DoContextPopup; dynamic; abstract;   { -26 }
    procedure DoEndDock; dynamic; abstract;   { -27 }
    procedure DoDock; dynamic; abstract;   { -28 }
    procedure DoStartDock; dynamic; abstract;   { -29 }
    procedure DoMouseWheel; dynamic; abstract;   { -30 }
    procedure DoMouseWheelDown; dynamic; abstract;   { -31 }
    procedure DoMouseWheelUp; dynamic; abstract;   { -32 }
    procedure sub_0048C2A8; dynamic; abstract;   { -33 }
    procedure DragOver; dynamic; abstract;   { -34 }
    procedure DoEndDrag; dynamic; abstract;   { -35 }
    procedure DoStartDrag; dynamic; abstract;   { -36 }
    procedure DrawDragDockImage; dynamic; abstract;   { -37 }
    procedure EraseDragDockImage; dynamic; abstract;   { -38 }
    procedure sub_0048DB30; dynamic; abstract;   { -39 }
    procedure GetDockEdge; dynamic; abstract;   { -40 }
    procedure sub_0048ADA0; dynamic; abstract;   { -41 }
    procedure sub_0048D27C; dynamic; abstract;   { -42 }
    procedure MouseDown; dynamic; abstract;   { -43 }
    procedure MouseMove; dynamic; abstract;   { -44 }
    procedure MouseUp; dynamic; abstract;   { -45 }
    procedure PositionDockRect; dynamic; abstract;   { -46 }
    procedure PaletteChanged; dynamic; abstract;   { -47 }
    procedure RequestAlign; dynamic; abstract;   { -48 }
    procedure Resize; dynamic; abstract;   { -49 }
    procedure SetZOrder; dynamic; abstract;   { -50 }
    procedure sub_0048CDB8; dynamic; abstract;   { -51 }
    procedure Dock; dynamic; abstract;   { -52 }
    procedure DragDrop; dynamic; abstract;   { -53 }
    procedure sub_0048C17C; dynamic; abstract;   { -54 }
    procedure MouseWheelHandler; dynamic; abstract;   { -55 }
    procedure UseRightToLeftAlignment; dynamic; abstract;   { -56 }
  end;

  { Controls.TWinControl: dynamic methods -57..-76 }
  TWinControl = class(TControl)
  private
    FUnknown15C: array[$15C..$203] of Byte;
  protected
    procedure sub_00490E90; dynamic; abstract;   { -57 }
    procedure CreateDockManager; dynamic; abstract;   { -58 }
    procedure DoAddDockClient; dynamic; abstract;   { -59 }
    procedure DockOver; dynamic; abstract;   { -60 }
    procedure DoDockOver; dynamic; abstract;   { -61 }
    procedure DoEnter; dynamic; abstract;   { -62 }
    procedure DoExit; dynamic; abstract;   { -63 }
    procedure DoFlipChildren; dynamic; abstract;   { -64 }
    procedure DoRemoveDockClient; dynamic; abstract;   { -65 }
    procedure DoUnDock; dynamic; abstract;   { -66 }
    procedure GetSiteInfo; dynamic; abstract;   { -67 }
    procedure KeyDown; dynamic; abstract;   { -68 }
    procedure KeyUp; dynamic; abstract;   { -69 }
    procedure KeyPress; dynamic; abstract;   { -70 }
    procedure ReloadDockedControl; dynamic; abstract;   { -71 }
    procedure CanFocus; dynamic; abstract;   { -72 }
    procedure DockDrop; dynamic; abstract;   { -73 }
    procedure FlipChildren; dynamic; abstract;   { -74 }
    procedure Focused; dynamic; abstract;   { -75 }
    procedure GetTabOrderList; dynamic; abstract;   { -76 }
  end;

  TListBoxStyle = (lbStandard, lbOwnerDrawFixed, lbOwnerDrawVariable, lbVirtual, lbVirtualOwnerDraw);

  { StdCtrls.TCustomListBox: the fields Move uses and its first dynamic methods (-77, -78) }
  TCustomListBox = class(TWinControl)
  private
    FUnknown204: array[$204..$237] of Byte;
    FStyle: TListBoxStyle;                   { +$238 }
    FUnknown239: array[$239..$277] of Byte;
    FMoving: Boolean;                        { +$278 }
  protected
    function InternalGetItemData(Index: Integer): Longint; dynamic; abstract;
    procedure InternalSetItemData(Index: Integer; AData: Longint); dynamic; abstract;
  public
    property Style: TListBoxStyle read FStyle;
  end;

  { StdCtrls.TListBoxStrings }
  TListBoxStrings = class(TStrings)
  private
    ListBox: TCustomListBox;
  public
    procedure Move(CurIndex, NewIndex: Integer); override;
  end;

implementation

procedure TListBoxStrings.Move(CurIndex, NewIndex: Integer);
var
  TempData: Longint;
  TempString: string;
begin
  if ListBox.Style in [lbVirtual, lbVirtualOwnerDraw] then exit;
  BeginUpdate;
  ListBox.FMoving := True;
  try
    if CurIndex <> NewIndex then
    begin
      TempString := Get(CurIndex);
      TempData := ListBox.InternalGetItemData(CurIndex);
      ListBox.InternalSetItemData(CurIndex, 0);
      Delete(CurIndex);
      Insert(NewIndex, TempString);
      ListBox.InternalSetItemData(NewIndex, TempData);
    end;
  finally
    ListBox.FMoving := False;
    EndUpdate;
  end;
end;

end.
