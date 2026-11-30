unit GB00473DC8_V2;
interface
uses Windows, Messages, Classes, Graphics, GC00473DC8_V2;
type
  TControl = class;
  TWinControl = class;
  TWinControlClass = class of TWinControl;
  TDragMode = (dmManual, dmAutomatic);
  TAlign = (alNone, alTop, alBottom, alLeft, alRight, alClient, alCustom);
  { ImgList/Controls class that a TControl virtual returns }
  TDragImageList = class(TComponent);

  { Controls.TControl: the virtual methods it introduces (VMT slots 12..34), in source order }
  TControl = class(TComponent)
  protected
    function CanResize(var NewWidth, NewHeight: Integer): Boolean; virtual; abstract;
    function CanAutoSize(var NewWidth, NewHeight: Integer): Boolean; virtual; abstract;
    procedure ConstrainedResize(var MinWidth, MinHeight, MaxWidth, MaxHeight: Integer); virtual; abstract;
    function GetAction: TBasicAction; virtual; abstract;
    function GetClientOrigin: TPoint; virtual; abstract;
    function GetClientRect: TRect; virtual; abstract;
    function GetDeviceContext(var WindowHandle: HWnd): HDC; virtual; abstract;
    function GetDragImages: TDragImageList; virtual; abstract;
    function GetEnabled: Boolean; virtual; abstract;
    function GetFloating: Boolean; virtual; abstract;
    function GetFloatingDockSiteClass: TWinControlClass; virtual; abstract;
    procedure SetAutoSize(Value: Boolean); virtual; abstract;
    procedure SetDragMode(Value: TDragMode); virtual; abstract;
    procedure SetEnabled(Value: Boolean); virtual; abstract;
    procedure SetParent(AParent: TWinControl); virtual; abstract;
    procedure SetParentBiDiMode(Value: Boolean); virtual; abstract;
    procedure SetBiDiMode(Value: TBiDiMode); virtual; abstract;
    procedure WndProc(var Message: TMessage); virtual; abstract;
  public
    procedure InitiateAction; virtual; abstract;
    procedure Invalidate; virtual; abstract;
    procedure Repaint; virtual; abstract;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); virtual; abstract;
    procedure Update; virtual; abstract;
  end;

  { Controls.TWinControl: the Handle accessor }
  TWinControl = class(TControl)
  private
    function dep_00492324: HWnd;   { GetHandle }
  public
    property Handle: HWnd read dep_00492324;
  end;

  TScrollingWinControl = class(TWinControl);

  TScrollBarKind = (sbHorizontal, sbVertical);
  TScrollBarInc = 1..32767;
  TScrollBarStyle = (ssRegular, ssFlat, ssHotTrack);

  { Forms.TControlScrollBar: its fields and methods in declaration order }
  TControlScrollBar = class(TPersistent)
  private
    FControl: TScrollingWinControl;
    FIncrement: TScrollBarInc;
    FPageIncrement: TScrollbarInc;
    FPosition: Integer;
    FRange: Integer;
    FCalcRange: Integer;
    FKind: TScrollBarKind;
    FMargin: Word;
    FVisible: Boolean;
    FTracking: Boolean;
    FScaled: Boolean;
    FSmooth: Boolean;
    FDelay: Integer;
    FButtonSize: Integer;
    FColor: TColor;
    FParentColor: Boolean;
    FSize: Integer;
    FStyle: TScrollBarStyle;
    FThumbSize: Integer;
    FPageDiv: Integer;
    FLineDiv: Integer;
    FUpdateNeeded: Boolean;
    constructor dep_00473950(AControl: TScrollingWinControl; AKind: TScrollBarKind);   { Create }
    procedure dep_00473B3C;                                                          { CalcAutoRange }
    function dep_00473CD0(ControlSB, AssumeSB: Boolean): Integer;                    { ControlSize }
    procedure dep_00474278(Value: Integer);                                          { DoSetRange }
    function GetScrollPos: Integer;
    function dep_00473D50: Boolean;                                                  { NeedsScrollBarVisible }
    function dep_004739D8: Boolean;                                                  { IsIncrementStored }
  public  { private in Forms.pas: public here only so that the probe library can keep the routine }
    procedure ScrollMessage(var Msg: TWMScroll);
  private
    procedure dep_004740C8(Value: Integer);                                          { SetButtonSize }
    procedure dep_0047410C(Value: TColor);                                           { SetColor }
    procedure dep_00474128(Value: Boolean);                                          { SetParentColor }
    procedure dep_00474140(Value: Integer);                                          { SetPosition }
    procedure dep_00474290(Value: Integer);                                          { SetRange }
    procedure dep_00474204(Value: Integer);                                          { SetSize }
    procedure dep_00474248(Value: TScrollBarStyle);                                  { SetStyle }
    procedure dep_00474260(Value: Integer);                                          { SetThumbSize }
    procedure dep_004742B0(Value: Boolean);                                          { SetVisible }
    function dep_004742A4: Boolean;                                                  { IsRangeStored }
    procedure dep_004743C4(ControlSB, AssumeSB: Boolean);                            { Update }
  public
    procedure Assign(Source: TPersistent); override;
    procedure dep_00473A30;                                                          { ChangeBiDiPosition }
    property Kind: TScrollBarKind read FKind;
    function dep_00473BE8: Boolean;                                                  { IsScrollBarVisible }
    property ScrollPos: Integer read GetScrollPos;
  published
    property Position: Integer read FPosition write dep_00474140 default 0;
    property Tracking: Boolean read FTracking write FTracking default False;
    property Visible: Boolean read FVisible write dep_004742B0 default True;
  end;

