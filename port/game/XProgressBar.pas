unit XProgressBar;
{$I oc3.inc}

{ The load/save progress bar of the game (native unit XProgressBar): TXProgressBar (VMT 0x7699DC, parent
  XGuiLayer.TXGuiLayer, InstanceSize $298) and its progress kinds TXProgressBarType* (VMT 0x7694D4.., base
  InstanceSize $14). Layouts from port/decl/XProgressBar.pas; ported from this repository's decomp/ recovery and the
  disassembly of decomp/game-g/cossacks.exe.

  Virtual slots of TXProgressBarTypeBase: 0 Create(AOwner), 1 load from a parser struct, 2 save to a parser struct,
  3 reset, 4 apply a progress (0..1, abstract).
  Overridden slots of TXProgressBar: 11 Create (0x769C6C), 12 DoProgress (0x769F60), 30 DeleteChildren (0x769FDC),
  50 render (0x76AFC4, empty), 53 load from parser (0x76ABD8), 54 save to parser (0x76ADA0),
  92 load from file (0x769EA8). }

interface

uses
  Classes, SysUtils, OC3Random, OSWPersistentClasses, OSWGeometry, OSWMisc, OSWTexture, OSWScene, OSWGui,
  OSWSerializer, XGuiLayer;

type
  TXProgressBar = class;

  TXProgressBarTypeBase = class(TObject)
  public
    FControl: TOSWBaseGuiControl;                { 04 }
    FMin: Integer;                               { 08 }
    FMax: Integer;                               { 0C }
    FProgressBar: TXProgressBar;                 { 10 }
    constructor Create(AOwner: TXProgressBar); virtual;                     { slot 0, 0x769FF8 }
    procedure LoadFromStruct(Node: TOSWParserStruct); virtual;              { slot 1, 0x76A030 }
    procedure SaveToStruct(Node: TOSWParserStruct); virtual;                { slot 2, 0x76A074 }
    procedure Reset; virtual;                                               { slot 3, 0x76A0B4 }
    procedure Update(Progress: Single); virtual; abstract;                  { slot 4 }
  end;

  TXProgressBarTypeClass = class of TXProgressBarTypeBase;

  TXProgressBarTypeStretchWidth = class(TXProgressBarTypeBase)
  public
    procedure Update(Progress: Single); override;                           { 0x76A1B4 }
  end;

  TXProgressBarTypeStretchHeight = class(TXProgressBarTypeBase)
  public
    procedure Update(Progress: Single); override;                           { 0x76A164 }
  end;

  TXProgressBarTypeOffsetWidth = class(TXProgressBarTypeBase)
  public
    procedure Update(Progress: Single); override;                           { 0x76A128 }
  end;

  TXProgressBarTypeOffsetHeight = class(TXProgressBarTypeBase)
  public
    procedure Update(Progress: Single); override;                           { 0x76A0EC }
  end;

  TXProgressBarTypeRotate = class(TXProgressBarTypeBase)
  public
    procedure Update(Progress: Single); override;                           { 0x76A0B8 }
  end;

  TXProgressBarTypeRandomMat = class(TXProgressBarTypeBase)
  public
    FSetup: TOSWParserStruct;                    { 14 }
    FApplied: Boolean;                           { 18 }
    constructor Create(AOwner: TXProgressBar); override;                    { 0x76A204 }
    destructor Destroy; override;                                           { 0x76A23C }
    procedure LoadFromStruct(Node: TOSWParserStruct); override;             { 0x76A324 }
    procedure SaveToStruct(Node: TOSWParserStruct); override;               { 0x76A36C }
    procedure Reset; override;                                              { 0x76A31C }
    procedure Update(Progress: Single); override;                           { 0x76A26C }
  end;

  TXProgressBarTypeRandomText = class(TXProgressBarTypeBase)
  public
    FSetup: TOSWParserStruct;                    { 14 }
    FApplied: Boolean;                           { 18 }
    constructor Create(AOwner: TXProgressBar); override;                    { 0x76A390 }
    destructor Destroy; override;                                           { 0x76A3C8 }
    procedure LoadFromStruct(Node: TOSWParserStruct); override;             { 0x76A5C4 }
    procedure SaveToStruct(Node: TOSWParserStruct); override;               { 0x76A60C }
    procedure Reset; override;                                              { 0x76A630 }
    procedure Update(Progress: Single); override;                           { 0x76A3F8 }
  end;

  TXProgressBarTypeRandomTextW = class(TXProgressBarTypeBase)
  public
    FSetup: TOSWParserStruct;                    { 14 }
    FApplied: Boolean;                           { 18 }
    constructor Create(AOwner: TXProgressBar); override;                    { 0x76A638 }
    destructor Destroy; override;                                           { 0x76A670 }
    procedure LoadFromStruct(Node: TOSWParserStruct); override;             { 0x76A930 }
    procedure SaveToStruct(Node: TOSWParserStruct); override;               { 0x76A978 }
    procedure Reset; override;                                              { 0x76A99C }
    procedure Update(Progress: Single); override;                           { 0x76A6A0 }
  end;

  TXProgressBarTypeSetup = class(TXProgressBarTypeBase)
  public
    FSetup: TOSWParserStruct;                    { 14 }
    constructor Create(AOwner: TXProgressBar); override;                    { 0x76A9A4 }
    destructor Destroy; override;                                           { 0x76A9E0 }
    procedure LoadFromStruct(Node: TOSWParserStruct); override;             { 0x76AA58 }
    procedure SaveToStruct(Node: TOSWParserStruct); override;               { 0x76AAA0 }
    procedure Update(Progress: Single); override;                           { 0x76AA10 }
  end;

  { one weighted part of the progress (dynamic array element, 8 bytes) }
  TXProgressBarPart = record
    Weight: Integer;                             { 00 }
    Progress: Integer;                           { 04 }
  end;
  TXProgressBarParts = array of TXProgressBarPart;

  TXProgressBar = class(TXGuiLayer)
  public   { read by XProject / XDScriptGui }
    FTypes: TPersistentObjectList;               { 280 progress kinds (owned) }
    FPosition: Integer;                          { 284 last shown percent, -1 = none }
    FShowCount: Integer;                         { 288 nested show calls }
    FFullScreen: Boolean;                        { 28C }
    FLoaded: Boolean;                            { 28D }
    FParts: TXProgressBarParts;                  { 290 }
    FProject: TObject;                           { 294 TXProject }
    constructor Create(AOwner: TComponent); override;                       { 0x769C6C }
    destructor Destroy; override;                                           { 0x769CD4 }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;   { slot 12, 0x769F60 }
    procedure Sub_004C9A64; override;                                       { slot 30, 0x769FDC }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;          { slot 50, 0x76AFC4 }
    procedure Sub_008689D0(Struct: TOSWParserStruct; Reset: Boolean); override; { slot 53, 0x76ABD8 }
    procedure Sub_00868E68(Struct: TOSWParserStruct); override;             { slot 54, 0x76ADA0 }
    function Sub_005A90AC(const FileName: AnsiString): Boolean; override;   { slot 92, 0x769EA8 }
    { non-virtual }
    function Sub_00769D0C(Index, Value: Integer): Boolean;                  { set the progress of a part }
    procedure Sub_00769E24;                                                 { show (nested) }
    procedure Sub_00769E60;                                                 { hide (nested) }
    procedure Sub_00769E90;                                                 { hide now }
    procedure Sub_00769FD0;                                                 { clean the progress kinds }
    procedure Sub_0076AAC4(Obj: TOSWBaseSceneObject);                       { localize the captions }
    function Sub_0076AF20(AWeight: Integer): Integer;                       { add a part }
    procedure Sub_0076AF78;                                                 { clear the parts }
    property FField294: TObject read FProject write FProject;
  end;

