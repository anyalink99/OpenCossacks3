unit XManager;
{$I oc3.inc}

{ Edit and game (input/command) managers of the project. Field layout from port\decl\XManager.pas (TXGameManager)
  and the disassembly of decomp\game-g\cossacks.exe (raw +$xx fields named by their 32-bit offset).
  Raw "FFieldXXXX" names are the native byte offsets. }

interface

uses Classes, Types, Controls, OSWMisc, OSWPersistentClasses, OSWVectorTypes, OSWScene, XCmd, XPicked,
  XStretchBrush, XGameObject, XGui, XTerrain, XTerrainData, XEditorBrushes;

type
  TXManagerVector2 = array[0..1] of Single;   { X, Z pair passed by address (0x7414A8, 0x7414D4, 0x74209C) }
  PXManagerVector2 = ^TXManagerVector2;

  { 20 bytes copied as a block (0x73EE34 -> +C0, 0x73EF78 -> +150); reset by 0x73D864 field by field }
  TXEditRecord20 = packed record
    Desc: TXTerrainTileDesc;   { 00..0A (W0, W2, W4, B6..B10) }
    Pad: Byte;                 { 0B }
    A, B: LongInt;             { 0C, 10 }
  end;

  { 20 bytes copied as a block (0x73EF78 -> +150; source +1B8): passed to TXTerrain.Sub_0080EE48 as
    (B1, B0, .., C, ..); C[3] (+1C8) is read as the brush strength by 0x73DC30 }
  TXEditPaintRecord = packed record
    B0, B1: Byte;              { 00, 01 }
    Pad: Word;                 { 02 }
    C: TVector;                { 04..13 }
  end;

  { +1D8: called as (Data, Sender = the edit manager, 2) }
  TXEditManagerEvent = procedure(Sender: TObject; A: Byte) of object;

  TXEditManager = class(TObject)
  public { t5: FField0164 read by XDScriptGameObject }
    FProject: TObject;                           { 04 TXProject }
    FField0008: LongWord;                        { 08 pending command bits 0..31 }
    FMode: Byte;                                 { 0C edit mode (0x73E6C0) }
    FX1, FY1, FX2, FY2: Integer;                 { 10..1C screen rectangle (0x73EA80/0x73EABC) }
    FField0020: TAffineVector;                   { 20 }
    FField002C: TAffineVector;                   { 2C }
    FField0038: TAffineVector;                   { 38 cursor point of the first corner }
    FField0044: TAffineVector;                   { 44 cursor point of the second corner }
    FField0050: Byte;                            { 50 selection state }
    FField0054: TAffineVector;                   { 54 camera target X, [1] = elastic distance (+58), Z }
    FField0060: Single;                          { 60 }
    FField0064: Single;                          { 64 }
    FField0068: Single;                          { 68 }
    FField006C: AnsiString;                      { 6C base name }
    FField0070: AnsiString;                      { 70 race name }
    FField0074: TAffineVector;                   { 74 placement point }
    FField0080: array[0..6] of Integer;          { 80..98 creation arguments }
    FField009C: TObject;                         { 9C TXPlayer }
    FField00A0: Single;                          { A0 }
    FField00A4: Single;                          { A4 }
    FField00A8: TVector;                         { A8 }
    FField00B8: Single;                          { B8 mouse ray X (0x73EE34) }
    FField00BC: Single;                          { BC mouse ray Z (0x73EE34) }
    FField00C0: TMapTerrainPaint;                { C0 f5: the paint settings handed to TXTerrain 0x80EF04 }
    FField00D4: Byte;                            { D4 }
    FField00D5: Byte;                            { D5 }
    FField00D6: array[0..1] of Byte;             { D6..D7 }
    FField00D8: Byte;                            { D8 }
    FField00DC: LongInt;                         { DC }
    FField00E0: LongInt;                         { E0 }
    FField00E4: Byte;                            { E4 }
    FField00E8: LongInt;                         { E8 }
    FField00EC: Single;                          { EC brush strength (0x73EE94) }
    FField00F0: Byte;                            { F0 }
    FField00F4: Single;                          { F4 world X (0x73EEEC) }
    FField00F8: Single;                          { F8 world Z (0x73EEEC) }
    FField00FC: Integer;                         { FC }
    FField0100: Single;                          { 100 }
    FField0104: Byte;                            { 104 }
    FField0108: Single;                          { 108 world X (0x73EF30) }
    FField010C: Single;                          { 10C world Z (0x73EF30) }
    FField0110: Single;                          { 110 mask brush radius (0x73EF30) }
    FField0114: Byte;                            { 114 }
    FField0115: Byte;                            { 115 }
    FField0116: array[0..1] of Byte;             { 116..117 }
    FField0118: Single;                          { 118 decal X (0x73DC30 mode 5) }
    FField011C: Single;                          { 11C decal Z }
    FField0120: AnsiString;                      { 120 decal name }
    FField0124: LongInt;                         { 124 }
    FField0128: LongInt;                         { 128 }
    FField012C: LongInt;                         { 12C }
    FField0130: Single;                          { 130 pattern X (0x73DC30 mode 9) }
    FField0134: Single;                          { 134 pattern Z }
    FField0138: AnsiString;                      { 138 pattern name }
    FField013C: Single;                          { 13C mouse ray X (0x73EF78) }
    FField0140: Single;                          { 140 mouse ray Z (0x73EF78) }
    FField0144: LongInt;                         { 144 }
    FField0148: Byte;                            { 148 }
    FField014C: Single;                          { 14C strength (0x73EF78) }
    FField0150: TXEditPaintRecord;               { 150 }
    FField0164: TXPickedObjects;                 { 164 class 0x75DC9C }
    FField0168: TVector;                         { 168 cursor point (ray X, 0, -ray Z) }
    FField0178: TVector;                         { 178 last placement point (mode 4) }
    FField0188: Byte;                            { 188 }
    FField0189: Byte;                            { 189 }
    FField018A: Byte;                            { 18A }
    FField018B: Byte;                            { 18B }
    FField018C: TXEditRecord20;                  { 18C tile brush (+195 = Desc.B9, +196 = Desc.B10) }
    FField01A0: Byte;                            { 1A0 height tool }
    FField01A1: array[0..2] of Byte;             { 1A1..1A3 }
    FField01A4: AnsiString;                      { 1A4 decal name for mode 5 }
    FField01A8: LongInt;                         { 1A8 }
    FField01AC: LongInt;                         { 1AC }
    FField01B0: LongInt;                         { 1B0 }
    FField01B4: AnsiString;                      { 1B4 pattern name for mode 9 }
    FField01B8: TXEditPaintRecord;               { 1B8 paint brush (+1B9 enabled, +1C8 strength) }
    FField01CC: Single;                          { 1CC }
    FField01D0: Byte;                            { 1D0 world-cell tool }
    FField01D1: Byte;                            { 1D1 pattern-mask tool }
    FField01D2: Byte;                            { 1D2 }
    FField01D3: Byte;                            { 1D3 }
    FField01D4: array[0..3] of Byte;             { 1D4..1D7 }
    FOnPicked: TXEditManagerEvent;               { 1D8 }
    FField01E0: Integer;                         { 1E0 number of objects to place }
    FField01E4: Single;                          { 1E4 placement radius }
    FField01E8: TNotifyEvent;                    { 1E8 called by 0x73C330 when a mode-8 selection ends }
    FField01F0: TXEditorBrushHit;                { 1F0 copy of the editor brush hit (0x31 dwords) }
    FField02B4: Integer;                         { 2B4 drag start X }
    FField02B8: Integer;                         { 2B8 drag start Y }
    FField02BC: Integer;                         { 2BC drag X }
    FField02C0: Integer;                         { 2C0 drag Y }
    FField02C4: TAffineVector;                   { 2C4 drag start ray }
    FField02D0: TAffineVector;                   { 2D0 drag ray }
    FField02DC: Byte;                            { 2DC drag state 0..3 }
    FField02DD: array[0..2] of Byte;             { 2DD..2DF }
    FField02E0: TAffineVector;                   { 2E0 hit centre - hit point }
    FField02EC: TPersistentObjectList;           { 2EC }
  public
    constructor Create(AProject: TObject);                                     { 0x73C290 }
    destructor Destroy; override;                                              { 0x73C2E8 }
    function Sub_0073C328: Boolean;                                            { mouse navigation mode }
    procedure Sub_0073C330(Sender: TObject; const DeltaTime, NewTime: Double); { progress }
    procedure Sub_0073D864;                                                    { reset }
    procedure Sub_0073DA98;
    procedure Sub_0073DAB8;
    procedure Sub_0073DBDC(N: Byte);                                           { include command bit }
    procedure Sub_0073DBF4(N: Byte);                                           { exclude command bit }
    procedure Sub_0073DC0C;                                                    { clear command bits }
    function Sub_0073DC1C(N: Byte): Boolean;                                   { command bit set }
    procedure Sub_0073DC30(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0073E7BC(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0073E7D4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0073E7EC(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_0073E804(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Sub_0073E80C(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Sub_0073E814(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_0073E82C(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);
    procedure Sub_0073E674;
    procedure Sub_0073E6C0(Value: Byte);
    function Sub_0073E6C4: TObject;                                            { the editor brush (TXEditorBrush) }
    procedure Sub_0073E750;
    procedure Sub_0073E8C0(var Value: Single; X, Y: Single);                   { height callback }
    procedure Sub_0073E8E4;
    procedure Sub_0073E954;
    function Sub_0073EA00: TXTerrain;
    function Sub_0073EA14: TObject;                                            { the map world }
    function Sub_0073EA20: TOSWBaseSceneObject;                                { pattern mask }
    function Sub_0073EA34: TOSWBaseSceneObject;                                { selection brush }
    function Sub_0073EA48: TObject;                                            { render tree }
    function Sub_0073EA54: TObject;                                            { camera list }
    function Sub_0073EA68: Byte;
    procedure Sub_0073EA6C(Value: Byte);
    procedure Sub_0073EA80;
    procedure Sub_0073EABC;
    procedure Sub_0073EAF8(const V: TAffineVector);
    procedure Sub_0073EB28(A: Single);
    procedure Sub_0073EB50(A: Single);
    procedure Sub_0073EB6C(A, B: Single);
    procedure Sub_0073EB8C;
    procedure Sub_0073ECE0;
    procedure Sub_0073EDBC;
    procedure Sub_0073EE34(const R: TXEditRecord20; AD4: Byte; AB8, ABC: Single; AD5: Byte);
    procedure Sub_0073EE94(AD8: Byte; ADC, AE0: LongInt; AE4: Byte; AE8: LongInt; AEC: Single; AF0: Byte);
    procedure Sub_0073EEEC(AFC: Integer; A104: Byte; AF4, AF8: Single; A100: Single);
    procedure Sub_0073EF30(A114, A115: Byte; A108, A10C, A110: Single);
    procedure Sub_0073EF78(const R: TXEditPaintRecord; A148: Byte; A13C, A140: Single; A144: LongInt; A14C: Single);
    property Field164: TXPickedObjects read FField0164;
    property FPickedObjects: TXPickedObjects read FField0164;
  end;

  TXGameManager = class(TObject)
  public
    FProject: TObject; { 04 TXProject }
    FField0590: Word; { 08 pending command bits 0..15 }
    FField000C: Integer; { 0C }
    FField0010: Integer; { 10 }
    FField0014: Integer; { 14 }
    FField0018: Integer; { 18 }
    FField001C: TAffineVector; { 1C }
    FField0028: TAffineVector; { 28 }
    FField0034: array[0..5] of Integer; { 34 }
    FField004C: Byte; { 4C selection-brush state }
    FField0050: array[0..9] of Integer; { 50 }
    FField0078: TAffineVector; { 78 }
    FField0084: TAffineVector; { 84 }
    FField0090: Byte; { 90 arrow-brush state }
    FField0094: Integer; { 94 }
    FField0098: Integer; { 98 }
    FField009C: Integer; { 9C }
    FField00A0: Integer; { A0 }
    FField00A4: TAffineVector; { A4 }
    FField00B0: TAffineVector; { B0 }
    FField00BC: TAffineVector; { BC }
    FField00C8: TAffineVector; { C8 }
    FField00D4: Byte; { D4 stretch-brush state }
    FField0261: TAffineVector; { D8 }
    FField0258: Single; { E4 }
    FField0259: Single; { E8 }
    FField0260: Single; { EC }
    FPickedObjects: TXPickedGameObjects; { F0 }
    FCommands: TXCmds; { F4 }
    FActiveCommand: TXCmd; { F8 }
    FField0175: TObject; { FC }
    FCommandTarget: TOSWCoordinates; { 100 }
    FCommandMode: Byte; { 104 }
    FPlayer: TObject; { 108 TXPlayer }
    FField010C: Single; { 10C camera wheel step }
    FField0110: Single; { 110 camera speed factor }
    FField0487: TShiftState; { 114 }
    FCameraControlMode: Byte; { 115 }
    FField0180: Boolean; { 116 }
    FField0179: Boolean; { 117 }
    FField0830: Boolean; { 118 }
    FField0600: Byte; { 119 }
    FField0101: Boolean; { 11A }
    FRestrictSelection: Boolean; { 11B }
    FField0756: Boolean; { 11C }
    FField0829: TXFormationLogicBase; { 120 }
    FField0759: Integer; { 124 }
    FSelectionChanged: Boolean; { 128 }
    FMouseState: Byte; { 129 }
    FField0758: TPersistentObjectList; { 12C }
    FField0827: TXStretchGroupCollection; { 130 }
    FField0836: Boolean; { 134 }
    FField0599: Boolean; { 135 }
    FField1011: Boolean; { 136 }
    FField0831: Boolean; { 137 }
    FField0835: TAffineVector; { 138 }
    FField0832: TAffineVector; { 144 }
    FStretchGameObject: TXGameObject; { 150 }
    FField0833: TAffineVector; { 154 }
    FStretchBrushLocked: Boolean; { 160 }
    FField0839: TAffineVector; { 164 }
    FField0837: TAffineVector; { 170 }
    FStretchBrushLockedOffset: Single; { 17C }
    FField0838: TAffineVector; { 180 }
    FField0834: TPersistentObjectList; { 18C }
    FField0762: Boolean; { 190 }
    constructor Create(AProject: TObject);                                     { 0x740950 }
    destructor Destroy; override;                                              { 0x740A48 }
    function GetGuiBaseControl: TXBaseControl;                                 { 0x7406D0 }
    function GetTerrain: TObject;                                              { 0x7406DC render tree +B4 }
    function GetSelectionBrush: TObject;                                       { 0x740700 render tree +C8 }
    function GetArrowBrush: TObject;                                           { 0x740724 render tree +F0 }
    function GetRenderTree: TObject;                                           { 0x740748 }
    function GetCameraList: TObject;                                           { 0x740754 render tree +BC }
    procedure SetGUIGameCursor(Value: Byte);                                   { 0x740768 }
    procedure SetGUICommand(Value: TXCmd);                                     { 0x740770 }
    procedure SetGUICommandTargetPosition(const Value: TVector);               { 0x74085C }
    function GetPlayers: TObject;                                              { 0x740868 }
    procedure SetPlayer(Value: TObject);                                       { 0x740878 }
    procedure SetDirectPlayer(Value: TObject);                                 { 0x7408E4 }
    function GetGroups: TObject;                                               { 0x74093C }
    procedure Sub_0073EFCC(var Value: Single; X, Y: Single);                   { height callback of the brushes }
    procedure Sub_0073EFF0;
    procedure Sub_0073F45C;
    procedure Sub_0073F868;
    function Sub_0073FA38(AList: TPersistentObjectList; const AFrom, ATo: TAffineVector; var AObject: TObject;
      var AHit: TAffineVector): Boolean; overload;                              { ray pick (nested 0x73F8F8) }
    function Sub_0073FA38(AList: PtrInt; const AFrom, ATo: TAffineVector; var AObject: TObject;
      var AHit: TAffineVector): Boolean; overload;                              { AList = 0 (nil) callers }
    procedure Sub_0073FC60(AGroups: TXStretchGroupCollection);
    procedure Sub_0073FD54;
    procedure Sub_00740AB8(Sender: TObject; const DeltaTime, NewTime: Double); { progress }
    procedure Sub_00741258;                                                    { reset }
    function Sub_007413D0: Byte;
    procedure Sub_007413D4(Value: Byte);
    procedure Sub_007413E8;
    procedure Sub_00741438;
    function Sub_0074148C: Byte;
    procedure Sub_00741494(Value: Byte);
    procedure Sub_007414A8(const P: TXManagerVector2);
    procedure Sub_007414D4(const P: TXManagerVector2);
    procedure Sub_007414F0(A: Single);
    procedure Sub_00741510(A, B: Single);
    procedure Sub_00741538(N: Byte);                                           { include command bit }
    procedure Sub_0074155C(N: Byte);                                           { exclude command bit }
    procedure Sub_00741574;
    function Sub_007415A0(N: Byte): Boolean;                                   { command bit set }
    procedure Sub_007415B4(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Sub_007417E4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0074191C(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_00741B50(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);
    procedure Sub_00741BE8(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_00741C00(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_00741C18(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Sub_00741C54(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Sub_00741C90;
    procedure Sub_00742010(A: TObject);
    procedure Sub_00742054(Node: TObject);                                     { load }
    procedure Sub_0074206C(Node: TObject);                                     { save }
    function GetStretchBrush: TXStretchBrush;                                  { 0x742070 render tree +138 }
    function Sub_00742094: Byte;
    procedure Sub_0074209C(const P: TXManagerVector2; A, B: Integer);
    procedure Sub_007420D8(const P: TXManagerVector2; X, Y: Integer);           { P unused (as native) }
    procedure Sub_007422B8(Value: Byte);
    procedure Sub_007422CC;
    procedure Sub_007422D0;
    function Sub_007424B8: Boolean;                                            { GetIsMouseNavigationMode }
    procedure SetCameraControlMode(Value: Byte);                               { 0x7424C0 }
    procedure SetFormationSLogic(Value: TXFormationLogicBase);                 { 0x7424FC }
    procedure Sub_00742518(Value: Byte);                                       { begin the selection rectangle (mode) }
    procedure Sub_007425E0;                                                    { begin update }
    procedure Sub_00742600;                                                    { end update }
    procedure Sub_00742628(Clear: Boolean);
    procedure Sub_00742674;
    procedure Sub_00742688;
    procedure Sub_00742890(Clear: Boolean);
    procedure Sub_00742918;
    procedure SetUseTargetBrush(Value: Boolean);                               { 0x742A2C }
    function Sub_00742A48: Boolean;
    procedure Sub_00742AA0(Value: Single);
    procedure Sub_00742AB0(Value: Single);
    function GetIsMouseNavigationMode: Boolean;
    property F130: TXStretchGroupCollection read FField0827;
    property FField108: TObject read FPlayer;
  end;

{ standalone form used by the script layer (XDScriptProject 0x6AE538) }
procedure Sub_00742518(GM: TXGameManager; Value: Byte);
procedure Sub_00742688(GM: TXGameManager);   { used by XDScriptProject 0x6AE4F8 }
procedure Sub_00741C90(GM: TXGameManager);

implementation

uses D7Compare, OSWGeometry, OSWGui, XProject, XPlayer, XRenderer, XCamera, XSelectionBrush, GameUnit214,
  XArrowBrush, GameUnit245, XButton, XSpacePartition, XViewer, XViewFrustum, XGroup, XMath, XMiniMap, XCursor,
  XGuiLayer, XWallConstructor, XPatternMask, XDecal, XResource, XPattern, XHorizonRender, XWorld, XMap,
  OC3Random;

procedure Sub_00742518(GM: TXGameManager; Value: Byte);
begin
  GM.Sub_00742518(Value);
end;

procedure Sub_00742688(GM: TXGameManager);
begin
  GM.Sub_00742688;
end;

procedure Sub_00741C90(GM: TXGameManager);
begin
  GM.Sub_00741C90;
end;

{ TXEditManager }

constructor TXEditManager.Create(AProject: TObject);
begin
  inherited Create;
  FProject := AProject;
  FField0164 := TXPickedObjects.Create(FProject);
  Sub_0073D864;
end;

destructor TXEditManager.Destroy;
begin
  FField0164.Free;
  FField02EC.Sub_0089E1B4;
  inherited Destroy;
end;

function TXEditManager.Sub_0073C328: Boolean;
begin
  Result := Sub_0073DC1C(6);
end;

{ x87 product S * S kept in extended precision, as compared by the original (fld; fmul; fcompp) }
function ExtSqr(const S: Single): Extended;
begin
  Result := S;
  Result := Result * S;
end;

procedure TXEditManager.Sub_0073C330(Sender: TObject; const DeltaTime, NewTime: Double);
var
  Pl40, Pl50, Pl60, Pl70: THmgPlane;
  V7C, V88, V30, V94, VA0, V24: TAffineVector;
  S10, S14: Single;
  PP: TXPatternPoint;
  PC: TPoint;
  I, J: Integer;
  O: TXDecal;
  E: TXPlayer;
  S: TXPattern;
  P: TXProject;
begin
  P := TXProject(FProject);
  if Sub_0073DC1C(1) then
  begin
    { drag of the editor brush gizmo }
    if FField02DC = 1 then
    begin
      FField02DC := 2;
      TXEditorBrush(Sub_0073E6C4).Sub_00744A0C(FField01F0);
    end;
    if FField02DC = 2 then
    begin
      Pl50 := Sub_004A572C(FField01F0.Center, FField01F0.AxisB);
      Pl60 := Sub_004A572C(FField01F0.Center, FField01F0.AxisC);
      Pl70 := Sub_004A572C(FField01F0.Center, FField01F0.AxisD);
      V7C := Sub_004A215C(P.GetCamera.Sub_004CA428);
      V88 := Sub_00510528(V7C, FField02D0);
      if FField01F0.Mode = 2 then
      begin
        { rotate }
        if FField01F0.Axes = 1 then
        begin
          if Sub_004A7C6C(V7C, V88, Pl50, @V30) = 1 then
          begin
            V94 := Sub_00510528(V30, FField01F0.Center);
            VA0 := Sub_004A3308(FField02E0);
            S14 := Sub_004A67B8(Sub_004A3528(V94, VA0));
            if Sub_004A29D0(Sub_004A2A60(V94, VA0), FField01F0.AxisB) < 0 then
              S14 := OSWGeometry.cPI * 2.0 - S14;
            TXEditorBrush(Sub_0073E6C4).Sub_00744BFC(FField01F0, FField01F0.AxisB, S14);
          end;
        end
        else if FField01F0.Axes = 2 then
        begin
          if Sub_004A7C6C(V7C, V88, Pl60, @V30) = 1 then
          begin
            V94 := Sub_00510528(V30, FField01F0.Center);
            VA0 := Sub_004A3308(FField02E0);
            S14 := Sub_004A67B8(Sub_004A3528(V94, VA0));
            if Sub_004A29D0(Sub_004A2A60(V94, VA0), FField01F0.AxisC) < 0 then
              S14 := OSWGeometry.cPI * 2.0 - S14;
            TXEditorBrush(Sub_0073E6C4).Sub_00744BFC(FField01F0, FField01F0.AxisC, S14);
          end;
        end
        else if FField01F0.Axes = 4 then
        begin
          if Sub_004A7C6C(V7C, V88, Pl70, @V30) = 1 then
          begin
            V94 := Sub_00510528(V30, FField01F0.Center);
            VA0 := Sub_004A3308(FField02E0);
            S14 := Sub_004A67B8(Sub_004A3528(V94, VA0));
            if Sub_004A29D0(Sub_004A2A60(V94, VA0), FField01F0.AxisD) < 0 then
              S14 := OSWGeometry.cPI * 2.0 - S14;
            TXEditorBrush(Sub_0073E6C4).Sub_00744BFC(FField01F0, FField01F0.AxisD, S14);
          end;
        end;
      end
      else if FField01F0.Mode = 1 then
      begin
        { move }
        if FField01F0.Axes = 1 then
        begin
          if Abs(Sub_004A29D0(FField01F0.AxisC, V88)) > Abs(Sub_004A29D0(FField01F0.AxisD, V88)) then
            Pl40 := Sub_004A5784(FField02D0, V7C, Sub_004A2338(V7C, FField01F0.AxisD))
          else
            Pl40 := Sub_004A5784(FField02D0, V7C, Sub_004A2338(V7C, FField01F0.AxisC));
          Sub_004A7890(Pl60, Pl70, Pl40, V30);
          S10 := Sub_004A29D0(FField02E0, FField01F0.AxisB);
          TXEditorBrush(Sub_0073E6C4).Sub_00744B50(FField01F0,
            Sub_004A2338(V30, Sub_004A368C(FField01F0.AxisB, S10)));
        end
        else if FField01F0.Axes = 2 then
        begin
          if Abs(Sub_004A29D0(FField01F0.AxisB, V88)) > Abs(Sub_004A29D0(FField01F0.AxisD, V88)) then
            Pl40 := Sub_004A5784(FField02D0, V7C, Sub_004A2338(V7C, FField01F0.AxisD))
          else
            Pl40 := Sub_004A5784(FField02D0, V7C, Sub_004A2338(V7C, FField01F0.AxisB));
          Sub_004A7890(Pl50, Pl70, Pl40, V30);
          S10 := Sub_004A29D0(FField02E0, FField01F0.AxisC);
          TXEditorBrush(Sub_0073E6C4).Sub_00744B50(FField01F0,
            Sub_004A2338(V30, Sub_004A368C(FField01F0.AxisC, S10)));
        end
        else if FField01F0.Axes = 4 then
        begin
          if Abs(Sub_004A29D0(FField01F0.AxisC, V88)) > Abs(Sub_004A29D0(FField01F0.AxisB, V88)) then
            Pl40 := Sub_004A5784(FField02D0, V7C, Sub_004A2338(V7C, FField01F0.AxisB))
          else
            Pl40 := Sub_004A5784(FField02D0, V7C, Sub_004A2338(V7C, FField01F0.AxisC));
          Sub_004A7890(Pl50, Pl60, Pl40, V30);
          S10 := Sub_004A29D0(FField02E0, FField01F0.AxisD);
          TXEditorBrush(Sub_0073E6C4).Sub_00744B50(FField01F0,
            Sub_004A2338(V30, Sub_004A368C(FField01F0.AxisD, S10)));
        end
        else if FField01F0.Axes = 3 then
        begin
          if Sub_004A7C6C(V7C, V88, Pl70, @V30) = 1 then
            TXEditorBrush(Sub_0073E6C4).Sub_00744B50(FField01F0, Sub_004A2338(V30, FField02E0));
        end
        else if FField01F0.Axes = 5 then
        begin
          if Sub_004A7C6C(V7C, V88, Pl60, @V30) = 1 then
            TXEditorBrush(Sub_0073E6C4).Sub_00744B50(FField01F0, Sub_004A2338(V30, FField02E0));
        end
        else if FField01F0.Axes = 6 then
        begin
          if Sub_004A7C6C(V7C, V88, Pl50, @V30) = 1 then
            TXEditorBrush(Sub_0073E6C4).Sub_00744B50(FField01F0, Sub_004A2338(V30, FField02E0));
        end
        else if FField01F0.Axes = 7 then
          TXEditorBrush(Sub_0073E6C4).Sub_00744B50(FField01F0, Sub_004A2338(FField02D0, FField02E0));
      end;
    end
    else if FField02DC = 3 then
    begin
      FField02DC := 0;
      Sub_0073DBF4(1);
      Sub_0073E6C4;
      Sub_00744AF8;   { 0x744AF8(Brush, FField01F0): empty routine }
    end;
  end
  else if Sub_0073DC1C(8) then
  begin
    Sub_0073ECE0;
    Sub_0073DC0C;
  end
  else if Sub_0073DC1C(9) then
  begin
    Sub_0073EDBC;
    Sub_0073DC0C;
  end
  else if Sub_0073DC1C(2) then
  begin
    { selection rectangle }
    if FField0050 = 1 then
    begin
      TOSWBaseSceneObject(Sub_0073EA34).SetVisible(True);   { VMT +38 }
      TXSelectionBrush(Sub_0073EA34).FOnGetHeight := Sub_0073E8C0;
      Sub_0073E954;
      FField0050 := 2;
      Sub_0073E750;
    end
    else if FField0050 = 2 then
    begin
      Sub_0073E954;
      Sub_0073E8E4;
    end
    else if FField0050 = 3 then
    begin
      FField0050 := 0;
      Sub_0073E954;
      Sub_0073E8E4;
    end
    else if FField0050 = 0 then
    begin
      TOSWBaseSceneObject(Sub_0073EA34).SetVisible(False);
      Sub_0073DBF4(2);
      if FMode = 8 then
      begin
        if Assigned(FField01E8) then
          FField01E8(Self);
        Sub_0073E6C0(0);
      end
      else
      begin
        if Assigned(FOnPicked) then
          FOnPicked(Self, 3);
        Sub_0073E750;
      end;
      Sub_0073E674;
    end;
  end
  else if Sub_0073DC1C(12) then
  begin
    { move a decal }
    O := P.FMap.FDecalManager.Sub_0080C680(FField0120);
    if O <> nil then
    begin
      V24 := O.FPosition.Sub_00890D28;
      V24[0] := FField0118;
      V24[2] := FField011C;
      O.FPosition.Sub_00890D00(V24);
    end;
    Sub_0073DBF4(12);
  end
  else if Sub_0073DC1C(14) then
  begin
    { stand a pattern }
    E := P.FPlayers.Sub_0078F90C(P.FPatternPlayerName);
    if E = nil then
    begin
      E := P.FPlayers.Sub_0078FE38;
      E.FName := P.FPatternPlayerName;
      E.Sub_0078E444(0);
      E.FGlobalStateMachineEnabled := False;
      E.FGroupsEnabled := False;
    end;
    S := P.FResource.FPatternCollection.Sub_0075D11C(FField0138);
    if S <> nil then
    begin
      if FField0115 <> 0 then
        S.Sub_0075C31C(E, FField0130, FField0134, Sub_004A64E4(S.FRotationAngle), True)
      else
        S.Sub_0075C228(E, FField0130, FField0134, Sub_004A64E4(S.FRotationAngle), True);
      TXPatternMask(Sub_0073EA20).FieldAC := Sub_004A2144(Sub_004A6A5C(FField0130 - S.FWidth / 2.0), 0,
        -Sub_004A6A5C(FField0134 - S.FHeight / 2.0));
      TXPatternMask(Sub_0073EA20).FieldB8 := Sub_004A2144(TXPatternMask(Sub_0073EA20).FieldAC[0] + S.FWidth - 2.0, 0,
        TXPatternMask(Sub_0073EA20).FieldAC[2] - S.FHeight + 2.0);
    end;
    if P.GetRenderTree.FHorizonRender.FEnabled then
      P.GetRenderTree.FHorizonRender.Sub_00778268;
    Sub_0073DBF4(14);
  end
  else
  begin
    if Sub_0073DC1C(3) then
    begin
      P.GetCamera.Sub_007A5C58(FField0054[0]);
      P.GetCamera.Sub_007A5C98(FField0054[2]);
      Sub_0073DBF4(3);
    end;
    if Sub_0073DC1C(4) then
    begin
      P.GetCamera.Sub_007A5D0C(FField0054[1]);
      Sub_0073DBF4(4);
    end;
    if Sub_0073DC1C(5) then
    begin
      P.GetCamera.Sub_004CE7FC(FField0060);
      Sub_0073DBF4(5);
    end;
    if Sub_0073DC1C(6) then
    begin
      P.GetCamera.Sub_004CE6A4(-FField0068 * 0.5, FField0064 * 0.5);
      Sub_0073DBF4(6);
    end;
    if Sub_0073DC1C(7) then
    begin
      Sub_0073EB8C;
      Sub_0073DBF4(7);
    end;
    if Sub_0073DC1C(10) then
    begin
      if FField00D5 <> 0 then
      begin
        Sub_0073EA00.Sub_0080EF04(FField00C0, False, FField00B8, FField00BC);
        Sub_0073EA00.Sub_0080EF04(FField00C0, True, FField00B8, FField00BC);
      end
      else
        Sub_0073EA00.Sub_0080EF04(FField00C0, True, FField00B8, FField00BC);
      Sub_0073DBF4(10);
    end;
    if Sub_0073DC1C(16) then
    begin
      Sub_0073EA00.Sub_0080EE48(FField0150.B1, FField0150.B0, FField013C, FField0140, FField0150.C,
        Byte(FField0144), FField0148, FField014C);
      Sub_0073DBF4(16);
    end;
    if Sub_0073DC1C(11) then
    begin
      if FField00D8 = 2 then
        Sub_0073EA00.Sub_0080F5DC(FField00DC, FField00E0, Boolean(FField00E4), Byte(FField00E8), FField00EC)
      else if FField00D8 = 1 then
        Sub_0073EA00.Sub_0080F4A8(FField00DC, FField00E0, Boolean(FField00E4), Byte(FField00E8), FField00EC)
      else if FField00D8 = 3 then
        Sub_0073EA00.Sub_0080F848(FField00DC, FField00E0, Boolean(FField00E4), Byte(FField00E8))
      else if FField00D8 = 5 then
        Sub_0073EA00.Sub_0080F978(FField00DC, FField00E0, Boolean(FField00E4), Byte(FField00E8),
          FField00EC * 100.0)
      else if FField00D8 = 4 then
        Sub_0073EA00.Sub_0080F710(FField00DC, FField00E0, Boolean(FField00E4), Byte(FField00E8),
          Boolean(FField00F0));
      Sub_0073DBF4(11);
    end;
    if Sub_0073DC1C(15) then
    begin
      { pattern mask brush }
      V24[0] := FField0108;
      V24[1] := 0;
      V24[2] := FField010C;
      TXPatternMask(Sub_0073EA20).Sub_00765AF0(V24, PP);
      if FField01D1 = 1 then
      begin
        if FField0114 <> 0 then
        begin
          for I := -Sub_004A6A5C(FField0110) to Sub_004A6A5C(FField0110) do
            for J := -Sub_004A6A5C(FField0110) to Sub_004A6A5C(FField0110) do
              if I * I + J * J < ExtSqr(FField0110) then
                TXPatternMask(Sub_0073EA20).Sub_00764E04(PP.Y + I, PP.X + J, 1);
        end
        else
          for I := -Sub_004A6A5C(FField0110) to Sub_004A6A5C(FField0110) do
            for J := -Sub_004A6A5C(FField0110) to Sub_004A6A5C(FField0110) do
              TXPatternMask(Sub_0073EA20).Sub_00764E04(PP.Y + I, PP.X + J, 1);
      end
      else if FField01D1 = 2 then
      begin
        if FField0114 <> 0 then
        begin
          for I := -Sub_004A6A5C(FField0110) to Sub_004A6A5C(FField0110) do
            for J := -Sub_004A6A5C(FField0110) to Sub_004A6A5C(FField0110) do
              if I * I + J * J < ExtSqr(FField0110) then
                TXPatternMask(Sub_0073EA20).Sub_00764E04(PP.Y + I, PP.X + J, 0);
        end
        else
          for I := -Sub_004A6A5C(FField0110) to Sub_004A6A5C(FField0110) do
            for J := -Sub_004A6A5C(FField0110) to Sub_004A6A5C(FField0110) do
              TXPatternMask(Sub_0073EA20).Sub_00764E04(PP.Y + I, PP.X + J, 0);
      end
      else
        TXPatternMask(Sub_0073EA20).Sub_00764F38(V24[0], V24[2]);
      Sub_0073DBF4(15);
    end;
    if Sub_0073DC1C(13) then
    begin
      { world cell tag brush }
      V24[0] := FField00F4;
      V24[1] := 0;
      V24[2] := FField00F8;
      TXWorld(Sub_0073EA14).Sub_007D9374(V24, PC);
      if FField01D0 = 1 then
      begin
        if FField0104 <> 0 then
        begin
          for I := -Sub_004A6A5C(FField0100) to Sub_004A6A5C(FField0100) do
            for J := -Sub_004A6A5C(FField0100) to Sub_004A6A5C(FField0100) do
              if (PC.Y + I >= 0) and (TXWorld(Sub_0073EA14).FHeight > PC.Y + I) and (PC.X + J >= 0) and
                (TXWorld(Sub_0073EA14).FWidth > PC.X + J) and (I * I + J * J < ExtSqr(FField0100)) then
                TXWorld(Sub_0073EA14).Sub_007D77BC(PC.Y + I, PC.X + J, FField00FC);
        end
        else
          for I := -Sub_004A6A5C(FField0100) to Sub_004A6A5C(FField0100) do
            for J := -Sub_004A6A5C(FField0100) to Sub_004A6A5C(FField0100) do
              if (PC.Y + I >= 0) and (TXWorld(Sub_0073EA14).FHeight > PC.Y + I) and (PC.X + J >= 0) and
                (TXWorld(Sub_0073EA14).FWidth > PC.X + J) then
                TXWorld(Sub_0073EA14).Sub_007D77BC(PC.Y + I, PC.X + J, FField00FC);
      end
      else if FField01D0 = 2 then
      begin
        if FField0104 <> 0 then
        begin
          for I := -Sub_004A6A5C(FField0100) to Sub_004A6A5C(FField0100) do
            for J := -Sub_004A6A5C(FField0100) to Sub_004A6A5C(FField0100) do
              if (PC.Y + I >= 0) and (TXWorld(Sub_0073EA14).FHeight > PC.Y + I) and (PC.X + J >= 0) and
                (TXWorld(Sub_0073EA14).FWidth > PC.X + J) and (I * I + J * J < ExtSqr(FField0100)) then
                TXWorld(Sub_0073EA14).Sub_007D77BC(PC.Y + I, PC.X + J, 0);
        end
        else
          for I := -Sub_004A6A5C(FField0100) to Sub_004A6A5C(FField0100) do
            for J := -Sub_004A6A5C(FField0100) to Sub_004A6A5C(FField0100) do
              if (PC.Y + I >= 0) and (TXWorld(Sub_0073EA14).FHeight > PC.Y + I) and (PC.X + J >= 0) and
                (TXWorld(Sub_0073EA14).FWidth > PC.X + J) then
                TXWorld(Sub_0073EA14).Sub_007D77BC(PC.Y + I, PC.X + J, 0);
      end;
      Sub_0073DBF4(13);
    end;
  end;
end;

procedure TXEditManager.Sub_0073D864;
begin
  Sub_0073DC0C;
  FField01D3 := 0;   { typed constant byte 0x73DA94 }
  FX1 := 0;
  FY1 := 0;
  FX2 := 0;
  FY2 := 0;
  FField0020 := NullVector;
  FField002C := NullVector;
  FField0050 := 0;
  if Sub_0073EA34 <> nil then
    TXSelectionBrush(Sub_0073EA34).Sub_00511668;
  FField0054 := NullVector;
  FField0060 := 0;
  FField0064 := 0;
  FField0068 := 0;
  FField006C := '';
  FField0070 := '';
  Sub_004A21B4(FField0074, NullVector);
  FField0080[0] := 0;
  FField0080[1] := 0;
  FField0080[2] := 0;
  FField0080[3] := 0;
  FField0080[4] := 0;
  FField0080[5] := 0;
  FField0080[6] := 0;
  FField009C := nil;
  FField00B8 := 0;
  FField00BC := 0;
  FField00D4 := 1;
  FField00D5 := 1;
  FField00C0.Field0 := 0;
  FField00C0.Field2 := 0;
  FField00C0.Field4 := 0;
  FField00C0.Field6 := False;
  FField00C0.Field7 := 2;
  FField00C0.Field8 := 0;
  FField00C0.Field9 := 0;
  FField00C0.FieldA := False;
  PLongInt(@FField00C0.FieldC)^ := 0;   { the game stores integer zeros }
  PLongInt(@FField00C0.Field10)^ := 0;
  FField00D8 := 0;
  FField00DC := 0;
  FField00E0 := 0;
  FField00E4 := 0;
  FField00E8 := 0;
  FField00EC := 0;
  FField00F0 := 1;
  FField00F4 := 0;
  FField00F8 := 0;
  FField00FC := 99;
  FField0100 := 1.0;
  FField0104 := 1;
  FMode := 0;
  FField0188 := 1;
  FField0189 := 0;
  FField018A := 0;
  Sub_0082DFA0(FField018C.Desc);
  FField01A0 := 0;
  FField01CC := 0.01;
  FField01D2 := 0;
  FField0164.Sub_0075E0FC;
  if FField02EC = nil then
    FField02EC := TPersistentObjectList.Create;
  FField02EC.Clean;   { VMT +4C }
end;

procedure TXEditManager.Sub_0073DA98;
begin
  TXEditorBrush(Sub_0073E6C4).Sub_00743D9C;
  TOSWBaseSceneObject(Sub_0073E6C4).SetVisible(False);   { VMT +38 }
end;

procedure TXEditManager.Sub_0073DAB8;
var
  Cam: TXCamera;
  R: TXCameraRestrictInfo;
begin
  TXProject(FProject).FViewer.SetCursor(0);
  TXProject(FProject).GetCursorLayer.Sub_005A6B60(0);
  Cam := TXProject(FProject).GetCamera;
  if Cam <> nil then
  begin
    R := Cam.FRestrictInfo;
    R.MinX := -(TXProject(FProject).GetTerrain.FD4 / 2.0 - 1.0);
    R.MaxX := TXProject(FProject).GetTerrain.FD4 / 2.0 - 1.0;
    R.MinZ := -(TXProject(FProject).GetTerrain.FD8 / 2.0 - 1.0);
    R.MaxZ := TXProject(FProject).GetTerrain.FD8 / 2.0 - 1.0;
    Cam.Sub_007AB648(R);
    Cam.Sub_007AC124(False);
    Cam.FProgressEnabled := True;
    Cam.Sub_007A93EC(False);
    Cam.FDynamicFocalLength := False;
    Cam.FDynamicDOF := False;
  end;
  TXEditorBrush(Sub_0073E6C4).Sub_00743D9C;
  TOSWBaseSceneObject(Sub_0073E6C4).SetVisible(True);
end;

procedure TXEditManager.Sub_0073DBDC(N: Byte);
begin
  if N <= 31 then
    FField0008 := FField0008 or (LongWord(1) shl (N and $7F));
end;

procedure TXEditManager.Sub_0073DBF4(N: Byte);
begin
  if N <= 31 then
    FField0008 := FField0008 and not (LongWord(1) shl (N and $7F));
end;

procedure TXEditManager.Sub_0073DC0C;
begin
  FField0008 := 0;
end;

function TXEditManager.Sub_0073DC1C(N: Byte): Boolean;
begin
  Result := (N <= 31) and ((FField0008 shr (N and $7F)) and 1 <> 0);
end;

{ the native TShiftState byte (Delphi 7: ssShift..ssDouble = bits 0..6) }
function ShiftStateByte(const Shift: TShiftState): Byte;
var
  E: TShiftStateEnum;
begin
  Result := 0;
  for E := ssShift to ssDouble do
    if E in Shift then
      Result := Result or (1 shl Ord(E));
end;

procedure TXEditManager.Sub_0073DC30(Sender: TObject; Shift: TShiftState; X, Y: Integer);
const
  C_0073E658: Extended = 0.01;
  C_0073E668: Extended = 0.2;
var
  P: TXProject;
  SB, L15: Byte;
  LC, L10: Integer;
  L14: Single;
  V: TAffineVector;
begin
  P := TXProject(FProject);
  SB := ShiftStateByte(Shift);
  L15 := FField01D3;
  FField01D3 := SB;
  if SB = 0 then   { typed constant byte 0x73E648 = [] }
  begin
    FField0188 := 1;
    FField0189 := 1;
  end;
  FField0168[0] := P.FMouseRay[0];
  FField0168[1] := 0;
  FField0168[2] := -P.FMouseRay[1];
  LC := Sub_004A6A5C(P.FMouseRay[0]);
  L10 := Sub_004A6A5C(P.FMouseRay[1]);
  if Sub_0073DC1C(1) then
  begin
    FField02BC := X;
    FField02C0 := Y;
    FField02D0 := Sub_004A2144(P.FMouseRay[0], P.FMouseRay[2], -P.FMouseRay[1]);
    if SB and 8 = 0 then
    begin
      TXEditorBrush(Sub_0073E6C4).Sub_00742EA0(X, Y);
      FField02DC := 3;
    end;
    Exit;
  end;
  if TXEditorBrush(Sub_0073E6C4).Sub_00742EA0(X, Y) and (SB and 8 <> 0) and (L15 and 8 = 0) then
  begin
    Sub_0073DBDC(1);
    FField01F0 := TXEditorBrush(Sub_0073E6C4).FHit;
    FField02DC := 1;
    FField02B4 := X;
    FField02B8 := Y;
    FField02BC := X;
    FField02C0 := Y;
    FField02C4 := Sub_004A2144(P.FMouseRay[0], P.FMouseRay[2], -P.FMouseRay[1]);
    FField02D0 := Sub_004A2144(P.FMouseRay[0], P.FMouseRay[2], -P.FMouseRay[1]);
    FField02E0 := Sub_004A2504(FField01F0.Center, FField01F0.Point);
    Exit;
  end;
  if (SB and 4 <> 0) and (SB and 8 <> 0) and not Sub_0073DC1C(2) then
  begin
    if SB and 8 <> 0 then
      FField01D2 := 0;
    if FField0164.Sub_0075E0F4 > 0 then
    begin
      if FField0164.Sub_0075DF14(FField0164.Sub_0075E0F4 - 1) is TXGameObject then
      begin
        Sub_004A229C(FField00A8, FField0168);
        FField00A0 := (FField00A8[0] -
          TOSWBaseSceneObject(FField0164.Sub_0075DF14(FField0164.Sub_0075E0F4 - 1)).FPosition.FCoords[0]) / 2.0;
        FField00A4 := (FField00A8[2] -
          TOSWBaseSceneObject(FField0164.Sub_0075DF14(FField0164.Sub_0075E0F4 - 1)).FPosition.FCoords[2]) / 2.0;
        if FField01D2 = 0 then
          Sub_0073DBDC(8)
        else
          Sub_0073DBDC(9);
        Exit;
      end
      else if FField0164.Sub_0075DF14(FField0164.Sub_0075E0F4 - 1) is TXDecal then
      begin
        Sub_004A229C(FField00A8, FField0168);
        FField00A0 := (FField00A8[0] -
          TOSWBaseSceneObject(FField0164.Sub_0075DF14(FField0164.Sub_0075E0F4 - 1)).FPosition.FCoords[0]) / 2.0;
        FField00A4 := (FField00A8[2] -
          TOSWBaseSceneObject(FField0164.Sub_0075DF14(FField0164.Sub_0075E0F4 - 1)).FPosition.FCoords[2]) / 2.0;
        if FField01D2 = 0 then
          Sub_0073DBDC(8)
        else
          Sub_0073DBDC(9);
        Exit;
      end;
    end;
  end;
  if SB and $20 <> 0 then
    Sub_0073EB6C(P.FMouseDeltaX * 0.5, P.FMouseDeltaY * 0.5);
  if SB and $10 <> 0 then
  begin
    if Sub_0073EA68 <> 0 then
    begin
      Sub_0073EABC;
      Sub_0073EA6C(3);
    end;
    if SB and 8 <> 0 then
    begin
      Sub_0073EB28((P.FPrevMouseY - P.FMouseY) / 10.0);
      Exit;
    end;
    V[1] := 0;   { not written by the original (unused by 0x73EAF8) }
    V[0] := TXCameraList(Sub_0073EA54).FMainCamera.Sub_007A5CDC + (P.FCursorTarget[0] - P.FCursorPrevTarget[0]);
    V[2] := TXCameraList(Sub_0073EA54).FMainCamera.Sub_007A5CF4 + (P.FCursorTarget[2] - P.FCursorPrevTarget[2]);
    Sub_0073EAF8(V);
    Exit;
  end;
  if SB and 8 <> 0 then
  begin
    case FMode of
      4:
        if Sub_004A3930(FField0178, FField0168) > 0.5 then
        begin
          Sub_004A21A0(FField0074, FField0168);
          Sub_0073DBDC(7);
          Sub_004A229C(FField0178, FField0168);
          FField018A := 1;
        end;
      2:
        begin
          if FField0189 <> 0 then
          begin
            Sub_0073EE34(FField018C, 1, P.FMouseRay[0], P.FMouseRay[1], FField0189);
            Sub_0073EA00.Sub_0080EF04(FField00C0, False, FField00B8, FField00BC);
            FField0189 := 0;
            FField018A := 1;
          end
          else
            Sub_0073EE34(FField018C, 1, P.FMouseRay[0], P.FMouseRay[1], FField0189);
          if FField01B8.B1 <> 0 then
            Sub_0073EF78(FField01B8, FField018C.Desc.B10, P.FMouseRay[0], P.FMouseRay[1], FField018C.Desc.B9,
              ((FField01CC - C_0073E658) * 0.5 + 1.0) * FField01B8.C[3]);
        end;
      11:
        begin
          Sub_0073EF78(FField01B8, FField018C.Desc.B10, P.FMouseRay[0], P.FMouseRay[1], FField018C.Desc.B9,
            ((FField01CC - C_0073E658) * 0.5 + 1.0) * FField01B8.C[3]);
          FField018A := 1;
        end;
      1:
        if (FField01A0 = 2) or (FField01A0 = 1) or (FField01A0 = 3) or (FField01A0 = 5) then
        begin
          Sub_0073EE94(FField01A0, LC, L10, FField018C.Desc.B10, FField018C.Desc.B9, FField01CC, 0);
          FField018A := 1;
        end
        else if FField01A0 = 4 then
        begin
          FField018A := 1;
          if FField0188 <> 0 then
          begin
            Sub_0073EE94(FField01A0, LC, L10, FField018C.Desc.B10, FField018C.Desc.B9, FField01CC, 0);
            FField0188 := 0;
          end
          else
            Sub_0073EE94(FField01A0, LC, L10, FField018C.Desc.B10, FField018C.Desc.B9, FField01CC, 1);
        end;
      6:
        begin
          if FField01D0 = 1 then
            Sub_0073EEEC(FField00FC, FField0104, P.FMouseRay[0], -P.FMouseRay[1], FField0100);
          if FField01D0 = 2 then
            Sub_0073EEEC(FField00FC, FField0104, P.FMouseRay[0], -P.FMouseRay[1], FField0100);
        end;
      10:
        begin
          if FField01D1 = 1 then
            Sub_0073EF30(FField0114, FField0115, P.FMouseRay[0], -P.FMouseRay[1], FField0110);
          if FField01D1 = 2 then
            Sub_0073EF30(FField0114, FField0115, P.FMouseRay[0], -P.FMouseRay[1], FField0110);
          if FField01D1 = 3 then
            Sub_0073EF30(FField0114, FField0115, P.FMouseRay[0], -P.FMouseRay[1], FField0110);
        end;
      5:
        begin
          Sub_0073DBDC(12);
          FField0120 := FField01A4;
          FField0124 := FField01A8;
          FField0128 := FField01AC;
          FField012C := FField01B0;
          FField0118 := P.FMouseRay[0];
          FField011C := -P.FMouseRay[1];
        end;
      9:
        begin
          L14 := Sqrt(Sqr(P.FMouseRay[0] - FField0130) + Sqr(P.FMouseRay[1] + FField0134));
          if ((FField0130 = 0) and (FField0134 = 0)) or (L14 > C_0073E668) then
          begin
            Sub_0073DBDC(14);
            FField0138 := FField01B4;
            FField0130 := P.FMouseRay[0];
            FField0134 := -P.FMouseRay[1];
          end;
        end;
      0, 7, 8:
        if Sub_0073EA68 = 0 then
        begin
          Sub_0073EA80;
          Sub_0073EABC;
          Sub_0073EA6C(1);
        end
        else if Sub_0073EA68 = 2 then
          Sub_0073EABC;
    end;
  end
  else if Sub_0073EA68 <> 0 then
  begin
    Sub_0073EABC;
    Sub_0073EA6C(3);
  end;
end;

procedure TXEditManager.Sub_0073E7BC(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Sub_0073DC30(Sender, Shift, X, Y);
end;

procedure TXEditManager.Sub_0073E7D4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Sub_0073DC30(Sender, Shift, X, Y);
end;

procedure TXEditManager.Sub_0073E7EC(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXEditManager.Sub_0073E804(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
end;

procedure TXEditManager.Sub_0073E80C(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
end;

procedure TXEditManager.Sub_0073E814(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXEditManager.Sub_0073E82C(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
const
  C_0073E8B4: Extended = 0.1;
var
  D: Integer;
begin
  if (ssShift in Shift) or (ssCtrl in Shift) then
  begin
    D := -WheelDelta;
    Sub_0073EB28(D / 120.0 * C_0073E8B4);
  end
  else
  begin
    D := -WheelDelta;
    Sub_0073EB50(Sub_004A6410(1.1, D / 120.0));
  end;
end;

{ TXGameManager }

constructor TXGameManager.Create(AProject: TObject);
begin
  inherited Create;
  FField010C := 1.0;   { +10C camera wheel step }
  FField0110 := 0.5;   { +110 camera speed factor }
  FProject := AProject;
  FField0758 := TPersistentObjectList.Create;
  FPickedObjects := TXPickedGameObjects.Create(FProject);
  FCommands := TXCmds.Create;
  FCommandTarget := TOSWCoordinates.Create(nil);
  FPlayer := nil;
  FField0101 := False;
  FRestrictSelection := True;
  FField0827 := nil;
  FField1011 := True;
  FField0831 := False;
  FField0834 := TPersistentObjectList.Create;
  FField0834.FOwnsItems := False;
  FField0762 := True;
  Sub_00741258;
  FPickedObjects.FEnableEvent := True;
end;

destructor TXGameManager.Destroy;
begin
  FField0758.Free;
  FPickedObjects.Free;
  FCommands.Free;
  FCommandTarget.Free;
  FField0827.Free;
  FField0834.Free;
  inherited Destroy;
end;

function TXGameManager.GetGuiBaseControl: TXBaseControl;
begin
  Result := TXProject(FProject).GetGuiBaseControl;
end;

function TXGameManager.GetRenderTree: TObject;
begin
  Result := TXProject(FProject).GetRenderTree;
end;

function TXGameManager.GetTerrain: TObject;
begin
  if GetRenderTree <> nil then
    Result := TXRenderTree(GetRenderTree).FTerrain
  else
    Result := nil;
end;

function TXGameManager.GetSelectionBrush: TObject;
begin
  if GetRenderTree <> nil then
    Result := TXRenderTree(GetRenderTree).FSelectionBrush
  else
    Result := nil;
end;

function TXGameManager.GetArrowBrush: TObject;
begin
  if GetRenderTree <> nil then
    Result := TXRenderTree(GetRenderTree).FArrowBrush
  else
    Result := nil;
end;

function TXGameManager.GetCameraList: TObject;
begin
  Result := TXRenderTree(GetRenderTree).FCameraList;
end;

procedure TXGameManager.SetGUIGameCursor(Value: Byte);
begin
  FCommandMode := Value;
end;

procedure TXGameManager.SetGUICommand(Value: TXCmd);
var
  C: TXCmd;
begin
  FActiveCommand := Value;
  SetGUIGameCursor(0);
  Sub_00741574;
  FField0175 := nil;
  FCommandTarget.Sub_00890CD0(NullHmgVector);
  if FActiveCommand = nil then
    Exit;
  C := FActiveCommand;
  if C.FNeedTargetUnit and C.FNeedTargetStretchLine then
    SetGUIGameCursor(2)
  else if C.FNeedTargetStretchLine then
    SetGUIGameCursor(1)
  else if FActiveCommand.FNeedTargetUnit and FActiveCommand.FNeedTargetArrowLine then
    SetGUIGameCursor(8)
  else
  begin
    C := FActiveCommand;
    if C.FNeedTargetUnit and C.FNeedTargetTerrain then
      SetGUIGameCursor(7)
    else if C.FNeedTargetArrowLine then
      SetGUIGameCursor(5)
    else if C.FNeedTargetUnit then
      SetGUIGameCursor(6)
    else if C.FNeedTargetTerrain then
      SetGUIGameCursor(4);
  end;
  if FCommandMode = 0 then
    Sub_00741538(9);
end;

procedure TXGameManager.SetGUICommandTargetPosition(const Value: TVector);
begin
  FCommandTarget.Sub_00890CD0(Value);
end;

function TXGameManager.GetPlayers: TObject;
begin
  if FProject <> nil then
    Result := TXProject(FProject).FPlayers
  else
    Result := nil;
end;

procedure TXGameManager.SetPlayer(Value: TObject);
begin
  Sub_00741258;
  FPlayer := Value;
  if Value <> nil then
    TXPlayer(Value).Sub_0078E444(2);
  if (FField0827 = nil) or (FField0827.Owner <> FPlayer) then
  begin
    FField0827.Free;
    FField0827 := TXStretchGroupCollection.Create(FPlayer);
    FField0827.FField0985 := True;
  end;
  TXProject(FProject).GetCamera.FField0139 := Value;
end;

procedure TXGameManager.SetDirectPlayer(Value: TObject);
begin
  FPlayer := Value;
  if (FField0827 = nil) or (FField0827.Owner <> FPlayer) then
  begin
    FField0827.Free;
    FField0827 := TXStretchGroupCollection.Create(FPlayer);
    FField0827.FField0985 := True;
  end;
  TXProject(FProject).GetCamera.FField0139 := Value;
end;

function TXGameManager.GetGroups: TObject;
begin
  if FPlayer <> nil then
    Result := TXPlayer(FPlayer).FGroups   { TXPlayer +30 }
  else
    Result := nil;
end;

procedure TXGameManager.Sub_0073EFCC(var Value: Single; X, Y: Single);
begin
  Value := TXTerrain(GetTerrain).Sub_0080FFE0(X, Y);
end;

procedure TXGameManager.Sub_0073EFF0;
var
  P: TXProject;
  SB: TXSelectionBrush;
  X1, Y1, X2, Y2: Integer;
  Q: TXSpaceQuad;
  V: TAffineVector;
  Buf: TOSWSceneBuffer;
begin
  if GetSelectionBrush = nil then
    Exit;
  FField0830 := True;
  P := TXProject(FProject);
  X1 := FField000C;
  Y1 := FField0010;
  X2 := FField0014;
  Y2 := FField0018;
  if X2 = X1 then
    Dec(X1);
  if Y1 = Y2 then
    Dec(Y1);
  if FRestrictSelection then
  begin
    Q[0] := P.Sub_00716420(X1, Y1);
    Q[1] := P.Sub_00716420(X2, Y1);
    Q[2] := P.Sub_00716420(X2, Y2);
    Q[3] := P.Sub_00716420(X1, Y2);
  end
  else
  begin
    SB := TXSelectionBrush(GetSelectionBrush);
    Q[0] := Sub_004A2144(SB.FPointB0[0], 0, SB.FPointB0[1]);
    SB := TXSelectionBrush(GetSelectionBrush);
    Q[1] := Sub_004A2144(SB.FPointC0[0], 0, SB.FPointC0[1]);
    SB := TXSelectionBrush(GetSelectionBrush);
    Q[2] := Sub_004A2144(SB.FPointC8[0], 0, SB.FPointC8[1]);
    SB := TXSelectionBrush(GetSelectionBrush);
    Q[3] := Sub_004A2144(SB.FPointB8[0], 0, SB.FPointB8[1]);
  end;
  Q[0][2] := -Q[0][2];
  Q[1][2] := -Q[1][2];
  Q[2][2] := -Q[2][2];
  Q[3][2] := -Q[3][2];
  if FRestrictSelection and (FProject <> nil) and (P.FViewer <> nil) and (P.FViewer.GetBuffer <> nil) then
    FField0756 := FField0101
  else if TXRenderTree(GetRenderTree).FViewFrustum.Sub_0082AB74(FField001C[0], FField001C[1], -FField001C[2]) and
    TXRenderTree(GetRenderTree).FViewFrustum.Sub_0082AB74(FField0028[0], FField0028[1], -FField0028[2]) then
  begin
    FField0756 := True;
    V := FField001C;
    V[2] := -V[2];
    Buf := P.FViewer.GetBuffer;
    V := Buf.Sub_004D1BE8(V);
    X1 := Sub_004A6A5C(V[0]);
    Y1 := Sub_004A6A5C(P.FViewer.GetBuffer.Sub_004D1868 - V[1]);
    V := FField0028;
    V[2] := -V[2];
    Buf := P.FViewer.GetBuffer;
    V := Buf.Sub_004D1BE8(V);
    X2 := Sub_004A6A5C(V[0]);
    Y2 := Sub_004A6A5C(P.FViewer.GetBuffer.Sub_004D1868 - V[1]);
    TXSelectionBrush(GetSelectionBrush).Sub_00511610(X1, Y1, X2, Y2);
  end
  else
    FField0756 := False;
  FField0599 := False;
  if FField0756 then
    FPickedObjects.Sub_0075E43C(X1, Y1, X2, Y2, FField0600, PtrInt(FPlayer))
  else
    FPickedObjects.Sub_0075E3C0(Q, FField0600, FPlayer);
  FField0830 := False;
  Sub_00741C90;
end;

procedure TXGameManager.Sub_0073F45C;
var
  P: TXProject;
  Vw: TXViewer;
  A10, A1C, A28, A34, B40, B4C, A58, A84, A90, VC: TAffineVector;
  F08: Single;
  Pl, PlA, PlB: THmgPlane;
  V64, V74, VDC, VEC, VFC: TVector;
  Fr: TXViewFrustum;
begin
  if GetSelectionBrush = nil then
    Exit;
  if FRestrictSelection then
  begin
    TXSelectionBrush(GetSelectionBrush).Sub_00511610(FField000C, FField0010, FField0014, FField0018);
    Exit;
  end;
  P := TXProject(FProject);
  FField0028 := P.Sub_00716420(P.FMouseX, P.FMouseY);
  A10 := FField001C;
  A28 := FField0028;
  A10[2] := -A10[2];
  A28[2] := -A28[2];
  F08 := FField0014;
  Vw := P.FViewer;
  VC := Sub_004A2144(F08, Vw.GetBuffer.Sub_004D1868 - 1, 0);
  B40 := Vw.GetBuffer.Sub_004D1AA0(VC);
  VC := Sub_004A2144(F08, 1.0, 0);
  B4C := Vw.GetBuffer.Sub_004D1AA0(VC);
  A58 := FField0028;
  A58[2] := -A58[2];
  Pl := Sub_004A5784(B40, B4C, A58);
  PlA := Sub_004A572C(A10, YVector);
  VDC := P.GetCamera.Sub_004CD2F4;
  A84 := Sub_004A215C(VDC);
  PlB := Sub_004A572C(A10, A84);
  Sub_004A7890(Pl, PlA, PlB, A1C);
  B40 := A10;
  B4C := Sub_004A215C(P.GetCamera.Sub_004CA428);
  Fr := P.GetRenderTree.FViewFrustum;
  V64 := Sub_004A21C8(Fr.FCorners[0], 0);
  A90 := Sub_004A2504(B4C, B40);
  VDC := Sub_004A21C8(A84, 0);
  VEC := Sub_004A21C8(A90, 0);
  VFC := Sub_004A21C8(B40, 0);
  Sub_004A74DC(VFC, VEC, V64, VDC, @V74);
  A58 := Sub_004A215C(V74);
  VC := Sub_004A2504(Fr.FCorners[0], Fr.FCorners[4]);
  A58 := Sub_004A2338(A58, Sub_004A368C(VC, 1.0));
  Pl := Sub_004A5784(B40, B4C, A58);
  PlA := Sub_004A572C(A28, YVector);
  PlB := Sub_004A572C(A28, A84);
  Sub_004A7890(Pl, PlA, PlB, A34);
  TXSelectionBrush(GetSelectionBrush).Sub_005115B8(A10[0], -A10[2], A1C[0], -A1C[2], A28[0], -A28[2], A34[0],
    -A34[2]);
end;

procedure TXGameManager.Sub_0073F868;
var
  V: TAffineVector;
begin
  if GetArrowBrush = nil then
    Exit;
  TXArrowBrush(GetArrowBrush).FStartPoint.Sub_00890D00(FField0078);
  TXArrowBrush(GetArrowBrush).FEndPoint.Sub_00890D00(FField0084);
  GameUnit245.Sub_005F2C64(FPickedObjects.FObjects, V);
  TXArrowBrush(GetArrowBrush).FField0757.Sub_00890D00(V);
  V := TXArrowBrush(GetArrowBrush).FStartPoint.Sub_00890D28;
  TXArrowBrush(GetArrowBrush).FField0763.Sub_00890D00(V);
end;

function TXGameManager.Sub_0073FA38(AList: TPersistentObjectList; const AFrom, ATo: TAffineVector; var AObject: TObject;
  var AHit: TAffineVector): Boolean;
var
  RayStart, RayVector, IP, TH: TVector;     { -20, -30, -10, -48 }
  Found: Boolean;                           { -31 }
  T: TAffineVector;
  D: Single;
  I: Integer;

  { 0x73F8F8: nested; walks the children (from index 1) of a picked game object }
  procedure Sub_0073F8F8(ARoot: TObject; AObj: TOSWBaseSceneObject);
  var
    J: Integer;
    LV: TAffineVector;
    LD: Single;
  begin
    if AObj = nil then
      Exit;
    for J := 1 to AObj.Sub_004C9D90 - 1 do
      if TXGameObject(AObj.Sub_004C9D70(J)).Sub_007CCFF8 then
      begin
        if TXGameObject(AObj.Sub_004C9D70(J)).Sub_007CD1E0(RayStart, RayVector, @IP, nil) then
        begin
          if not Found then
          begin
            Found := True;
            AHit := Sub_004A215C(IP);
            AObject := ARoot;
          end
          else
          begin
            LV := Sub_004A215C(RayStart);
            LD := Sub_004A3910(LV, AHit);
            if Sub_004A3930(RayStart, IP) < LD then
            begin
              AHit := Sub_004A215C(IP);
              AObject := ARoot;
            end;
          end;
        end;
        Sub_0073F8F8(ARoot, AObj.Sub_004C9D70(J));
      end;
  end;

begin
  RayStart := Sub_004A21C8(AFrom, 1.0);
  RayVector := Sub_004A21C8(Sub_004A3308(Sub_004A2504(ATo, AFrom)), 0);
  if AList = nil then
    AList := FField0834;
  AList.Sub_0089E0F0(0);
  TXProject(FProject).GetSpacePartition.RayCastSpheres(AList, AFrom, ATo);
  AObject := nil;
  Found := False;
  for I := 0 to AList.Count - 1 do
  begin
    if (AList.Sub_0089DF30(I) is TXGameObject) and TXGameObject(AList.Sub_0089DF30(I)).Sub_007CCFF8 then
    begin
      if TXGameObject(AList.Sub_0089DF30(I)).Sub_007CD1E0(RayStart, RayVector, @IP, nil) then
      begin
        if not Found then
        begin
          Found := True;
          AHit := Sub_004A215C(IP);
          AObject := AList.Sub_0089DF30(I);
        end
        else
        begin
          T := Sub_004A215C(RayStart);
          D := Sub_004A3910(T, AHit);
          if Sub_004A3930(RayStart, IP) < D then
          begin
            AHit := Sub_004A215C(IP);
            AObject := AList.Sub_0089DF30(I);
          end;
        end;
      end;
      Sub_0073F8F8(AList.Sub_0089DF30(I), TOSWBaseSceneObject(AList.Sub_0089DF30(I)));
    end;
  end;
  if (AObject <> nil) and Found then
    if TXProject(FProject).GetTerrain.Sub_004CA8F4(RayStart, RayVector, @TH, nil) then
    begin
      D := Sub_004A3930(RayStart, TH);
      IP := Sub_004A21C8(AHit, 0);
      if Sub_004A3930(RayStart, IP) > D then
      begin
        AHit := Sub_004A215C(TH);
        AObject := nil;
        Found := False;
      end;
    end;
  Result := Found;
end;

function TXGameManager.Sub_0073FA38(AList: PtrInt; const AFrom, ATo: TAffineVector; var AObject: TObject;
  var AHit: TAffineVector): Boolean;
begin
  Result := Sub_0073FA38(TPersistentObjectList(AList), AFrom, ATo, AObject, AHit);
end;

procedure TXGameManager.Sub_0073FC60(AGroups: TXStretchGroupCollection);
var
  I: Integer;
  Obj: TObject;
  Hit: TAffineVector;
  From: TAffineVector;
  Info: TXStretchGroupInfo;
begin
  if AGroups = nil then
    Exit;
  for I := 0 to AGroups.Sub_0079AF6C - 1 do
  begin
    Info := AGroups.Infos.Sub_0079AC88(I);
    From := Sub_004A2144(Info.Target[0], Info.Target[1] + 100.0, Info.Target[2]);
    if Sub_0073FA38(FField0834, From, AGroups.Infos.Sub_0079AC88(I).Target, Obj, Hit) then
    begin
      Info := AGroups.Infos.Sub_0079AC88(I);
      Info.Member1264 := TXGameObject(Obj);
      Info.Member1262 := Hit;
      Info.Member1033 := True;
      Info.Member1261 := Hit[1];
    end
    else
    begin
      Info := AGroups.Infos.Sub_0079AC88(I);
      Info.Member1264 := nil;
      Info.Member1033 := False;
    end;
  end;
end;

procedure TXGameManager.Sub_0073FD54;
var
  Flag: Boolean;
  R: TXFormationLogicRotate;
  MR: TAffineVector;
  O0: TObject;
  H4, A28: TAffineVector;
  Lines: TXStretchLogicLinesCollection;

  { the repeated "locked line" projection of the native body (A10/A1C/A44 locals) }
  procedure Locked(const APoint: TAffineVector; var AResult: TAffineVector);
  var
    A10, A1C, A44, T: TAffineVector;
  begin
    T := Sub_004A368C(FField0838, FStretchBrushLockedOffset);
    A10 := Sub_004A2338(FField0839, T);
    T := Sub_004A368C(FField0838, FStretchBrushLockedOffset);
    A1C := Sub_004A2338(FField0837, T);
    AResult := Sub_004A2504(A1C, A10);
    A44 := Sub_004A3308(AResult);
    Sub_0050E688(APoint, A10, A44, AResult);
  end;

begin
  if not Sub_007415A0(2) then
    Exit;
  if FPlayer = nil then
    Exit;
  Flag := False;
  if FField0829 is TXFormationLogicRotate then
  begin
    if Sub_00742094 = 2 then
    begin
      Flag := True;
      R := TXFormationLogicRotate(FField0829);
      R.FPosition := FField00BC;
      R.FDirection := Sub_004A2504(FField00C8, FField00BC);
      R.Sub_007A1BB0(FField0827, R.FFindFreePosition);
      if R.FFindFreePosition then
        FField00BC := R.FPosition;
      if R.FStretchResult = 0 then
        Sub_00742890(True);
    end;
  end
  else
  begin
    Flag := True;
    if not Sub_00742A48 then
    begin
      if FField0829 = nil then
        Exit;
      FField00BC[0] := FField0827.Sub_0079B1E0(FField00BC[0]);
      FField00BC[2] := FField0827.Sub_0079B24C(FField00BC[2]);
      MR := TXProject(FProject).FMouseRay;
      Sub_004A2188(FField0835, MR[0], MR[2], -MR[1]);
      FStretchGameObject := nil;
      if Sub_0073FA38(FField0834, Sub_004A215C(TXProject(FProject).GetCamera.Sub_004CA428), FField0835,
        TObject(FStretchGameObject), FField0833) then
      begin
        if FStretchBrushLocked then
        begin
          Locked(FField0833, A28);
          FField0829.FPosition := A28;
        end
        else
          FField0829.FPosition := FField0833;
      end
      else if FStretchBrushLocked then
      begin
        Locked(FField00BC, A28);
        FField0829.FPosition := A28;
      end
      else
        FField0829.FPosition := FField00BC;
      if FStretchBrushLocked then
      begin
        TXPlayers(GetPlayers).FLogicLines.Sub_0079ABC8(FField0829);
        TXPlayers(GetPlayers).FLogicLines.FField1014 := FStretchBrushLocked;
        Lines := TXPlayers(GetPlayers).FLogicLines;
        Lines.FStartPoint := FField0839;
        Lines.FEndPoint := FField0837;
        TXPlayers(GetPlayers).FLogicLines.FField1015 := FStretchGameObject;
        TXPlayers(GetPlayers).FLogicLines.Process(FField0827);
      end
      else
        FField0829.Process(FField0827);
      FField0827.Sub_0079B074;
      GetStretchBrush.FField0846 := FField0836;
    end
    else
    begin
      FField00BC[0] := FField0827.Sub_0079B1E0(FField00BC[0]);
      FField00BC[2] := FField0827.Sub_0079B24C(FField00BC[2]);
      FField00C8[0] := FField0827.Sub_0079B1E0(FField00C8[0]);
      FField00C8[2] := FField0827.Sub_0079B24C(FField00C8[2]);
      MR := TXProject(FProject).FMouseRay;
      Sub_004A2188(FField0832, MR[0], MR[2], -MR[1]);
      FStretchGameObject := nil;
      { the native body casts the first ray to +138 (FField0835), not to the point just set at +144 }
      if Sub_0073FA38(FField0834, Sub_004A215C(TXProject(FProject).GetCamera.Sub_004CA428), FField0835,
        TObject(FStretchGameObject), FField0833) then
      begin
        if FStretchBrushLocked then
        begin
          Locked(FField0833, A28);
          TXPlayers(GetPlayers).FLogicLines.FStartPoint := A28;
        end
        else
          TXPlayers(GetPlayers).FLogicLines.FStartPoint := FField0833;
      end
      else if FStretchBrushLocked then
      begin
        Locked(FField00BC, A28);
        TXPlayers(GetPlayers).FLogicLines.FStartPoint := A28;
      end
      else
        TXPlayers(GetPlayers).FLogicLines.FStartPoint := FField00BC;
      if Sub_0073FA38(FField0834, Sub_004A215C(TXProject(FProject).GetCamera.Sub_004CA428), FField0832, O0, H4) then
      begin
        if FStretchBrushLocked then
        begin
          Locked(H4, A28);
          TXPlayers(GetPlayers).FLogicLines.FEndPoint := A28;
        end
        else
          TXPlayers(GetPlayers).FLogicLines.FEndPoint := H4;
      end
      else if FStretchBrushLocked then
      begin
        Locked(FField00C8, A28);
        TXPlayers(GetPlayers).FLogicLines.FEndPoint := A28;
      end
      else
        TXPlayers(GetPlayers).FLogicLines.FEndPoint := FField00C8;
      TXPlayers(GetPlayers).FLogicLines.Sub_0079ABC8(FField0829);
      TXPlayers(GetPlayers).FLogicLines.FField1014 := FStretchBrushLocked;
      TXPlayers(GetPlayers).FLogicLines.FField1015 := FStretchGameObject;
      TXPlayers(GetPlayers).FLogicLines.Process(FField0827);
      FField0827.Sub_0079B074;
      GetStretchBrush.FField0846 := False;
    end;
    Sub_0073FC60(FField0827);
  end;
  if Flag then
    Sub_00795E18(GetStretchBrush, FField0827);
  if not FField0827.Completed and (FField0827.Sub_0079AF6C = 0) then
    Sub_007422B8(3);
end;

procedure TXGameManager.Sub_00740AB8(Sender: TObject; const DeltaTime, NewTime: Double);
var
  P: TXProject;
  L: TPersistentObjectList;
  Obj: TObject;
  Cmd: TXCmd;
  V: TAffineVector;
  I: Integer;
  Cam: TXCamera;
  H: TObject;
  C: Integer;
begin
  if not GetGuiBaseControl.Sub_0076B894 and TOSWKeyboard.Sub_005A23CC then
    GetGuiBaseControl.Sub_007704C8;
  P := TXProject(FProject);
  if P.FWasMouseDown and P.FWasMouseUp then
  begin
    if Byte(FField0590) and 2 <> 0 then
      Sub_00741494(3);
    if Byte(FField0590) and 4 <> 0 then
      Sub_007422B8(3);
  end;
  P := TXProject(FProject);
  P.FWasMouseDown := False;
  P.FWasMouseUp := False;

  if Sub_007415A0(3) then
  begin
    if FField0600 = 0 then
      FField004C := 3;
    case FField004C of
      1:
        begin
          TOSWBaseSceneObject(GetSelectionBrush).SetVisible(True);   { VMT +38 }
          TMethod(TXSelectionBrush(GetSelectionBrush).FOnGetHeight).Data := Self;
          TMethod(TXSelectionBrush(GetSelectionBrush).FOnGetHeight).Code := @TXGameManager.Sub_0073EFCC;
          Sub_0073F45C;
          FField004C := 2;
          Sub_0073F45C;
        end;
      2:
        begin
          Sub_0073F45C;
          if FField0600 in [4, 5, 6] then
          begin
            Sub_0073EFF0;
            GetGuiBaseControl.Sub_007700D0(FField0599);
          end;
        end;
      3:
        begin
          FField004C := 0;
          Sub_0073F45C;
          Sub_0073EFF0;
          GetGuiBaseControl.Sub_007700D0(FField0599);
        end;
    end;
    if FField004C = 0 then
      Sub_00742628(False);
  end;

  if Sub_007415A0(1) then
  begin
    case FField0090 of
      1:
        begin
          TOSWBaseSceneObject(GetArrowBrush).SetVisible(True);
          TMethod(TXArrowBrush(GetArrowBrush).FOnGetHeight).Data := Self;
          TMethod(TXArrowBrush(GetArrowBrush).FOnGetHeight).Code := @TXGameManager.Sub_0073EFCC;
          Sub_0073F868;
          FField0090 := 2;
        end;
      2:
        Sub_0073F868;
      3:
        begin
          FField0090 := 0;
          Sub_0073F868;
          if (FActiveCommand <> nil) and FActiveCommand.FNeedTargetArrowLine then
          begin
            V := FCommandTarget.Sub_00890D28;
            GameUnit245.Sub_005F2A70(FPickedObjects.FObjects, @V);
            for I := FPickedObjects.Sub_0075E0F4 - 1 downto 0 do
              if FPickedObjects.Sub_0075DF14(I) is TXGameObject then
                TXGameObject(FPickedObjects.Sub_0075DF14(I)).Sub_007CA66C(TXArrowBrush(GetArrowBrush).GetAngle)
              else if FPickedObjects.Sub_0075DF14(I) is TXGroup then
                TXGroup(FPickedObjects.Sub_0075DF14(I)).SetStateTargetAngle(TXArrowBrush(GetArrowBrush).GetAngle);
            Sub_00741538(9);
          end
          else
            FActiveCommand := nil;
        end;
    end;
    if FField0090 = 0 then
      Sub_00742890(False);
  end;

  if Sub_007415A0(2) then
  begin
    case FField00D4 of
      1:
        Sub_00742918;
      2:
        begin
          FField0827.Sub_0079B048;
          Sub_00795E18(GetStretchBrush, FField0827);
          if TXProject(FProject).FMouse.Moved then
            Sub_0073FD54;
        end;
      3:
        begin
          FField00D4 := 0;
          if TXProject(FProject).FMouse.Moved then
            Sub_0073FD54;
          if FField0831 then
          begin
            FField0827.Sub_0079B048;
            if (FActiveCommand <> nil) and FActiveCommand.FNeedTargetStretchLine then
            begin
              if FField0827.Completed then
              begin
                for I := FField0827.Sub_0079AF6C - 1 downto 0 do
                  FField0827.Sub_0079AF38(I).Sub_007B50B8;
                Sub_00741538(9);
              end
              else
                FActiveCommand := nil;
            end;
          end
          else
            FActiveCommand := nil;
          FStretchBrushLocked := False;
          FField0831 := False;
        end;
    end;
    if FField00D4 = 0 then
      Sub_00742890(False);
  end;

  if Sub_007415A0(7) then
  begin
    if (FActiveCommand <> nil) and FActiveCommand.FNeedTargetUnit then
    begin
      L := TPersistentObjectList.Create;
      FPickedObjects.Sub_0075E7A4(L, FCommandTarget.FCoords[0], FCommandTarget.FCoords[2]);
      FField0175 := nil;
      for I := 0 to L.Count - 1 do
        if L.Sub_0089DF30(I) is TXGameObject then
        begin
          Obj := L.Sub_0089DF30(I);
          if FActiveCommand.Sub_00849258(Obj) then
          begin
            if TXGameObject(Obj).FGroup <> nil then
              FField0175 := TObject(TXGameObject(Obj).FGroup)
            else
              FField0175 := Obj;
            Break;
          end;
        end;
      if FField0175 <> nil then
        Sub_00741538(9);
      L.Free;
    end;
    Sub_0074155C(7);
  end;

  if Sub_007415A0(8) then
  begin
    if (FActiveCommand <> nil) and FActiveCommand.FNeedTargetTerrain then
      Sub_00741538(9);
    Sub_0074155C(8);
  end;

  if Sub_007415A0(9) then
  begin
    Cmd := FActiveCommand;
    FActiveCommand := nil;
    Sub_0074155C(9);
    if (Cmd <> nil) and GetGuiBaseControl.Sub_0076FFF0(Cmd) then
    begin
      if Cmd.FStateName <> '' then
        for I := 0 to FPickedObjects.Sub_0075E0F4 - 1 do
          if FPickedObjects.Sub_0075DF14(I) is TXGameObject then
          begin
            if Cmd.FStateRun then
              TXGameObject(FPickedObjects.Sub_0075DF14(I)).Sub_007CA310(Cmd.FStateName)
            else
              TXGameObject(FPickedObjects.Sub_0075DF14(I)).Sub_007CA2FC(Cmd.FStateName);
          end
          else if FPickedObjects.Sub_0075DF14(I) is TXGroup then
          begin
            if Cmd.FStateRun then
              TXGroup(FPickedObjects.Sub_0075DF14(I)).Sub_007B1FB0(Cmd.FStateName)
            else
              TXGroup(FPickedObjects.Sub_0075DF14(I)).Sub_007B1FA4(Cmd.FStateName);
          end;
      GetGuiBaseControl.Sub_0076FF5C(Cmd);
    end;
  end;

  Cam := TXProject(FProject).GetCamera;
  if Sub_007415A0(4) then
  begin
    Cam.Sub_007A5C58(FField0261[0]);
    Cam.Sub_007A5C98(FField0261[2]);
    Sub_0074155C(4);
  end;
  if Sub_007415A0(5) then
  begin
    Cam.Sub_007AB56C(FField0258);
    Sub_0074155C(5);
    GetGuiBaseControl.Sub_00770190;
  end;
  if Sub_007415A0(6) then
  begin
    if not Cam.FField0322 then
      Cam.Sub_007A9228(FField0259 * FField0110)
    else if not Cam.FField0506 and not Cam.FField0957 and not Cam.FMoveToMarkObject and not Cam.FTurnToMarkObject and
      not Cam.FTracking then
      Cam.Sub_007AC598(-FField0260 * 0.5, FField0259 * 0.5);
    Sub_0074155C(6);
    GetGuiBaseControl.Sub_00770160;
  end;

  H := GetGuiBaseControl.Sub_0076FE78;
  if (H <> nil) and (TOSWBaseGui(H).FCursor >= 0) then
    C := TOSWBaseGui(H).FCursor
  else
    C := GetGuiBaseControl.FCursor;
  if C = 0 then
    C := GetGuiBaseControl.FDefaultCursorIndex;
  TXProject(FProject).GetCursorLayer.Sub_005A6B60(C);
end;

procedure TXGameManager.Sub_00741258;
begin
  Sub_00741574;
  FField0759 := 0;
  FSelectionChanged := False;
  FField000C := 0;
  FField0010 := 0;
  FField0014 := 0;
  FField0018 := 0;
  FField001C := NullVector;
  FField0028 := NullVector;
  FField004C := 0;
  if GetSelectionBrush <> nil then
    TXSelectionBrush(GetSelectionBrush).Sub_00511668;
  Sub_004A21B4(FField0078, NullVector);
  Sub_004A21B4(FField0084, NullVector);
  FField0090 := 0;
  Sub_0073F868;
  FField00D4 := 0;
  FField0261 := NullVector;
  FField0258 := 0;
  FField0259 := 0;
  FField0260 := 0;
  FPickedObjects.Sub_0075E0FC;
  FCommands.Clear;
  GetGuiBaseControl.Sub_0076FD10;
  SetGUICommand(nil);
  FCommandMode := 0;
  FCameraControlMode := 1;
  FField0180 := True;
  FField0179 := True;
  FMouseState := 0;
  if (FField0827 = nil) or (FField0827.Owner <> FPlayer) then
  begin
    FField0827.Free;
    FField0827 := TXStretchGroupCollection.Create(FPlayer);
    FField0827.FField0985 := True;
  end;
  FStretchBrushLocked := False;
  FStretchGameObject := nil;
end;

function TXGameManager.Sub_007413D0: Byte;
begin
  Result := FField004C;
end;

procedure TXGameManager.Sub_007413D4(Value: Byte);
begin
  FField004C := Value;
  if Value <> 3 then
    Sub_00741538(3);
end;

procedure TXGameManager.Sub_007413E8;
var
  P: TXProject;
  V: TAffineVector;
begin
  P := TXProject(FProject);
  FField000C := P.FMouseX;
  FField0010 := P.FMouseY;
  if not FRestrictSelection then
  begin
    V := P.Sub_00716420(FField000C, FField0010);
    FField001C := V;
  end;
end;

procedure TXGameManager.Sub_00741438;
var
  P: TXProject;
  V: TAffineVector;
begin
  P := TXProject(FProject);
  FField0014 := P.FMouseX;
  FField0018 := P.FMouseY;
  if not FRestrictSelection then
  begin
    V := P.Sub_00716420(P.FMouseX, P.FMouseY);
    FField0028 := V;
  end;
end;

function TXGameManager.Sub_0074148C: Byte;
begin
  Result := FField0090;
end;

procedure TXGameManager.Sub_00741494(Value: Byte);
begin
  FField0090 := Value;
  if Value <> 0 then
    Sub_00741538(1);
end;

procedure TXGameManager.Sub_007414A8(const P: TXManagerVector2);
begin
  Sub_004A2188(FField0078, P[0], 0, -P[1]);
  FCommandTarget.Sub_00890D00(FField0078);
end;

procedure TXGameManager.Sub_007414D4(const P: TXManagerVector2);
begin
  Sub_004A2188(FField0084, P[0], 0, -P[1]);
end;

procedure TXGameManager.Sub_007414F0(A: Single);
begin
  Sub_00741538(5);
  FField0258 := A;
end;

procedure TXGameManager.Sub_00741510(A, B: Single);
begin
  Sub_00741538(6);
  FField0259 := A;
  FField0260 := B;
end;

procedure TXGameManager.Sub_00741538(N: Byte);
begin
  if (N > 15) or ((FField0590 shr (N and $7F)) and 1 = 0) then
    if N <= 15 then
      FField0590 := FField0590 or Word(1 shl (N and $7F));
end;

procedure TXGameManager.Sub_0074155C(N: Byte);
begin
  if N <= 15 then
    FField0590 := FField0590 and not Word(1 shl (N and $7F));
end;

procedure TXGameManager.Sub_00741574;
begin
  FField0590 := 0;
  FField0090 := 0;
  FField00D4 := 0;
  FField004C := 0;
  FField0830 := False;
end;

function TXGameManager.Sub_007415A0(N: Byte): Boolean;
begin
  Result := (N <= 15) and ((FField0590 shr (N and $7F)) and 1 <> 0);
end;

procedure TXGameManager.Sub_007415B4(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  B: TOSWGuiMouseButton;
  MMY, MMX: Integer;
  P: TXProject;
begin
  FField0487 := Shift;
  if (FRestrictSelection and Sub_007415A0(3)) or Sub_007415A0(2) or Sub_007415A0(1) then
  begin
    if (GetGuiBaseControl.FCameraControl <> nil) and GetGuiBaseControl.FCameraControl.FVisible then
      GetGuiBaseControl.FCameraControl.Sub_0086A8DC(Sender, Shift, X, Y);   { VMT +124 }
    GetGuiBaseControl.Sub_0076D08C;
  end
  else if FMouseState = 2 then
  begin
    if GetGuiBaseControl.Sub_0076C7F0(X, Y) and (Shift * [ssLeft, ssRight, ssMiddle] <> []) then
    begin
      if ssLeft in Shift then
        B := gmbLeft
      else if ssRight in Shift then
        B := gmbRight
      else
        B := gmbMiddle;
      MMX := Sub_004A6A5C(GetGuiBaseControl.FMiniMap.Sub_00776040(X));
      MMY := Sub_004A6A5C(GetGuiBaseControl.FMiniMap.Sub_00776118(Y));
      GetGuiBaseControl.Sub_0076CD04(0, B, Shift, MMX, MMY);
    end;
    Exit;
  end
  else
  begin
    GetGuiBaseControl.Sub_0086A8DC(Sender, Shift, X, Y);   { VMT +124 }
    if GetGuiBaseControl.Sub_0076FE78 <> nil then
      Exit;
  end;
  P := TXProject(FProject);
  if (ssMiddle in Shift) and (FCameraControlMode = 1) and FField0180 then
    Sub_00741510(P.FMouseDeltaX, P.FMouseDeltaY);
  if Sub_00742094 <> 0 then
    Sub_0074209C(PXManagerVector2(@TXProject(FProject).FMouseRay)^, TXProject(FProject).FMouseX,
      TXProject(FProject).FMouseY);
  if Sub_0074148C <> 0 then
    Sub_007414D4(PXManagerVector2(@TXProject(FProject).FMouseRay)^);
  if Sub_007413D0 <> 0 then
    Sub_00741438;
end;

procedure TXGameManager.Sub_007417E4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  MMY, MMX: Integer;
begin
  FField0487 := Shift;
  GetGuiBaseControl.Sub_0086A67C(Sender, TOSWGuiMouseButton(Button), Shift, X, Y);   { VMT +11C }
  if GetGuiBaseControl.Sub_0076FE78 <> nil then
    FMouseState := 3
  else if GetGuiBaseControl.Sub_0076C7F0(X, Y) then
  begin
    FMouseState := 2;
    MMX := Sub_004A6A5C(GetGuiBaseControl.FMiniMap.Sub_00776040(X));
    MMY := Sub_004A6A5C(GetGuiBaseControl.FMiniMap.Sub_00776118(Y));
    GetGuiBaseControl.Sub_0076CD04(-1, TOSWGuiMouseButton(Button), Shift, MMX, MMY);
  end
  else
  begin
    FMouseState := 1;
    case Button of
      mbLeft: TOSWKeyboard.Sub_005A2464(1);
      mbRight: TOSWKeyboard.Sub_005A2464(2);
      mbMiddle: TOSWKeyboard.Sub_005A2464(4);
    end;
    GetGuiBaseControl.Sub_007704C8;
  end;
  Sub_007415B4(Sender, Shift, X, Y);
end;

procedure TXGameManager.Sub_0074191C(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  MMY, MMX: Integer;
begin
  FField0487 := Shift;
  GetGuiBaseControl.Sub_0086AA7C(Sender, TOSWGuiMouseButton(Button), Shift, X, Y);   { VMT +120 }
  if Button = mbRight then
  begin
    case FCommandMode of
      1, 3:
        begin
          Sub_0074209C(PXManagerVector2(@TXProject(FProject).FMouseRay)^, TXProject(FProject).FMouseX,
            TXProject(FProject).FMouseY);
          if FField00D4 = 1 then
            Sub_00742918;
          Sub_007422B8(3);
          if FCommandMode = 3 then
            FCommandMode := 0;
        end;
      5, 12:
        begin
          Sub_007414D4(PXManagerVector2(@TXProject(FProject).FMouseRay)^);
          Sub_00741494(3);
          if FCommandMode = 12 then
          begin
            Sub_00741538(7);
            FCommandMode := 0;
          end;
        end;
      9:
        begin
          Sub_00741538(8);
          FCommandMode := 0;
        end;
      10:
        begin
          Sub_00741538(7);
          FCommandMode := 0;
        end;
      11:
        begin
          Sub_00741538(8);
          Sub_00741538(7);
          FCommandMode := 0;
        end;
    end;
  end
  else if Button = mbLeft then
  begin
    if Sub_007413D0 <> 0 then
      Sub_007413D4(3);
  end;
  Sub_007415B4(Sender, Shift, X, Y);
  if FMouseState = 1 then
  begin
    case Button of
      mbLeft: TOSWKeyboard.Sub_005A24B4(1);
      mbRight: TOSWKeyboard.Sub_005A24B4(2);
      mbMiddle: TOSWKeyboard.Sub_005A24B4(4);
    end;
    GetGuiBaseControl.Sub_007704C8;
  end
  else if FMouseState = 2 then
  begin
    MMX := Sub_004A6A5C(GetGuiBaseControl.FMiniMap.Sub_00776040(X));
    MMY := Sub_004A6A5C(GetGuiBaseControl.FMiniMap.Sub_00776118(Y));
    GetGuiBaseControl.Sub_0076CD04(1, TOSWGuiMouseButton(Button), Shift, MMX, MMY);
  end;
  FMouseState := 0;
end;

procedure TXGameManager.Sub_00741B50(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  GetGuiBaseControl.Sub_0076BF8C(Sender, Shift, WheelDelta, MousePos);
  if (FCameraControlMode = 1) and FField0179 then
  begin
    if WheelDelta > 0 then
      Sub_007414F0(TXProject(FProject).GetCamera.FElasticDistance - FField010C)
    else
      Sub_007414F0(TXProject(FProject).GetCamera.FElasticDistance + FField010C);
  end;
end;

procedure TXGameManager.Sub_00741BE8(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXGameManager.Sub_00741C00(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXGameManager.Sub_00741C18(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  GameUnit214.Sub_005A2464(Key);
  GetGuiBaseControl.Sub_0076E864(Key, Shift);
  GetGuiBaseControl.Sub_007704C8;
end;

procedure TXGameManager.Sub_00741C54(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  GameUnit214.Sub_005A24B4(Key);
  GetGuiBaseControl.Sub_0076EABC(Key, Shift);
  GetGuiBaseControl.Sub_007704C8;
end;

procedure TXGameManager.Sub_00741C90;
var
  NewCmds: TXCmds;
  GUI: TXBaseControl;
  I: Integer;
  Changed: Boolean;
  Obj: TOSWBaseSceneObject;
  GO: TXGameObject;
  Cmd: TXCmd;
  B: TOSWBaseSceneObject;
begin
  FSelectionChanged := True;
  if FProject = nil then
    Exit;
  if TXProject(FProject).GetScene = nil then
    Exit;
  if GetGuiBaseControl = nil then
    Exit;
  if FField0830 then
    Exit;
  if (FField0759 > 0) and (FField0600 <> 4) then
    Exit;
  TXProject(FProject).GetScene.Sub_004CFEDC;
  if FField0762 then
  begin
    if FPickedObjects.Sub_0075E0F4 > 0 then
    begin
      NewCmds := TXCmds.Create;
      for I := 0 to FPickedObjects.Sub_0075E0F4 - 1 do
        if FPickedObjects.Sub_0075DF14(I) is TXGroup then
          NewCmds.Sub_00849518(TXGroup(FPickedObjects.Sub_0075DF14(I)).FCmds)
        else if FPickedObjects.Sub_0075DF14(I) is TXGameObject then
        begin
          GO := TXGameObject(FPickedObjects.Sub_0075DF14(I));
          if GO.Sub_007C73D0 <> nil then
            NewCmds.Sub_00849518(TXCmds(GO.Sub_007C73D0));
        end;
      Changed := False;
      if NewCmds.Count = FCommands.Count then
      begin
        for I := 0 to NewCmds.Count - 1 do
          if not NewCmds.Sub_00849500(FCommands.Sub_00849334(I)) then
          begin
            Changed := True;
            Break;
          end;
      end
      else
        Changed := True;
      if Changed then
      begin
        GUI := GetGuiBaseControl;
        FCommands.Assign(NewCmds);
        FField0758.Clear;
        for I := GUI.FLayer2B8.Sub_004C9D90 - 1 downto 0 do
        begin
          Obj := GUI.FLayer2B8.Sub_004C9D70(I);
          if Obj is TXButton then
          begin
            Obj.SetVisible(False);   { VMT +38 }
            Obj.Tag := 0;
            TXButton(Obj).FGuiName := '';
            FField0758.Sub_0089E558(Obj);
          end;
        end;
        for I := 0 to FCommands.Count - 1 do
        begin
          Cmd := FCommands.Sub_00849334(I);
          if Cmd.FVisible then
          begin
            B := TOSWBaseSceneObject(FField0758.Sub_0089E560);
            if B = nil then
              B := GUI.Sub_0076F918('', '', 0, GUI.FLayer2B8);
            GUI.Sub_0076F828(TOSWBaseGuiControl(B), Cmd);
            TXButton(B).FOnButtonClick := Sub_00742010;
            B.SetVisible(True);
            B.Tag := PtrInt(Cmd);
          end;
        end;
      end;
      NewCmds.Free;
    end
    else
    begin
      FCommands.Clear;
      GUI := GetGuiBaseControl;
      for I := GUI.FLayer2B8.Sub_004C9D90 - 1 downto 0 do
      begin
        Obj := GUI.FLayer2B8.Sub_004C9D70(I);
        if Obj is TXButton then
        begin
          Obj.SetVisible(False);
          Obj.Tag := 0;
          TXButton(Obj).FGuiName := '';
        end;
      end;
    end;
  end;
  if FField0759 = 0 then
  begin
    if FSelectionChanged then
      GetGuiBaseControl.Sub_0076FF2C;
    FSelectionChanged := False;
  end;
  TXProject(FProject).GetScene.Sub_004CFEE0;
end;

procedure TXGameManager.Sub_00742010(A: TObject);
begin
  TXProject(FProject).GetScene.Sub_004CFEDC;
  if (A is TXButton) and (TXButton(A).Tag <> 0) then
    SetGUICommand(TXCmd(TXButton(A).Tag));   { button +0C (Tag) holds its command }
  TXProject(FProject).GetScene.Sub_004CFEE0;
end;

procedure TXGameManager.Sub_00742054(Node: TObject);
begin
  FField010C := 1.0;
  FField0110 := 0.5;
end;

procedure TXGameManager.Sub_0074206C(Node: TObject);
begin
end;

function TXGameManager.GetStretchBrush: TXStretchBrush;
begin
  if GetRenderTree <> nil then
    Result := TXRenderTree(GetRenderTree).FStretchBrush
  else
    Result := nil;
end;

function TXGameManager.Sub_00742094: Byte;
begin
  Result := FField00D4;
end;

procedure TXGameManager.Sub_0074209C(const P: TXManagerVector2; A, B: Integer);
begin
  Sub_004A2188(FField00C8, P[0], 0, -P[1]);
  FField009C := A;
  FField00A0 := B;
end;

procedure TXGameManager.Sub_007420D8(const P: TXManagerVector2; X, Y: Integer);
var
  L: TPersistentObjectList;
  V14: TVector;
  V2C, V38, V20, MR: TAffineVector;
begin
  L := TPersistentObjectList.Create;
  TXProject(FProject).Sub_00717620(V14);
  V2C := Sub_004A215C(V14);
  V38 := Sub_004A215C(TXProject(FProject).GetCamera.Sub_004CA428);
  TXProject(FProject).GetSpacePartition.RayCastObjects(L, V38, V2C);
  V2C := Sub_004A215C(TXProject(FProject).GetCamera.Sub_004CA428);
  TXProject(FProject).GetSpacePartition.SortByDistance(L, V2C);
  if not FField0829.Sub_00792420 or (L.Count = 0) then
    Sub_004A2188(FField00BC, V14[0], 0, V14[2])
  else
  begin
    if L.Sub_0089DF30(0) is TXGameObject then
      V20 := Sub_004A215C(TOSWBaseSceneObject(L.Sub_0089DF30(0)).Sub_004CA428)
    else
      V20 := Sub_004A215C(V14);
    Sub_004A2188(FField00BC, V20[0], 0, V20[2]);
  end;
  MR := TXProject(FProject).FMouseRay;
  V2C := Sub_004A2144(MR[0], MR[2], -MR[1]);
  Sub_0073FA38(FField0834, Sub_004A215C(TXProject(FProject).GetCamera.Sub_004CA428), V2C,
    TObject(FStretchGameObject), FField0833);
  FCommandTarget.Sub_00890D00(FField00BC);
  FField0094 := X;
  FField0098 := Y;
  if not FRestrictSelection then
    FField00A4 := TXProject(FProject).Sub_00716420(X, Y);
  L.Free;
end;

procedure TXGameManager.Sub_007422B8(Value: Byte);
begin
  FField00D4 := Value;
  if Value <> 0 then
    Sub_00741538(2);
end;

procedure TXGameManager.Sub_007422CC;
begin
end;

procedure TXGameManager.Sub_007422D0;
var
  Cam: TXCamera;
  R: TXCameraRestrictInfo;
  I: Integer;
begin
  FField1011 := True;
  TOSWKeyboard.Sub_005A2438;
  GetGuiBaseControl.Sub_007703D4;
  FField0829 := TXPlayers(GetPlayers).FFrmPoint;
  FField0600 := 0;
  Cam := TXProject(FProject).GetCamera;
  if Cam <> nil then
  begin
    Cam.Sub_007AEF44(nil);
    R := Cam.FRestrictInfo;
    R.MinX := -(TXProject(FProject).GetTerrain.FD4 / 2.0 - 1.0);
    R.MaxX := TXProject(FProject).GetTerrain.FD4 / 2.0 - 1.0;
    R.MinZ := -(TXProject(FProject).GetTerrain.FD8 / 2.0 - 1.0);
    R.MaxZ := TXProject(FProject).GetTerrain.FD8 / 2.0 - 1.0;
    Cam.Sub_007AB648(R);
    Cam.Sub_007AC124(True);
  end;
  if (FField0827 = nil) or (FField0827.Owner <> FPlayer) then
  begin
    FField0827.Free;
    FField0827 := TXStretchGroupCollection.Create(FPlayer);
    FField0827.FField0985 := True;
  end;
  FField0830 := True;
  if FPlayer <> nil then
    for I := 0 to TXPlayer(FPlayer).FGroups.Count - 1 do
      if TXGroups(TXPlayer(FPlayer).FGroups).Sub_007C00F0(I).FPicked then
        FPickedObjects.Sub_0075DFE4(TXGroups(TXPlayer(FPlayer).FGroups).Sub_007C00F0(I));   { VMT +4 }
  FField0830 := False;
  Sub_00741C90;
  TXProject(FProject).GetCamera.FField0139 := FPlayer;
  Cam := TXProject(FProject).GetCamera;
  Cam.FDynamicFocalLength := True;
  Cam.FDynamicDOF := True;
  if Cam.FBounded then
    Cam.Sub_007AD7E0;
end;

function TXGameManager.Sub_007424B8: Boolean;
begin
  Result := Sub_007415A0(6);
end;

function TXGameManager.GetIsMouseNavigationMode: Boolean;
begin
  Result := Sub_007424B8;
end;

procedure TXGameManager.SetCameraControlMode(Value: Byte);
var
  C: TXCamera;
begin
  FCameraControlMode := Value;
  TXProject(FProject).GetCamera.Sub_007AC124(Value = 1);
  C := TXProject(FProject).GetCamera;
  C.FField0230 := not C.FField0100;
end;

procedure TXGameManager.SetFormationSLogic(Value: TXFormationLogicBase);
begin
  if Value = nil then
    Value := TXPlayers(GetPlayers).FFrmPoint;   { players +74 }
  FField0829 := Value;
end;

procedure TXGameManager.Sub_00742518(Value: Byte);
var
  P: TXProject;
begin
  if Sub_007415A0(3) then
    Exit;
  Sub_00742890(True);
  if Value = 0 then
    Exit;
  SetGUICommand(nil);
  Sub_007425E0;
  FField0600 := Value;
  Sub_007413D4(1);
  Sub_007413E8;
  P := TXProject(FProject);
  FField000C := P.FMouse.DownPos.X;
  FField0010 := P.FMouse.DownPos.Y;
  FField0014 := P.FMouse.DownPos.X;
  FField0018 := P.FMouse.DownPos.Y;
  if not FRestrictSelection then
  begin
    FField001C := P.Sub_00716420(P.FMouse.DownPos.X, P.FMouse.DownPos.Y);
    FField0028 := P.Sub_00716420(P.FMouse.DownPos.X, P.FMouse.DownPos.Y);
  end;
end;

procedure TXGameManager.Sub_007425E0;
begin
  Inc(FField0759);
  if FField0759 = 1 then
    GetGuiBaseControl.Sub_0076FEFC;
end;

procedure TXGameManager.Sub_00742600;
begin
  if FField0759 > 0 then
  begin
    Dec(FField0759);
    if (FField0759 = 0) and FSelectionChanged then
      Sub_00741C90;
  end;
end;

procedure TXGameManager.Sub_00742628(Clear: Boolean);
begin
  if Sub_007415A0(3) then
  begin
    FField004C := 0;
    TXSelectionBrush(GetSelectionBrush).SetVisible(False);   { VMT +38 }
    Sub_0074155C(3);
    FField0600 := 0;
    Sub_00742600;
    if Clear then
      FActiveCommand := nil;
  end;
end;

procedure TXGameManager.Sub_00742674;
begin
  GetGuiBaseControl.Sub_0076FECC;
end;

procedure TXGameManager.Sub_00742688;
var
  P: TXProject;
begin
  Sub_00742628(True);
  if FActiveCommand = nil then
    SetGUICommand(FCommands.GetDefaultCmd);
  P := TXProject(FProject);
  if FCommandMode in [1, 2, 3] then
  begin
    if FCommandMode = 2 then
    begin
      FCommandTarget.Sub_00890D34(0, TXProject(FProject).FMouseRay[0]);
      FCommandTarget.Sub_00890D34(1, 0);
      FCommandTarget.Sub_00890D34(2, -TXProject(FProject).FMouseRay[1]);
      FCommandMode := 3;
    end;
    Sub_007422B8(1);
    Sub_007420D8(PXManagerVector2(@P.FMouseRay)^, P.FMouseX, P.FMouseY);
    P := TXProject(FProject);
    Sub_0074209C(PXManagerVector2(@P.FMouseRay)^, P.FMouseX, P.FMouseY);
  end
  else if FCommandMode in [4, 6, 7] then
  begin
    FCommandTarget.Sub_00890D34(0, TXProject(FProject).FMouseRay[0]);
    FCommandTarget.Sub_00890D34(1, 0);
    FCommandTarget.Sub_00890D34(2, -TXProject(FProject).FMouseRay[1]);
    if FCommandMode = 4 then
      FCommandMode := 9
    else if FCommandMode = 6 then
      FCommandMode := 10
    else if FCommandMode = 7 then
      FCommandMode := 11;
  end
  else if FCommandMode in [5, 8, 12] then
  begin
    if FCommandMode = 8 then
    begin
      FCommandTarget.Sub_00890D34(0, TXProject(FProject).FMouseRay[0]);
      FCommandTarget.Sub_00890D34(1, 0);
      FCommandTarget.Sub_00890D34(2, -TXProject(FProject).FMouseRay[1]);
      FCommandMode := 12;
    end;
    Sub_00741494(1);
    Sub_007414A8(PXManagerVector2(@TXProject(FProject).FMouseRay)^);
    Sub_007414D4(PXManagerVector2(@TXProject(FProject).FMouseRay)^);
  end;
end;

procedure TXGameManager.Sub_00742890(Clear: Boolean);
begin
  if Sub_007415A0(2) then
  begin
    FField00D4 := 0;
    GetStretchBrush.Sub_00795CCC(False);
    Sub_0074155C(2);
    FCommandMode := 0;
    if Clear then
      FActiveCommand := nil;
  end;
  if Sub_007415A0(1) then
  begin
    FField00D4 := 0;
    TOSWBaseSceneObject(GetArrowBrush).SetVisible(False);   { VMT +38 }
    Sub_0074155C(1);
    FCommandMode := 0;
    if Clear then
      FActiveCommand := nil;
  end;
end;

procedure TXGameManager.Sub_00742918;
var
  I: Integer;
begin
  FField0827.Sub_0079AE44(TXPlayer(FPlayer).FStretchGroups);   { VMT +4 }
  FField0827.Sub_0079AEA8;                                     { VMT +14 }
  for I := FPickedObjects.FObjects.Count - 1 downto 0 do
    if (FPickedObjects.FObjects.Sub_0089DF30(I) is TXGroup) and
      (TXGroup(FPickedObjects.FObjects.Sub_0089DF30(I)).GetCountGameObjects > 0) then
      FField0827.Sub_0079ADDC(TXGroup(FPickedObjects.FObjects.Sub_0089DF30(I)));   { VMT +8 }
  GetGuiBaseControl.Sub_007700A0;
  if FField0827.Sub_0079AF6C > 0 then
  begin
    TMethod(GetStretchBrush.FField0543).Data := Self;
    TMethod(GetStretchBrush.FField0543).Code := @TXGameManager.Sub_0073EFCC;   { height callback }
    if FField1011 then
      GetStretchBrush.Sub_00795D20
    else
      GetStretchBrush.Sub_00795CCC(False);
    FField00D4 := 2;
    FField0831 := True;
    Sub_0073FD54;
  end
  else
  begin
    FField00D4 := 0;
    Sub_0074155C(2);
  end;
end;

procedure TXGameManager.SetUseTargetBrush(Value: Boolean);
begin
  FField0836 := Value;
  GetStretchBrush.FField0846 := Value;
end;

function TXGameManager.Sub_00742A48: Boolean;
begin
  { 742A90, setb, xor 1: False with NaN }
  Result := Sub_004A323C(FField0094 - FField009C, FField0098 - FField00A0) >= 25.0;
end;

procedure TXGameManager.Sub_00742AA0(Value: Single);
begin
  FField010C := Value;
end;

procedure TXGameManager.Sub_00742AB0(Value: Single);
begin
  FField0110 := Value;
end;

procedure TXEditManager.Sub_0073E674;
var
  WC: TXWallConstructor;
begin
  if FMode = 7 then
  begin
    WC := TXProject(FProject).FWallConstructor;
    WC.Member1104 := FField0044;
    if not WC.Sub_00745378(True) then
      TXProject(FProject).FWallConstructor.Sub_00745B10(False, FField0044[0], FField0044[2]);
  end;
end;

procedure TXEditManager.Sub_0073E6C0(Value: Byte);
begin
  FMode := Value;
end;

function TXEditManager.Sub_0073E6C4: TObject;
var
  B: TXEditorBrush;
begin
  B := TXEditorBrush(TXProject(FProject).GetRenderTree.FOutShaderRender.Sub_004CBC90('editorbrush', True));
  if B = nil then
  begin
    B := TXEditorBrush(TXProject(FProject).GetRenderTree.FOutShaderRender.Sub_004C9EE4(TXEditorBrush));   { VMT +6C }
    B.Name := 'editorbrush';   { VMT +18 SetName }
    B.FShowGroupTransform := True;
    B.FShowWorldTransform := False;
    B.FShowBoundingBox := True;
    B.FMode := 1;
    B.F214 := Integer(PtrInt(FProject));
  end;
  Result := B;
end;

procedure TXEditManager.Sub_0073E750;
var
  I: Integer;
begin
  TXEditorBrush(Sub_0073E6C4).Sub_00743D9C;
  for I := FField0164.Sub_0075E0F4 - 1 downto 0 do
    if FField0164.FObjects.Sub_0089DF30(I) is TOSWBaseSceneObject then
      TXEditorBrush(Sub_0073E6C4).Sub_00743DA8(TComponent(FField0164.FObjects.Sub_0089DF30(I)));
end;

procedure TXEditManager.Sub_0073E8C0(var Value: Single; X, Y: Single);
begin
  Value := Sub_0073EA00.Sub_0080FFE0(X, Y);
end;

procedure TXEditManager.Sub_0073E8E4;
var
  SB: TXSelectionBrush;
begin
  if FMode = 8 then
    Exit;
  SB := TXSelectionBrush(Sub_0073EA34);
  FField0164.Sub_0075E264(True, SB.FPointB0[0], SB.FPointB0[1], TXSelectionBrush(Sub_0073EA34).FPointC8[0],
    TXSelectionBrush(Sub_0073EA34).FPointC8[1]);
  if Assigned(FOnPicked) then
    FOnPicked(Self, 2);
  Sub_0073E750;
end;

procedure TXEditManager.Sub_0073E954;
var
  V0, VC: TAffineVector;
begin
  if Sub_0073EA34 = nil then
    Exit;
  V0 := TXProject(FProject).Sub_00716420(FX1, FY1);
  VC := TXProject(FProject).Sub_00716420(FX2, FY2);
  TXSelectionBrush(Sub_0073EA34).Sub_00511560(V0[0], V0[2], VC[0], VC[2]);
  if Sub_0073EA20 <> nil then
  begin
    TXPatternMask(Sub_0073EA20).FieldAC := V0;
    TXPatternMask(Sub_0073EA20).FieldB8 := VC;
  end;
end;

function TXEditManager.Sub_0073EA00: TXTerrain;
begin
  Result := TXRenderTree(Sub_0073EA48).FTerrain;
end;

function TXEditManager.Sub_0073EA14: TObject;
begin
  Result := TXProject(FProject).FMap.FWorld;
end;

function TXEditManager.Sub_0073EA20: TOSWBaseSceneObject;
begin
  Result := TXProject(FProject).GetRenderTree.FPatternMask;
end;

function TXEditManager.Sub_0073EA34: TOSWBaseSceneObject;
begin
  Result := TXRenderTree(Sub_0073EA48).FSelectionBrush;
end;

function TXEditManager.Sub_0073EA48: TObject;
begin
  Result := TXProject(FProject).GetRenderTree;
end;

function TXEditManager.Sub_0073EA54: TObject;
begin
  Result := TXRenderTree(Sub_0073EA48).FCameraList;
end;

function TXEditManager.Sub_0073EA68: Byte;
begin
  Result := FField0050;
end;

procedure TXEditManager.Sub_0073EA6C(Value: Byte);
begin
  FField0050 := Value;
  if Value <> 3 then
    Sub_0073DBDC(2);
end;

procedure TXEditManager.Sub_0073EA80;
var
  P: TXProject;
begin
  P := TXProject(FProject);
  Sub_004A2188(FField0038, P.FMouseRay[0], 0, -P.FMouseRay[1]);
  FX1 := P.FMouseX;
  FY1 := P.FMouseY;
end;

procedure TXEditManager.Sub_0073EABC;
var
  P: TXProject;
begin
  P := TXProject(FProject);
  Sub_004A2188(FField0044, P.FMouseRay[0], 0, -P.FMouseRay[1]);
  FX2 := P.FMouseX;
  FY2 := P.FMouseY;
end;

procedure TXEditManager.Sub_0073EAF8(const V: TAffineVector);
var
  L: TAffineVector;
begin
  L := V;
  Sub_0073DBDC(3);
  FField0054[0] := L[0];
  FField0054[2] := L[2];
end;

procedure TXEditManager.Sub_0073EB28(A: Single);
begin
  Sub_0073DBDC(4);
  FField0054[1] := TXProject(FProject).GetCamera.Sub_007A5D2C + A;
end;

procedure TXEditManager.Sub_0073EB50(A: Single);
begin
  Sub_0073DBDC(5);
  FField0060 := A;
end;

procedure TXEditManager.Sub_0073EB6C(A, B: Single);
begin
  Sub_0073DBDC(6);
  FField0064 := A;
  FField0068 := B;
end;

procedure TXEditManager.Sub_0073EB8C;
var
  I: Integer;
  Off, Pos: TAffineVector;
begin
  if FField009C = nil then
    Exit;
  for I := 0 to FField01E0 - 1 do
  begin
    if I = 0 then
    begin
      Off[0] := 0;
      Off[1] := 0;
      Off[2] := 0;
    end
    else
    begin
      Off[0] := Sub_004A2B6C(-FField01E4 / 2.0, FField01E4 / 2.0, Random);
      Off[1] := 0;
      Off[2] := Sub_004A2B6C(-FField01E4 / 2.0, FField01E4 / 2.0, Random);
    end;
    if TXProject(FProject).FPlayers.Sub_0078FEC0(TXPlayer(FField009C)) >= 0 then
    begin
      Pos := Sub_004A2338(FField0074, Off);
      FField0164.Sub_0075DFE4(TXPlayer(FField009C).Sub_0078EC3C(FField0070, FField006C, Pos, FField0080[0],
        FField0080[1], FField0080[2], FField0080[3], FField0080[4], FField0080[5], FField0080[6]));   { VMT +4 }
      Sub_0073E750;
    end;
  end;
end;

procedure TXEditManager.Sub_0073ECE0;
var
  I: Integer;
  V: TAffineVector;
begin
  for I := 0 to FField0164.Sub_0075E0F4 - 1 do
    if FField0164.Sub_0075DF14(I) is TXGameObject then
    begin
      Sub_004A2188(V, FField00A0, 0, FField00A4);
      TXGameObject(FField0164.Sub_0075DF14(I)).FField0379 := False;
      TOSWBaseSceneObject(FField0164.Sub_0075DF14(I)).FPosition.Sub_00890AF4(V);
    end
    else if FField0164.Sub_0075DF14(I) is TXDecal then
    begin
      Sub_004A2188(V, FField00A0, 0, FField00A4);
      TOSWBaseSceneObject(FField0164.Sub_0075DF14(I)).FPosition.Sub_00890AF4(V);
    end;
end;

procedure TXEditManager.Sub_0073EDBC;
var
  I: Integer;
  V: TVector;
begin
  for I := 0 to FField0164.Sub_0075E0F4 - 1 do
    if FField0164.Sub_0075DF14(I) is TXGameObject then
    begin
      Sub_004A229C(V, TOSWBaseSceneObject(FField0164.Sub_0075DF14(I)).FDirection.FCoords);
      TOSWBaseSceneObject(FField0164.Sub_0075DF14(I)).Sub_004CB614(FField00A8, V);
    end;
end;

procedure TXEditManager.Sub_0073EE34(const R: TXEditRecord20; AD4: Byte; AB8, ABC: Single; AD5: Byte);
var
  L: TXEditRecord20;
begin
  L := R;
  Sub_0073DBDC(10);
  FField00B8 := AB8;
  FField00BC := ABC;
  FField00D5 := AD5;
  FField00D4 := AD4;
  if AD5 <> 0 then
    FField00C0 := TMapTerrainPaint(L);   { same 20 bytes }
end;

procedure TXEditManager.Sub_0073EE94(AD8: Byte; ADC, AE0: LongInt; AE4: Byte; AE8: LongInt; AEC: Single; AF0: Byte);
begin
  Sub_0073DBDC(11);
  FField00D8 := AD8;
  FField00DC := ADC;
  FField00E0 := AE0;
  FField00E4 := AE4;
  FField00E8 := AE8;
  FField00EC := AEC;
  FField00F0 := AF0;
end;

procedure TXEditManager.Sub_0073EEEC(AFC: Integer; A104: Byte; AF4, AF8: Single; A100: Single);
begin
  Sub_0073DBDC(13);
  FField00F4 := AF4;
  FField00F8 := AF8;
  FField00FC := AFC;
  FField0100 := A100;
  FField0104 := A104;
end;

procedure TXEditManager.Sub_0073EF30(A114, A115: Byte; A108, A10C, A110: Single);
begin
  Sub_0073DBDC(15);
  FField0108 := A108;
  FField010C := A10C;
  FField0110 := A110;
  FField0114 := A114;
  FField0115 := A115;
end;

procedure TXEditManager.Sub_0073EF78(const R: TXEditPaintRecord; A148: Byte; A13C, A140: Single; A144: LongInt;
  A14C: Single);
begin
  Sub_0073DBDC(16);
  FField013C := A13C;
  FField0140 := A140;
  FField0144 := A144;
  FField0148 := A148;
  FField014C := A14C;
  FField0150 := R;
end;

end.