function dep_00408F30: DWORD; stdcall;          { Windows.GetCurrentTime (GetTickCount) }
procedure dep_00412538(milliseconds: Cardinal); stdcall;   { SysUtils.Sleep }
implementation
function TWinControl.dep_00492324: HWnd; begin end;
constructor TControlScrollBar.dep_00473950(AControl: TScrollingWinControl; AKind: TScrollBarKind); begin end;
procedure TControlScrollBar.dep_00473B3C; begin end;
function TControlScrollBar.dep_00473CD0(ControlSB, AssumeSB: Boolean): Integer; begin end;
procedure TControlScrollBar.dep_00474278(Value: Integer); begin end;
function TControlScrollBar.GetScrollPos: Integer;
begin
  Result := 0;
  if Visible then Result := Position;
end;
function TControlScrollBar.dep_00473D50: Boolean; begin end;
function TControlScrollBar.dep_004739D8: Boolean; begin end;
procedure TControlScrollBar.dep_004740C8(Value: Integer); begin end;
procedure TControlScrollBar.dep_0047410C(Value: TColor); begin end;
procedure TControlScrollBar.dep_00474128(Value: Boolean); begin end;
procedure TControlScrollBar.dep_00474140(Value: Integer); begin end;
procedure TControlScrollBar.dep_00474290(Value: Integer); begin end;
procedure TControlScrollBar.dep_00474204(Value: Integer); begin end;
procedure TControlScrollBar.dep_00474248(Value: TScrollBarStyle); begin end;
procedure TControlScrollBar.dep_00474260(Value: Integer); begin end;
procedure TControlScrollBar.dep_004742B0(Value: Boolean); begin end;
function TControlScrollBar.dep_004742A4: Boolean; begin end;
procedure TControlScrollBar.dep_004743C4(ControlSB, AssumeSB: Boolean); begin end;
procedure TControlScrollBar.Assign(Source: TPersistent); begin end;
procedure TControlScrollBar.dep_00473A30; begin end;
function TControlScrollBar.dep_00473BE8: Boolean; begin end;
function dep_00408F30: DWORD; stdcall; begin end;
procedure dep_00412538(milliseconds: Cardinal); stdcall; begin end;

procedure TControlScrollBar.ScrollMessage(var Msg: TWMScroll);
var
  Incr, FinalIncr, Count: Integer;
  CurrentTime, StartTime, ElapsedTime: Longint;

  function GetRealScrollPosition: Integer;
  var
    SI: TScrollInfo;
    Code: Integer;
  begin
    SI.cbSize := SizeOf(TScrollInfo);
    SI.fMask := SIF_TRACKPOS;
    Code := SB_HORZ;
    if FKind = sbVertical then Code := SB_VERT;
    Result := Msg.Pos;
    if dep_008FFE18(FControl.Handle, Code, SI) then
      Result := SI.nTrackPos;
  end;

begin
  with Msg do
  begin
    if FSmooth and (ScrollCode in [SB_LINEUP, SB_LINEDOWN, SB_PAGEUP, SB_PAGEDOWN]) then
    begin
      case ScrollCode of
        SB_LINEUP, SB_LINEDOWN:
          begin
            Incr := FIncrement div FLineDiv;
            FinalIncr := FIncrement mod FLineDiv;
            Count := FLineDiv;
          end;
        SB_PAGEUP, SB_PAGEDOWN:
          begin
            Incr := FPageIncrement;
            FinalIncr := Incr mod FPageDiv;
            Incr := Incr div FPageDiv;
            Count := FPageDiv;
          end;
      else
        Count := 0;
        Incr := 0;
        FinalIncr := 0;
      end;
      CurrentTime := 0;
      while Count > 0 do
      begin
        StartTime := dep_00408F30;
        ElapsedTime := StartTime - CurrentTime;
        if ElapsedTime < FDelay then dep_00412538(FDelay - ElapsedTime);
        CurrentTime := StartTime;
        case ScrollCode of
          SB_LINEUP: dep_00474140(FPosition - Incr);
          SB_LINEDOWN: dep_00474140(FPosition + Incr);
          SB_PAGEUP: dep_00474140(FPosition - Incr);
          SB_PAGEDOWN: dep_00474140(FPosition + Incr);
        end;
        FControl.Update;
        Dec(Count);
      end;
      if FinalIncr > 0 then
      begin
        case ScrollCode of
          SB_LINEUP: dep_00474140(FPosition - FinalIncr);
          SB_LINEDOWN: dep_00474140(FPosition + FinalIncr);
          SB_PAGEUP: dep_00474140(FPosition - FinalIncr);
          SB_PAGEDOWN: dep_00474140(FPosition + FinalIncr);
        end;
      end;
    end
    else
      case ScrollCode of
        SB_LINEUP: dep_00474140(FPosition - FIncrement);
        SB_LINEDOWN: dep_00474140(FPosition + FIncrement);
        SB_PAGEUP: dep_00474140(FPosition - dep_00473CD0(True, False));
        SB_PAGEDOWN: dep_00474140(FPosition + dep_00473CD0(True, False));
        SB_THUMBPOSITION:
            if FCalcRange > 32767 then
              dep_00474140(GetRealScrollPosition) else
              dep_00474140(Pos);
        SB_THUMBTRACK:
          if Tracking then
            if FCalcRange > 32767 then
              dep_00474140(GetRealScrollPosition) else
              dep_00474140(Pos);
        SB_TOP: dep_00474140(0);
        SB_BOTTOM: dep_00474140(FCalcRange);
        SB_ENDSCROLL: begin end;
      end;
  end;
end;
end.