var
  G_009051B4: TPersistentObjectList;   { registered progress kinds (class references) }

procedure Sub_00769BA0(AClass: TXProgressBarTypeClass);                     { register a progress kind }
function Sub_00769BC8(Name: AnsiString): TXProgressBarTypeClass;            { progress kind by class name }

implementation

uses
  XProject, XResource, XLocaleTable, XWideTable;

type
  { access to the protected members of the OSWGui classes (the original reached them directly) }
  TGuiAccess = class(TOSWBaseGui);
  TGuiTextAccess = class(TOSWBaseGuiTextControl);
  TGuiControlAccess = class(TOSWBaseGuiControl);

const
  c100: Single = 100;
  c09: Extended = 0.9;

{ 0x769BA0 }
procedure Sub_00769BA0(AClass: TXProgressBarTypeClass);
begin
  if G_009051B4.Sub_0089DF38(TObject(Pointer(AClass))) < 0 then
    G_009051B4.Sub_0089DD90(TObject(Pointer(AClass)));
end;

{ 0x769BC8 }
function Sub_00769BC8(Name: AnsiString): TXProgressBarTypeClass;
var
  I: Integer;
  S: AnsiString;
begin
  for I := 0 to G_009051B4.FCount - 1 do
  begin
    Result := TXProgressBarTypeClass(Pointer(G_009051B4.Sub_0089DF30(I)));
    S := Result.ClassName;
    if SameText(S, Name) then Exit;
  end;
  Result := nil;
