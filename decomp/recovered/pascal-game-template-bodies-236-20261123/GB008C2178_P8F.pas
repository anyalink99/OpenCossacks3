unit GB008C2178_P8F;
{ SYM TXFrmTools.SetControlValue }
{ BINDS SysUtils.StrToBool=0x40CAD0;SysUtils.StrToIntDef=0x40C9B4 }
{ KEEPCLASS TC00462A8C,TC00465994,TC004644C8,TC004650D4,TC00446A70,TC004621F0,TC00467068,TC00463560 }
interface
uses Windows, SysUtils, Classes;
type
  { Controls.TControl (VMT 0x487200, size 0x15C): Delphi 7 field list (Controls.pas), types reduced
    to size-equivalent ones where the VCL type is not declared here; new virtual slots 12..34 }
  TControl = class(TComponent)
  private
    FParent: TObject;   // TWinControl
    FWindowProc: TNotifyEvent;   // TWndMethod
    FLeft: Integer;
    FTop: Integer;
    FWidth: Integer;
    FHeight: Integer;
    FControlStyle: LongWord;   // TControlStyle
    FControlState: Word;   // TControlState
    FDesktopFont: Boolean;
    FVisible: Boolean;
    FEnabled: Boolean;
    FParentFont: Boolean;
    FParentColor: Boolean;
    FAlign: Byte;   // TAlign
    FAutoSize: Boolean;
    FDragMode: Byte;   // TDragMode
    FIsControl: Boolean;
    FBiDiMode: Byte;   // TBiDiMode
    FParentBiDiMode: Boolean;
    FAnchors: Byte;   // TAnchors
    FAnchorMove: Boolean;
    FText: PChar;
    FFont: TObject;   // TFont
    FActionLink: TObject;   // TControlActionLink
    FColor: Integer;   // TColor
    FConstraints: TObject;   // TSizeConstraints
    FCursor: Smallint;   // TCursor
    FDragCursor: Smallint;   // TCursor
    FPopupMenu: TObject;   // TPopupMenu
    FHint: string;
    FFontHeight: Integer;
    FAnchorRules: TPoint;
    FOriginalParentSize: TPoint;
    FScalingFlags: Byte;   // TScalingFlags
    FShowHint: Boolean;
    FParentShowHint: Boolean;
    FDragKind: Byte;   // TDragKind
    FDockOrientation: Byte;   // TDockOrientation
    FHostDockSite: TObject;   // TWinControl
    FWheelAccumulator: Integer;
    FUndockWidth: Integer;
    FUndockHeight: Integer;
    FLRDockWidth: Integer;
    FTBDockHeight: Integer;
    FFloatingDockSiteClass: TObject;   // TWinControlClass
    FOnCanResize: TNotifyEvent;   // TCanResizeEvent
    FOnConstrainedResize: TNotifyEvent;   // TConstrainedResizeEvent
    FOnMouseDown: TNotifyEvent;   // TMouseEvent
    FOnMouseMove: TNotifyEvent;   // TMouseMoveEvent
    FOnMouseUp: TNotifyEvent;   // TMouseEvent
    FOnDragDrop: TNotifyEvent;   // TDragDropEvent
    FOnDragOver: TNotifyEvent;   // TDragOverEvent
    FOnResize: TNotifyEvent;
    FOnStartDock: TNotifyEvent;   // TStartDockEvent
    FOnEndDock: TNotifyEvent;   // TEndDragEvent
    FOnStartDrag: TNotifyEvent;   // TStartDragEvent
    FOnEndDrag: TNotifyEvent;   // TEndDragEvent
    FOnClick: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    FOnContextPopup: TNotifyEvent;   // TContextPopupEvent
    FOnMouseWheel: TNotifyEvent;   // TMouseWheelEvent
    FOnMouseWheelDown: TNotifyEvent;   // TMouseWheelUpDownEvent
    FOnMouseWheelUp: TNotifyEvent;   // TMouseWheelUpDownEvent
    FHelpType: Byte;   // THelpType
    FHelpKeyword: string;   // String
    FHelpContext: Integer;   // THelpContext
  public
    procedure dep_0048CAC0; virtual;   // slot 12
    procedure dep_0048CABC; virtual;   // slot 13
    procedure dep_0048CB8C; virtual;   // slot 14
    procedure dep_0048AE50; virtual;   // slot 15
    procedure dep_0048B5BC; virtual;   // slot 16
    procedure dep_0048B520; virtual;   // slot 17
    procedure dep_0048BE48; virtual;   // slot 18
    procedure dep_0048AD98; virtual;   // slot 19
    procedure dep_0048AD9C; virtual;   // slot 20
    procedure dep_0048DDC8; virtual;   // slot 21
    procedure dep_0048DDF4; virtual;   // slot 22
    procedure dep_0048B904; virtual;   // slot 23
    procedure dep_0048AF14; virtual;   // slot 24
    procedure dep_0048BA90; virtual;   // slot 25
    procedure dep_0048BA08; virtual;   // slot 26
    procedure dep_0048BD1C; virtual;   // slot 27
    procedure dep_0048BBC8; virtual;   // slot 28
    procedure dep_0048CDBC; virtual;   // slot 29
    procedure dep_0048DE78; virtual;   // slot 30
    procedure dep_0048C008; virtual;   // slot 31
    procedure dep_0048C084; virtual;   // slot 32
    procedure dep_0048B0C8; virtual;   // slot 33
    procedure dep_0048C064; virtual;   // slot 34
    procedure dep_0048BB64(const Value: string);   // TControl.SetText
    property Caption: string write dep_0048BB64;
    property Text: string write dep_0048BB64;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
  end;

  { Controls.TWinControl (VMT 0x4878E4, size 0x204): new virtual slots 35..49 }
  TWinControl = class(TControl)
  private
    FAlignLevel: Word;
    FBevelEdges: Byte;   // TBevelEdges
    FBevelInner: Byte;   // TBevelCut
    FBevelOuter: Byte;   // TBevelCut
    FBevelKind: Byte;   // TBevelKind
    FBevelWidth: Integer;   // TBevelWidth
    FBorderWidth: Integer;   // TBorderWidth
    FBrush: TObject;   // TBrush
    FDefWndProc: Pointer;
    FDockClients: TList;
    FDockManager: IInterface;   // IDockManager
    FHandle: Integer;   // HWnd
    FImeMode: Byte;   // TImeMode
    FImeName: string;   // TImeName
    FObjectInstance: Pointer;
    FParentWindow: Integer;   // HWnd
    FTabList: TList;
    FControls: TList;
    FWinControls: TList;
    FTabOrder: Integer;
    FTabStop: Boolean;
    FCtl3D: Boolean;
    FShowing: Boolean;
    FUseDockManager: Boolean;
    FDockSite: Boolean;
    FParentCtl3D: Boolean;
    FOnDockDrop: TNotifyEvent;   // TDockDropEvent
    FOnDockOver: TNotifyEvent;   // TDockOverEvent
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    FOnGetSiteInfo: TNotifyEvent;   // TGetSiteInfoEvent
    FOnKeyDown: TNotifyEvent;   // TKeyEvent
    FOnKeyPress: TNotifyEvent;   // TKeyPressEvent
    FOnKeyUp: TNotifyEvent;   // TKeyEvent
    FOnUnDock: TNotifyEvent;   // TUnDockEvent
    FDoubleBuffered: Boolean;
    FInImeComposition: Boolean;
    FDesignSize: TPoint;
  public
    procedure dep_0048E390; virtual;   // slot 35
    procedure dep_0048EA24; virtual;   // slot 36
    procedure dep_0048F7C4; virtual;   // slot 37
    procedure dep_0048F1B0; virtual;   // slot 38
    procedure dep_0048F4AC; virtual;   // slot 39
    procedure dep_0048F2DC; virtual;   // slot 40
    procedure dep_0048F85C; virtual;   // slot 41
    procedure dep_0048F860; virtual;   // slot 42
    procedure dep_0048F718; virtual;   // slot 43
    procedure dep_0048F6C0; virtual;   // slot 44
    procedure dep_00492338; virtual;   // slot 45
    procedure dep_00490108; virtual;   // slot 46
    procedure dep_0049352C; virtual;   // slot 47
    procedure dep_00491FB4; virtual;   // slot 48
    procedure dep_004922A4; virtual;   // slot 49
  end;

  { Controls.TGraphicControl (VMT 0x487CC0, size 0x164) }
  TGraphicControl = class(TControl)
  private
    FCanvas: TObject;   // TCanvas
  public
    procedure dep_004936B0; virtual;   // slot 35
  end;

  { Controls.TCustomListControl (VMT 0x4885C8): GetCount / GetItemIndex / SetItemIndex at slots 50..52 }
  TCustomListControl = class(TWinControl)
  public
    function GetCount: Integer; virtual; abstract;   // slot 50
    function GetItemIndex: Integer; virtual; abstract;   // slot 51
    procedure SetItemIndex(const Value: Integer); virtual; abstract;   // slot 52
    property ItemIndex: Integer read GetItemIndex write SetItemIndex;
  end;

  { StdCtrls.TCustomEdit (VMT 0x46291C, size 0x220): new virtual slots 50..57 }
  TCustomEdit = class(TWinControl)
  private
    FMaxLength: Integer;
    FBorderStyle: Byte;   // TBorderStyle
    FPasswordChar: Char;
    FReadOnly: Boolean;
    FAutoSize: Boolean;
    FAutoSelect: Boolean;
    FHideSelection: Boolean;
    FOEMConvert: Boolean;
    FCharCase: Byte;   // TEditCharCase
    FCreating: Boolean;
    FModified: Boolean;
    FOnChange: TNotifyEvent;
  public
    procedure dep_00468710; virtual;   // slot 50
    procedure dep_0046894C; virtual;   // slot 51
    procedure dep_00468908; virtual;   // slot 52
    procedure dep_00468AD0; virtual;   // slot 53
    procedure dep_0046897C; virtual;   // slot 54
    procedure dep_0046892C; virtual;   // slot 55
    procedure dep_004689E0; virtual;   // slot 56
    procedure dep_00468A34; virtual;   // slot 57
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  { StdCtrls.TCustomMemo (VMT 0x463420, size 0x22C) }
  TCustomMemo = class(TCustomEdit)
  private
    FLines: TStrings;
    FAlignment: Byte;   // TAlignment
    FScrollBars: Byte;   // TScrollStyle
    FWordWrap: Boolean;
    FWantReturns: Boolean;
    FWantTabs: Boolean;
  public
    property Lines: TStrings read FLines;
  end;

  { StdCtrls.TButtonControl (VMT 0x464FAC, size 0x20C): GetChecked / SetChecked at slots 50, 51 }
  TButtonControl = class(TWinControl)
  private
    FClicksDisabled: Boolean;
    FWordWrap: Boolean;
  public
    function GetChecked: Boolean; virtual;   // slot 50
    procedure SetChecked(Value: Boolean); virtual;   // slot 51
    property Checked: Boolean read GetChecked write SetChecked;
  end;

  { StdCtrls.TCustomCheckBox (VMT 0x46583C, size 0x214) }
  TCustomCheckBox = class(TButtonControl)
  private
    FAlignment: Byte;   // TLeftRight
    FAllowGrayed: Boolean;
    FState: Byte;   // TCheckBoxState
  end;

  { StdCtrls.TCustomCombo (VMT 0x4640D4, size 0x264) }
  TCustomCombo = class(TCustomListControl)
  private
    FCanvas: TObject;   // TCanvas
    FMaxLength: Integer;
    FDropDownCount: Integer;
    FItemIndex: Integer;
    FOnChange: TNotifyEvent;
    FOnSelect: TNotifyEvent;
    FOnDropDown: TNotifyEvent;
    FOnCloseUp: TNotifyEvent;
    FItemHeight: Integer;
    FItems: TStrings;
    FEditHandle: Integer;   // HWnd
    FListHandle: Integer;   // HWnd
    FDropHandle: Integer;   // HWnd
    FEditInstance: Pointer;
    FDefEditProc: Pointer;
    FListInstance: Pointer;
    FDefListProc: Pointer;
    FDroppingDown: Boolean;
    FFocusChanged: Boolean;
    FIsFocused: Boolean;
    FSaveIndex: Integer;
  public
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  { the VCL control classes the editor tools fill in, each named by its native VMT-76 slot
    (TC<slot>) for the checked VMT binding of `is` and aliased to its VCL name }
  TC00462A8C = class(TCustomEdit) end;        // StdCtrls.TEdit (VMT 0x462AD8)
  TC00465994 = class(TCustomCheckBox) end;    // StdCtrls.TCheckBox (VMT 0x4659E0)
  TC004644C8 = class(TCustomCombo) end;       // StdCtrls.TComboBox (VMT 0x464514; TCustomComboBox not needed here)
  TC004650D4 = class(TButtonControl) end;     // StdCtrls.TButton (VMT 0x465120)
  TC00446A70 = class(TGraphicControl) end;    // Buttons.TSpeedButton (VMT 0x446ABC)
  TC004621F0 = class(TGraphicControl) end;    // StdCtrls.TLabel (VMT 0x46223C; via TCustomLabel)
  TC00467068 = class(TWinControl) end;        // StdCtrls.TStaticText (VMT 0x4670B4; via TCustomStaticText)
  TC00463560 = class(TCustomMemo) end;        // StdCtrls.TMemo (VMT 0x4635AC)
  TEdit = TC00462A8C;
  TCheckBox = TC00465994;
  TComboBox = TC004644C8;
  TButton = TC004650D4;
  TSpeedButton = TC00446A70;
  TLabel = TC004621F0;
  TStaticText = TC00467068;
  TMemo = TC00463560;

  { _Unit429.TXFrmTools (VMT 0x8C1F54, size 4): helpers that move values between the editor
    forms' controls and strings }
  TXFrmTools = class(TObject)
  public
    procedure SetControlValue(Control: TControl; const Value: string);
  end;

var
  { the edit-control class registered at run time (DATA 0x8F20B8, nil in the image) }
  dep_008F20B8: TClass;

implementation

procedure TControl.dep_0048CAC0; begin end;
procedure TControl.dep_0048CABC; begin end;
procedure TControl.dep_0048CB8C; begin end;
procedure TControl.dep_0048AE50; begin end;
procedure TControl.dep_0048B5BC; begin end;
procedure TControl.dep_0048B520; begin end;
procedure TControl.dep_0048BE48; begin end;
procedure TControl.dep_0048AD98; begin end;
procedure TControl.dep_0048AD9C; begin end;
procedure TControl.dep_0048DDC8; begin end;
procedure TControl.dep_0048DDF4; begin end;
procedure TControl.dep_0048B904; begin end;
procedure TControl.dep_0048AF14; begin end;
procedure TControl.dep_0048BA90; begin end;
procedure TControl.dep_0048BA08; begin end;
procedure TControl.dep_0048BD1C; begin end;
procedure TControl.dep_0048BBC8; begin end;
procedure TControl.dep_0048CDBC; begin end;
procedure TControl.dep_0048DE78; begin end;
procedure TControl.dep_0048C008; begin end;
procedure TControl.dep_0048C084; begin end;
procedure TControl.dep_0048B0C8; begin end;
procedure TControl.dep_0048C064; begin end;
procedure TControl.dep_0048BB64(const Value: string); begin end;
procedure TWinControl.dep_0048E390; begin end;
procedure TWinControl.dep_0048EA24; begin end;
procedure TWinControl.dep_0048F7C4; begin end;
procedure TWinControl.dep_0048F1B0; begin end;
procedure TWinControl.dep_0048F4AC; begin end;
procedure TWinControl.dep_0048F2DC; begin end;
procedure TWinControl.dep_0048F85C; begin end;
procedure TWinControl.dep_0048F860; begin end;
procedure TWinControl.dep_0048F718; begin end;
procedure TWinControl.dep_0048F6C0; begin end;
procedure TWinControl.dep_00492338; begin end;
procedure TWinControl.dep_00490108; begin end;
procedure TWinControl.dep_0049352C; begin end;
procedure TWinControl.dep_00491FB4; begin end;
procedure TWinControl.dep_004922A4; begin end;
procedure TGraphicControl.dep_004936B0; begin end;
procedure TCustomEdit.dep_00468710; begin end;
procedure TCustomEdit.dep_0046894C; begin end;
procedure TCustomEdit.dep_00468908; begin end;
procedure TCustomEdit.dep_00468AD0; begin end;
procedure TCustomEdit.dep_0046897C; begin end;
procedure TCustomEdit.dep_0046892C; begin end;
procedure TCustomEdit.dep_004689E0; begin end;
procedure TCustomEdit.dep_00468A34; begin end;
function TButtonControl.GetChecked: Boolean; begin Result := False; end;
procedure TButtonControl.SetChecked(Value: Boolean); begin end;

{ Writes Value into the control without firing its change/click handler. }
procedure TXFrmTools.SetControlValue(Control: TControl; const Value: string);
var
  Event: TNotifyEvent;
begin
  if Control is TEdit then
    with TEdit(Control) do begin
      Event := OnChange;
      OnChange := nil;
      Text := Value;
      OnChange := Event;
      Exit;
    end;
  if Control is TCheckBox then
    with TCheckBox(Control) do begin
      Event := OnClick;
      OnClick := nil;
      Checked := StrToBool(Value);
      OnClick := Event;
      Exit;
    end;
  if Control is dep_008F20B8 then
    with TEdit(Control) do begin
      Event := OnChange;
      OnChange := nil;
      Text := Value;
      OnChange := Event;
      Exit;
    end;
  if Control is TComboBox then
    with TComboBox(Control) do begin
      Event := OnChange;
      OnChange := nil;
      ItemIndex := StrToIntDef(Value, ItemIndex);
      OnChange := Event;
      Exit;
    end;
  if Control is TButton then begin
    TButton(Control).Caption := Value;
    Exit;
  end;
  if Control is dep_008F20B8 then begin
    TEdit(Control).Text := Value;
    Exit;
  end;
  if Control is TSpeedButton then begin
    TSpeedButton(Control).Caption := Value;
    Exit;
  end;
  if Control is TLabel then begin
    TLabel(Control).Caption := Value;
    Exit;
  end;
  if Control is TStaticText then begin
    TStaticText(Control).Caption := Value;
    Exit;
  end;
  if Control is TMemo then
    with TMemo(Control) do begin
      Event := OnChange;
      OnChange := nil;
      Lines.Text := Value;
      OnChange := Event;
    end;
end;

end.
