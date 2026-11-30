unit GB007415B4_G5;
{ _Unit268.TXGameManager mouse-button press: remembers the shift state; unless an editing or
  dragging mode owns the mouse, a press on the mini map is turned into a map click at the mapped
  world position, any other press goes to the game GUI (and stops when a GUI control took it);
  otherwise the captured GUI control gets the press. Then the middle-button scroll, selection
  and order handlers of the game manager run. }
interface
uses Classes;
type
  TVector4f = array[0..3] of Single;
  TMouseButton = (mbLeft, mbRight, mbMiddle);   { Controls.TMouseButton }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure dep_00890850; virtual;  { slot 30h }
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure dep_00890854; virtual;  { slot 34h }
  end;
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FFields30: array[$30..$63] of Byte;
    FShowing: Boolean;
    FFields65: array[$65..$9F] of Byte;
  public
    procedure dep_004CC3A4; virtual;  { slot 38h }
    procedure dep_004CC3B0; virtual;  { slot 3Ch }
    procedure dep_004C99A8; virtual;  { slot 40h }
    procedure dep_004CAB0C; virtual;  { slot 44h }
    procedure dep_004C99EC; virtual;  { slot 48h }
    procedure dep_004C9928; virtual;  { slot 4Ch }
    procedure dep_004CA590; virtual;  { slot 50h }
    procedure dep_004CA690; virtual;  { slot 54h }
    procedure dep_004CA6AC; virtual;  { slot 58h }
    procedure dep_004CA740; virtual;  { slot 5Ch }
    procedure dep_004CA884; virtual;  { slot 60h }
    procedure dep_004CA8F4; virtual;  { slot 64h }
    procedure dep_004CA980; virtual;  { slot 68h }
    procedure dep_004C9EE4; virtual;  { slot 6Ch }
    procedure dep_004C9F04; virtual;  { slot 70h }
    procedure dep_004C9E8C; virtual;  { slot 74h }
    procedure dep_004C9A64; virtual;  { slot 78h }
    procedure dep_004CBBA0; virtual;  { slot 7Ch }
    procedure dep_004CBC20; virtual;  { slot 80h }
    procedure dep_004CB90C; virtual;  { slot 84h }
    procedure dep_004C99F0; virtual;  { slot 88h }
    procedure dep_004C99F4; virtual;  { slot 8Ch }
    procedure dep_004C9A0C; virtual;  { slot 90h }
    procedure dep_004CBD30; virtual;  { slot 94h }
    procedure dep_004CBF58; virtual;  { slot 98h }
    procedure dep_004CBFB4; virtual;  { slot 9Ch }
    procedure dep_004CB85C; virtual;  { slot A0h }
    procedure dep_004CB948; virtual;  { slot A4h }
    procedure dep_004CB8DC; virtual;  { slot A8h }
    procedure dep_004CC514; virtual;  { slot ACh }
  end;
  TOSWBaseGui = class(TOSWBaseSceneObject)
  private
    FFieldsA0: array[$A0..$113] of Byte;
  public
    procedure dep_008687C0; virtual;  { slot B0h }
    procedure dep_008687C8; virtual;  { slot B4h }
    procedure dep_008691C0; virtual;  { slot B8h }
    procedure dep_00869258; virtual;  { slot BCh }
    procedure dep_0086925C; virtual;  { slot C0h }
    procedure dep_00869260; virtual;  { slot C4h }
    procedure dep_00869254; virtual;  { slot C8h }
    procedure dep_008688B8; virtual;  { slot CCh }
    procedure dep_00868D54; virtual;  { slot D0h }
    procedure dep_008689D0; virtual;  { slot D4h }
    procedure dep_00868E68; virtual;  { slot D8h }
    procedure dep_00868580; virtual;  { slot DCh }
    procedure dep_00868674; virtual;  { slot E0h }
    procedure dep_00869ACC; virtual;  { slot E4h }
  end;
  TOSWBaseGuiControl = class(TOSWBaseGui)
  private
    FFields114: array[$114..$187] of Byte;
  public
    procedure dep_00869F38; virtual;  { slot E8h }
    procedure dep_0086A018; virtual;  { slot ECh }
    procedure dep_00869FE8; virtual;  { slot F0h }
    procedure dep_00869F6C; virtual;  { slot F4h }
    procedure dep_00869FBC; virtual;  { slot F8h }
    procedure dep_00869EF0; virtual;  { slot FCh }
    procedure dep_00869EA0; virtual;  { slot 100h }
    procedure dep_00869EC8; virtual;  { slot 104h }
    procedure dep_00869F10; virtual;  { slot 108h }
    procedure dep_0086A124; virtual;  { slot 10Ch }
    procedure dep_0086A18C; virtual;  { slot 110h }
    procedure dep_0086A1AC; virtual;  { slot 114h }
    procedure dep_00869E9C; virtual;  { slot 118h }
    procedure dep_0086A67C; virtual;  { slot 11Ch }
    procedure dep_0086AA7C; virtual;  { slot 120h }
    procedure MouseDown(Button: Integer; Shift: TShiftState; X, Y: Integer); virtual;  { slot 124h }
    procedure dep_0086A0AC; virtual;  { slot 128h }
    procedure dep_0086A07C; virtual;  { slot 12Ch }
    procedure dep_0086A04C; virtual;  { slot 130h }
    procedure dep_0086A0D0; virtual;  { slot 134h }
  end;
  { XMiniMap.TXMiniMap: screen to map coordinates }
  TXMiniMap = class(TObject)
  public
    function dep_00776040(X: Integer): Single;
    function dep_00776118(Y: Integer): Single;
  end;
  { XGui.TXBaseControl: the game GUI root }
  TXBaseControl = class(TOSWBaseGuiControl)
  private
    FFields188: array[$188..$2AB] of Byte;
    FCapture: TOSWBaseGuiControl;
    FFields2B0: array[$2B0..$2BB] of Byte;
    FMiniMap: TXMiniMap;
  public
    function dep_0076C7F0(X, Y: Integer): Boolean;   { point on the mini map }
    procedure dep_0076CD04(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    function dep_0076FE78: TObject;                  { control under the mouse }
    procedure dep_0076D08C;
  end;
  { XProject.TXProject: cursor state read here }
  TXProject = class(TComponent)
  private
    FFields30: array[$30..$8B] of Byte;
    FScrollX: Integer;
    FScrollY: Integer;
    FMouseX: Integer;
    FMouseY: Integer;
    FFields9C: array[$9C..$C3] of Byte;
    FCursorWorld: TVector4f;
  end;
  TXGameManager = class(TObject)
  private
    FProject: TXProject;
    FFlags: set of 0..15;
    FFieldsA: array[$A..$113] of Byte;
    FShift: TShiftState;
    FScrollMode: Byte;
    FScrollEnabled: Boolean;
    FFields117: array[$117..$11A] of Byte;
    FEditing: Boolean;
    FFields11C: array[$11C..$128] of Byte;
    FMode: Byte;
    function dep_007406D0: TXBaseControl;                     { GetGuiBaseControl }
    function dep_007415A0(Flag: Byte): Boolean;               { Flag in FFlags }
    procedure dep_00741510(X, Y: Single);
    function dep_00742094: Boolean;
    procedure dep_0074209C(const P: TVector4f; X, Y: Integer);
    function dep_0074148C: Boolean;
    procedure dep_007414D4(const P: TVector4f);
    function dep_007413D0: Boolean;
    procedure dep_00741438;
  public
    procedure MouseDown(Button: Integer; Shift: TShiftState; X, Y: Integer);
  end;
function dep_004A6A5C(V: Single): Integer;
implementation
procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
procedure TOSWBaseGui.dep_008687C0; begin end;
procedure TOSWBaseGui.dep_008687C8; begin end;
procedure TOSWBaseGui.dep_008691C0; begin end;
procedure TOSWBaseGui.dep_00869258; begin end;
procedure TOSWBaseGui.dep_0086925C; begin end;
procedure TOSWBaseGui.dep_00869260; begin end;
procedure TOSWBaseGui.dep_00869254; begin end;
procedure TOSWBaseGui.dep_008688B8; begin end;
procedure TOSWBaseGui.dep_00868D54; begin end;
procedure TOSWBaseGui.dep_008689D0; begin end;
procedure TOSWBaseGui.dep_00868E68; begin end;
procedure TOSWBaseGui.dep_00868580; begin end;
procedure TOSWBaseGui.dep_00868674; begin end;
procedure TOSWBaseGui.dep_00869ACC; begin end;
procedure TOSWBaseGuiControl.dep_00869F38; begin end;
procedure TOSWBaseGuiControl.dep_0086A018; begin end;
procedure TOSWBaseGuiControl.dep_00869FE8; begin end;
procedure TOSWBaseGuiControl.dep_00869F6C; begin end;
procedure TOSWBaseGuiControl.dep_00869FBC; begin end;
procedure TOSWBaseGuiControl.dep_00869EF0; begin end;
procedure TOSWBaseGuiControl.dep_00869EA0; begin end;
procedure TOSWBaseGuiControl.dep_00869EC8; begin end;
procedure TOSWBaseGuiControl.dep_00869F10; begin end;
procedure TOSWBaseGuiControl.dep_0086A124; begin end;
procedure TOSWBaseGuiControl.dep_0086A18C; begin end;
procedure TOSWBaseGuiControl.dep_0086A1AC; begin end;
procedure TOSWBaseGuiControl.dep_00869E9C; begin end;
procedure TOSWBaseGuiControl.dep_0086A67C; begin end;
procedure TOSWBaseGuiControl.dep_0086AA7C; begin end;
procedure TOSWBaseGuiControl.MouseDown(Button: Integer; Shift: TShiftState; X, Y: Integer); begin end;
procedure TOSWBaseGuiControl.dep_0086A0AC; begin end;
procedure TOSWBaseGuiControl.dep_0086A07C; begin end;
procedure TOSWBaseGuiControl.dep_0086A04C; begin end;
procedure TOSWBaseGuiControl.dep_0086A0D0; begin end;
function TXMiniMap.dep_00776040(X: Integer): Single; begin Result := X; end;
function TXMiniMap.dep_00776118(Y: Integer): Single; begin Result := Y; end;
function TXBaseControl.dep_0076C7F0(X, Y: Integer): Boolean; begin Result := False; end;
procedure TXBaseControl.dep_0076CD04(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); begin end;
function TXBaseControl.dep_0076FE78: TObject; begin Result := nil; end;
procedure TXBaseControl.dep_0076D08C; begin end;
function TXGameManager.dep_007406D0: TXBaseControl; begin Result := nil; end;
function TXGameManager.dep_007415A0(Flag: Byte): Boolean; begin Result := Flag in FFlags; end;
procedure TXGameManager.dep_00741510(X, Y: Single); begin end;
function TXGameManager.dep_00742094: Boolean; begin Result := False; end;
procedure TXGameManager.dep_0074209C(const P: TVector4f; X, Y: Integer); begin end;
function TXGameManager.dep_0074148C: Boolean; begin Result := False; end;
procedure TXGameManager.dep_007414D4(const P: TVector4f); begin end;
function TXGameManager.dep_007413D0: Boolean; begin Result := False; end;
procedure TXGameManager.dep_00741438; begin end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
procedure TXGameManager.MouseDown(Button: Integer; Shift: TShiftState; X, Y: Integer);
var
  MapButton: TMouseButton;
begin
  FShift := Shift;
  if not ((FEditing and dep_007415A0(3)) or dep_007415A0(2) or dep_007415A0(1)) then
  begin
    if FMode = 2 then
    begin
      if dep_007406D0.dep_0076C7F0(X, Y) then
        if [ssLeft, ssRight, ssMiddle] * Shift <> [] then
        begin
          if ssLeft in Shift then
            MapButton := mbLeft
          else if ssRight in Shift then
            MapButton := mbRight
          else
            MapButton := mbMiddle;
          dep_007406D0.dep_0076CD04(nil, MapButton, Shift,
            dep_004A6A5C(dep_007406D0.FMiniMap.dep_00776040(X)),
            dep_004A6A5C(dep_007406D0.FMiniMap.dep_00776118(Y)));
        end;
      Exit;
    end
    else
    begin
      dep_007406D0.MouseDown(Button, Shift, X, Y);
      if dep_007406D0.dep_0076FE78 <> nil then
        Exit;
    end;
  end
  else
  begin
    if dep_007406D0.FCapture <> nil then
      if dep_007406D0.FCapture.FShowing then
        dep_007406D0.FCapture.MouseDown(Button, Shift, X, Y);
    dep_007406D0.dep_0076D08C;
  end;
  if ssMiddle in Shift then
    if (FScrollMode = 1) and FScrollEnabled then
      dep_00741510(FProject.FScrollX, FProject.FScrollY);
  if dep_00742094 then
    dep_0074209C(FProject.FCursorWorld, FProject.FMouseX, FProject.FMouseY);
  if dep_0074148C then
    dep_007414D4(FProject.FCursorWorld);
  if dep_007413D0 then
    dep_00741438;
end;
end.