end;

{ ---- TXProgressBarTypeBase ---- }

{ 0x769FF8 }
constructor TXProgressBarTypeBase.Create(AOwner: TXProgressBar);
begin
  FControl := nil;
  FMin := 0;
  FMax := 1;
  FProgressBar := AOwner;
end;

{ 0x76A030 }
procedure TXProgressBarTypeBase.LoadFromStruct(Node: TOSWParserStruct);
begin
  FMin := Node.Sub_00896A8C('min', 0);
  FMax := Node.Sub_00896A8C('max', 0);
end;

{ 0x76A074 }
procedure TXProgressBarTypeBase.SaveToStruct(Node: TOSWParserStruct);
begin
  Node.Sub_008970B0('min', FMin);
  Node.Sub_008970B0('max', FMax);
end;

{ 0x76A0B4 }
procedure TXProgressBarTypeBase.Reset;
begin
end;

{ ---- geometric kinds ---- }

{ 0x76A1B4 }
procedure TXProgressBarTypeStretchWidth.Update(Progress: Single);
var
  V: Integer;
begin
  V := Sub_004A698C(Sub_004A2B6C(FMin, FMax, Progress));
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  TGuiAccess(FControl).FWidth := V;
  {$POP}
  FControl.Sub_008687C0(V);
end;

{ 0x76A164 }
procedure TXProgressBarTypeStretchHeight.Update(Progress: Single);
var
  V: Integer;
begin
  V := Sub_004A698C(Sub_004A2B6C(FMin, FMax, Progress));
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  TGuiAccess(FControl).FHeight := V;
  {$POP}
  FControl.Sub_008687C8(V);
end;

{ 0x76A128 }
procedure TXProgressBarTypeOffsetWidth.Update(Progress: Single);
begin
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  TGuiAccess(FControl).FPositionX := Sub_004A698C(Sub_004A2B6C(FMin, FMax, Progress));
  {$POP}
end;

{ 0x76A0EC }
procedure TXProgressBarTypeOffsetHeight.Update(Progress: Single);
begin
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  TGuiAccess(FControl).FPositionY := Sub_004A698C(Sub_004A2B6C(FMin, FMax, Progress));
  {$POP}
end;

{ 0x76A0B8 }
procedure TXProgressBarTypeRotate.Update(Progress: Single);
begin
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  TGuiAccess(FControl).FRotation := Sub_004A2B6C(FMin, FMax, Progress);
  {$POP}
end;

{ ---- TXProgressBarTypeRandomMat ---- }

{ 0x76A204 }
constructor TXProgressBarTypeRandomMat.Create(AOwner: TXProgressBar);
begin
  inherited Create(AOwner);
end;

{ 0x76A23C }
destructor TXProgressBarTypeRandomMat.Destroy;
begin
  FSetup.Free;
  inherited Destroy;
end;

{ 0x76A324 }
procedure TXProgressBarTypeRandomMat.LoadFromStruct(Node: TOSWParserStruct);
begin
  inherited LoadFromStruct(Node);
  FSetup.Free;
  FSetup := Node.Sub_008959F8('setup');
  if FSetup <> nil then FSetup.Sub_00897D88;
end;

{ 0x76A36C }
procedure TXProgressBarTypeRandomMat.SaveToStruct(Node: TOSWParserStruct);
begin
  inherited SaveToStruct(Node);
  if FSetup <> nil then Node.Sub_00898270(FSetup, False);
end;

{ 0x76A31C }
procedure TXProgressBarTypeRandomMat.Reset;
begin
  FApplied := False;
end;

{ 0x76A26C: a random material name of the setup list on an image control }
procedure TXProgressBarTypeRandomMat.Update(Progress: Single);
var
  N: Integer;
  L: TOSWParserStruct;
  E: Extended;
begin
  if FSetup = nil then Exit;
  N := Sub_004A698C(Progress * c100);
  if (N >= FMin) and (N <= FMax) then
  begin
    if (not FApplied) and (FControl is TOSWImageGuiControl) and (FSetup.Sub_008959B0 > 0) then
    begin
      L := FSetup;
      E := L.Sub_008959B0 - 1;
      TOSWImageGuiControl(FControl).Sub_0086C8B8(L.Sub_00895D5C(Sub_004A6A5C(E * Random)).FValue);
    end;
    FApplied := True;
  end
  else
    FApplied := False;
end;

{ ---- TXProgressBarTypeRandomText ---- }

{ 0x76A390 }
constructor TXProgressBarTypeRandomText.Create(AOwner: TXProgressBar);
begin
  inherited Create(AOwner);
end;

{ 0x76A3C8 }
destructor TXProgressBarTypeRandomText.Destroy;
begin
  FSetup.Free;
  inherited Destroy;
end;

{ 0x76A5C4 }
procedure TXProgressBarTypeRandomText.LoadFromStruct(Node: TOSWParserStruct);
begin
  inherited LoadFromStruct(Node);
  FSetup.Free;
  FSetup := Node.Sub_008959F8('setup');
  if FSetup <> nil then FSetup.Sub_00897D88;
end;

{ 0x76A60C }
procedure TXProgressBarTypeRandomText.SaveToStruct(Node: TOSWParserStruct);
begin
  inherited SaveToStruct(Node);
  if FSetup <> nil then Node.Sub_00898270(FSetup, False);
end;

{ 0x76A630 }
procedure TXProgressBarTypeRandomText.Reset;
begin
  FApplied := False;
end;

{ 0x76A3F8: a random (localized) caption of the setup list on a text control and its text children }
procedure TXProgressBarTypeRandomText.Update(Progress: Single);
var
  N, I: Integer;
  L: TOSWParserStruct;
  E: Extended;
  S, T: AnsiString;
  Res: TXResource;
begin
  if FSetup = nil then Exit;
  N := Sub_004A698C(Progress * c100);
  if (N >= FMin) and (N <= FMax) then
  begin
    if (not FApplied) and (FControl is TOSWBaseGuiTextControl) and (FSetup.Sub_008959B0 > 0) then
    begin
      L := FSetup;
      E := L.Sub_008959B0;
      E := E - c09;
      S := L.Sub_00895D5C(Sub_004A6A5C(E * Random)).FValue;
      if (FProgressBar <> nil) and (FProgressBar.FProject <> nil) then
      begin
        T := TXProject(FProgressBar.FProject).Resource.LocaleTable.Sub_005DDBE8(S);
        if T <> '' then S := T;
        Res := TXProject(FProgressBar.FProject).Resource;
        S := TXLocaleTableList(Res.FLocaleTableList).Sub_005DE2D8(S);
      end;
      TOSWBaseGuiTextControl(FControl).Sub_0086BF48(S);
      for I := FControl.Sub_004C9D90 - 1 downto 0 do
        if FControl.Sub_004C9D70(I) is TOSWBaseGuiTextControl then
          TOSWBaseGuiTextControl(FControl.Sub_004C9D70(I)).Sub_0086BF48(S);
    end;
    FApplied := True;
  end
  else
    FApplied := False;
end;

{ ---- TXProgressBarTypeRandomTextW ---- }

{ 0x76A638 }
constructor TXProgressBarTypeRandomTextW.Create(AOwner: TXProgressBar);
begin
  inherited Create(AOwner);
end;

{ 0x76A670 }
destructor TXProgressBarTypeRandomTextW.Destroy;
begin
  FSetup.Free;
  inherited Destroy;
end;

{ 0x76A930 }
procedure TXProgressBarTypeRandomTextW.LoadFromStruct(Node: TOSWParserStruct);
begin
  inherited LoadFromStruct(Node);
  FSetup.Free;
  FSetup := Node.Sub_008959F8('setup');
  if FSetup <> nil then FSetup.Sub_00897D88;
end;

{ 0x76A978 }
procedure TXProgressBarTypeRandomTextW.SaveToStruct(Node: TOSWParserStruct);
begin
  inherited SaveToStruct(Node);
  if FSetup <> nil then Node.Sub_00898270(FSetup, False);
end;

{ 0x76A99C }
procedure TXProgressBarTypeRandomTextW.Reset;
begin
  FApplied := False;
end;

{ 0x76A6A0: like RandomText with wide captions: the wide table first, then the locale table, then %include%
  expansion of the locale table list (all through AnsiString conversions, as the original) }
procedure TXProgressBarTypeRandomTextW.Update(Progress: Single);
var
  N, I: Integer;
  L: TOSWParserStruct;
  E: Extended;
  WS: WideString;
  Res: TXResource;
begin
  if FSetup = nil then Exit;
  N := Sub_004A698C(Progress * c100);
  if (N >= FMin) and (N <= FMax) then
  begin
    if (not FApplied) and (FControl is TOSWBaseGuiTextControl) and (FSetup.Sub_008959B0 > 0) then
    begin
      L := FSetup;
      E := L.Sub_008959B0;
      E := E - c09;
      WS := L.Sub_00895D5C(Sub_004A6A5C(E * Random)).Sub_008955EC;
      if (FProgressBar <> nil) and (FProgressBar.FProject <> nil) then
      begin
        if TXProject(FProgressBar.FProject).Resource.WideTable.Sub_005DED98(AnsiString(WS)) <> '' then
          WS := TXProject(FProgressBar.FProject).Resource.WideTable.Sub_005DED98(AnsiString(WS))
        else if TXProject(FProgressBar.FProject).Resource.LocaleTable.Sub_005DDBE8(AnsiString(WS)) <> '' then
          WS := WideString(TXProject(FProgressBar.FProject).Resource.LocaleTable.Sub_005DDBE8(AnsiString(WS)));
        Res := TXProject(FProgressBar.FProject).Resource;
        WS := WideString(TXLocaleTableList(Res.FLocaleTableList).Sub_005DE2D8(AnsiString(WS)));
      end;
      TOSWBaseGuiTextControl(FControl).Sub_0086BF68(WS);
      for I := FControl.Sub_004C9D90 - 1 downto 0 do
        if FControl.Sub_004C9D70(I) is TOSWBaseGuiTextControl then
          TOSWBaseGuiTextControl(FControl.Sub_004C9D70(I)).Sub_0086BF68(WS);
    end;
    FApplied := True;
  end
  else
    FApplied := False;
end;

{ ---- TXProgressBarTypeSetup ---- }

{ 0x76A9A4 }
constructor TXProgressBarTypeSetup.Create(AOwner: TXProgressBar);
begin
  FSetup := nil;
  inherited Create(AOwner);
end;

{ 0x76A9E0 }
destructor TXProgressBarTypeSetup.Destroy;
begin
  FSetup.Free;
  inherited Destroy;
end;

{ 0x76AA58 }
procedure TXProgressBarTypeSetup.LoadFromStruct(Node: TOSWParserStruct);
begin
  inherited LoadFromStruct(Node);
  FSetup.Free;
  FSetup := Node.Sub_008959F8('setup');
  if FSetup <> nil then FSetup.Sub_00897D88;
end;

{ 0x76AAA0 }
procedure TXProgressBarTypeSetup.SaveToStruct(Node: TOSWParserStruct);
begin
  inherited SaveToStruct(Node);
  if FSetup <> nil then Node.Sub_00898270(FSetup, False);
end;

{ 0x76AA10: loads the setup struct into the control (slot 53, no reset) while the percent is in range }
procedure TXProgressBarTypeSetup.Update(Progress: Single);
var
  N: Integer;
begin
  if FSetup = nil then Exit;
  N := Sub_004A698C(Progress * c100);
  if N < FMin then Exit;
  if N > FMax then Exit;
  FControl.Sub_008689D0(FSetup, False);
end;

{ ---- TXProgressBar ---- }

{ 0x769C6C: the inherited constructor gets no owner (EDX = 0 in the original) }
constructor TXProgressBar.Create(AOwner: TComponent);
begin
  inherited Create(nil);
  FTypes := TPersistentObjectList.Create;
  FPosition := -1;
  FShowCount := 0;
  FFullScreen := False;
  FLoaded := False;
end;

{ 0x769CD4 }
destructor TXProgressBar.Destroy;
begin
  Sub_00769FD0;
  inherited Destroy;
  FTypes.Free;
end;

{ 0x769D0C: Value = progress of part Index; the weighted sum (percent, max 100) goes to every kind when it
  changed. True when the shown percent changed. }
function TXProgressBar.Sub_00769D0C(Index, Value: Integer): Boolean;
var
  Sum, I, V: Integer;
  F: Single;
begin
  Result := False;
  if FLoaded and (Index <= High(FParts)) then
  begin
    FParts[Index].Progress := Value;
    Sum := 0;
    for I := High(FParts) downto 0 do
      Inc(Sum, FParts[I].Weight);
    V := 0;
    for I := High(FParts) downto 0 do
      Inc(V, Sub_004A6A5C((FParts[I].Progress * FParts[I].Weight) / Sum));
    if V > 100 then V := 100;
    if V <> FPosition then
    begin
      FPosition := V;
      F := FPosition / c100;
      for I := FTypes.FCount - 1 downto 0 do
        TXProgressBarTypeBase(FTypes.Sub_0089DF30(I)).Update(F);
      Result := True;
    end;
  end;
end;

{ 0x769E24 }
procedure TXProgressBar.Sub_00769E24;
begin
  if not FLoaded then Exit;
  Inc(FShowCount);
  if FShowCount <> 1 then Exit;
  FPosition := -1;
  Sub_00769D0C(0, 0);
  Visible := True;
end;

{ 0x769E60 }
procedure TXProgressBar.Sub_00769E60;
begin
  if not FLoaded then Exit;
  Dec(FShowCount);
  if FShowCount > 0 then Exit;
  Visible := False;
  FShowCount := 0;
end;

{ 0x769E90 }
procedure TXProgressBar.Sub_00769E90;
begin
  Visible := False;
  FShowCount := 0;
end;

{ 0x769EA8: the bar takes the size of the current scene buffer before loading }
function TXProgressBar.Sub_005A90AC(const FileName: AnsiString): Boolean;
begin
  FPosition := -1;
  FFullScreen := False;
  if FScene.FCurrentBuffer <> nil then
  begin
    FWidth := FScene.FCurrentBuffer.Sub_004D1860;
    FHeight := FScene.FCurrentBuffer.Sub_004D1868;
    Sub_008687C0(FScene.FCurrentBuffer.Sub_004D1860);
    Sub_008687C8(FScene.FCurrentBuffer.Sub_004D1868);
  end;
  Result := inherited Sub_005A90AC(FileName);
end;

{ 0x769F60 }
procedure TXProgressBar.Sub_00890850(const progressTime: TProgressTimes);
begin
  if not FVisible then Exit;
  if FScene.FCurrentBuffer <> nil then
  begin
    FWidth := FScene.FCurrentBuffer.Sub_004D1860;
    FHeight := FScene.FCurrentBuffer.Sub_004D1868;
    Sub_008687C0(FScene.FCurrentBuffer.Sub_004D1860);
    Sub_008687C8(FScene.FCurrentBuffer.Sub_004D1868);
  end;
  inherited Sub_00890850(progressTime);
end;

{ 0x769FD0 }
procedure TXProgressBar.Sub_00769FD0;
begin
  FTypes.Clean;
end;

{ 0x769FDC }
procedure TXProgressBar.Sub_004C9A64;
begin
  Sub_00769FD0;
  FLoaded := False;
  inherited Sub_004C9A64;
end;

{ 0x76AFC4 }
procedure TXProgressBar.Sub_00869254(var rci: TRenderContextInfo);
begin
end;

{ 0x76AAC4: every text child gets its caption through the locale table and the %include% expansion }
procedure TXProgressBar.Sub_0076AAC4(Obj: TOSWBaseSceneObject);
var
  I: Integer;
  S, T, U: AnsiString;
  Res: TXResource;
begin
  for I := 0 to Obj.Sub_004C9D90 - 1 do
  begin
    if Obj.Sub_004C9D70(I) is TOSWBaseGuiTextControl then
    begin
      {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
      S := TGuiTextAccess(Obj.Sub_004C9D70(I)).FCaption;
      {$POP}
      T := TXProject(FProject).Resource.LocaleTable.Sub_005DDBE8(S);
      if T <> '' then S := T;
      Res := TXProject(FProject).Resource;
      U := TXLocaleTableList(Res.FLocaleTableList).Sub_005DE2D8(S);
      TOSWBaseGuiTextControl(Obj.Sub_004C9D70(I)).Sub_0086BF48(U);
    end;
    Sub_0076AAC4(Obj.Sub_004C9D70(I));
  end;
end;

{ 0x76ABD8 }
procedure TXProgressBar.Sub_008689D0(Struct: TOSWParserStruct; Reset: Boolean);
var
  I: Integer;
  P, E: TOSWParserStruct;
  Ctl: TOSWBaseGuiControl;
  C: TXProgressBarTypeClass;
  O: TXProgressBarTypeBase;
  S: AnsiString;
begin
  if Reset then Sub_00769FD0;
  inherited Sub_008689D0(Struct, Reset);
  FLoaded := True;
  if Struct = nil then Exit;
  FFullScreen := Struct.Sub_008967B4('FullScreen', FFullScreen);
  P := Struct.Sub_008959F8('progress');
  if P <> nil then
    for I := 0 to P.Sub_008959B0 - 1 do
    begin
      E := P.Sub_00895D5C(I);
      S := E.Sub_00896BAC('name', '');
      if SameText('self', S) then
        Ctl := Self
      else
        Ctl := Sub_00869D10(S);
      if Ctl <> nil then
      begin
        C := Sub_00769BC8(E.Sub_00896BAC('class', ''));
        if C <> nil then
        begin
          O := C.Create(Self);
          O.FControl := Ctl;
          FTypes.Sub_0089DD90(O);
          O.LoadFromStruct(E);
          O.Update(0);
        end;
      end;
    end;
  Sub_0076AAC4(Self);
end;

{ 0x76ADA0 }
procedure TXProgressBar.Sub_00868E68(Struct: TOSWParserStruct);
var
  I: Integer;
  T: TXProgressBarTypeBase;
  N: TOSWParserStruct;
begin
  inherited Sub_00868E68(Struct);
  Struct.Sub_00896E90('FullScreen', FFullScreen);
  Struct := Struct.Sub_00895430('progress');
  for I := 0 to FTypes.FCount - 1 do
  begin
    T := TXProgressBarTypeBase(FTypes.Sub_0089DF30(I));
    N := Struct.Sub_00895430('*');
    if T.FControl = Self then
      N.Sub_008971C4('name', 'self')
    else
      {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
      N.Sub_008971C4('name', TGuiControlAccess(T.FControl).FGuiName);
      {$POP}
    N.Sub_008971C4('class', T.ClassName);
    T.SaveToStruct(N);
  end;
end;

{ 0x76AF20 }
function TXProgressBar.Sub_0076AF20(AWeight: Integer): Integer;
begin
  SetLength(FParts, High(FParts) + 2);
  with FParts[High(FParts)] do
  begin
    Weight := AWeight;
    Progress := 0;
  end;
  Result := High(FParts) + 1;
end;

{ 0x76AF78 }
procedure TXProgressBar.Sub_0076AF78;
var
  I: Integer;
begin
  SetLength(FParts, 0);
  for I := FTypes.FCount - 1 downto 0 do
    TXProgressBarTypeBase(FTypes.Sub_0089DF30(I)).Reset;
end;

initialization
  { 0x76B004 }
  G_009051B4 := TPersistentObjectList.Create;
  Sub_00769BA0(TXProgressBarTypeStretchWidth);
  Sub_00769BA0(TXProgressBarTypeStretchHeight);
  Sub_00769BA0(TXProgressBarTypeOffsetWidth);
  Sub_00769BA0(TXProgressBarTypeOffsetHeight);
  Sub_00769BA0(TXProgressBarTypeRotate);
  Sub_00769BA0(TXProgressBarTypeSetup);
  Sub_00769BA0(TXProgressBarTypeRandomMat);
  Sub_00769BA0(TXProgressBarTypeRandomText);
  Sub_00769BA0(TXProgressBarTypeRandomTextW);

finalization
  { 0x76AFC8 }
  G_009051B4.Free;

end.
