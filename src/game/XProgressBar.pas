unit XProgressBar;

interface

uses OSWState, Classes, OSWGui, OSWMisc, OSWPersistentClasses, OSWScene, OSWSerializer, XGuiLayer, OSWTexture;

type
  TXProgressBar = class;

  TXProgressBarPart = record // @size $08
    Weight: Integer; // @offset $00
    Percent: Integer; // @offset $04
  end;


  TXProgressBarTypeBase = class(TObject) // @size $14
  public
    constructor Create(ProgressBar: TXProgressBar); virtual; // @addr $769FF8 @slot $00
    procedure LoadFromStruct(Parser: TOSWParserStruct); virtual; // @addr $76A030 @slot $04
    procedure SaveToStruct(Parser: TOSWParserStruct); virtual; // @addr $76A074 @slot $08
    procedure StartProgress; virtual; // @addr $76A0B4 @slot $0C
    procedure DoProgress(Progress: Single); virtual; abstract; // @slot $10
  public
    FControl: TOSWBaseGuiControl; // @offset $04
    FMinimum: Integer; // @offset $08
    FMaximum: Integer; // @offset $0C
    FProgressBar: TXProgressBar; // @offset $10
  end;

  TXProgressBarTypeStretchWidth = class(TXProgressBarTypeBase) // @size $14
  public
    procedure DoProgress(Progress: Single); override; // @addr $76A1B4 @slot $10
  end;

  TXProgressBarTypeStretchHeight = class(TXProgressBarTypeBase) // @size $14
  public
    procedure DoProgress(Progress: Single); override; // @addr $76A164 @slot $10
  end;

  TXProgressBarTypeOffsetWidth = class(TXProgressBarTypeBase) // @size $14
  public
    procedure DoProgress(Progress: Single); override; // @addr $76A128 @slot $10
  end;

  TXProgressBarTypeOffsetHeight = class(TXProgressBarTypeBase) // @size $14
  public
    procedure DoProgress(Progress: Single); override; // @addr $76A0EC @slot $10
  end;

  TXProgressBarTypeRotate = class(TXProgressBarTypeBase) // @size $14
  public
    procedure DoProgress(Progress: Single); override; // @addr $76A0B8 @slot $10
  end;

  TXProgressBarTypeRandomMat = class(TXProgressBarTypeBase) // @size $1C
  public
    constructor Create(ProgressBar: TXProgressBar); override; // @addr $76A204 @slot $00
    destructor Destroy; override; // @addr $76A23C
    procedure LoadFromStruct(Parser: TOSWParserStruct); override; // @addr $76A324 @slot $04
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $76A36C @slot $08
    procedure StartProgress; override; // @addr $76A31C @slot $0C
    procedure DoProgress(Progress: Single); override; // @addr $76A26C @slot $10
  public
    FSetup: TOSWParserStruct; // @offset $14
    FInitialized: Boolean; // @offset $18
  end;

  TXProgressBarTypeRandomText = class(TXProgressBarTypeBase) // @size $1C
  public
    constructor Create(ProgressBar: TXProgressBar); override; // @addr $76A390 @slot $00
    destructor Destroy; override; // @addr $76A3C8
    procedure LoadFromStruct(Parser: TOSWParserStruct); override; // @addr $76A5C4 @slot $04
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $76A60C @slot $08
    procedure StartProgress; override; // @addr $76A630 @slot $0C
    procedure DoProgress(Progress: Single); override; // @addr $76A3F8 @slot $10
  public
    FSetup: TOSWParserStruct; // @offset $14
    FInitialized: Boolean; // @offset $18
  end;

  TXProgressBarTypeRandomTextW = class(TXProgressBarTypeBase) // @size $1C
  public
    constructor Create(ProgressBar: TXProgressBar); override; // @addr $76A638 @slot $00
    destructor Destroy; override; // @addr $76A670
    procedure LoadFromStruct(Parser: TOSWParserStruct); override; // @addr $76A930 @slot $04
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $76A978 @slot $08
    procedure StartProgress; override; // @addr $76A99C @slot $0C
    procedure DoProgress(Progress: Single); override; // @addr $76A6A0 @slot $10
  public
    FSetup: TOSWParserStruct; // @offset $14
    FInitialized: Boolean; // @offset $18
  end;

  TXProgressBarTypeSetup = class(TXProgressBarTypeBase) // @size $18
  public
    constructor Create(ProgressBar: TXProgressBar); override; // @addr $76A9A4 @slot $00
    destructor Destroy; override; // @addr $76A9E0
    procedure LoadFromStruct(Parser: TOSWParserStruct); override; // @addr $76AA58 @slot $04
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $76AAA0 @slot $08
    procedure DoProgress(Progress: Single); override; // @addr $76AA10 @slot $10
  public
    FSetup: TOSWParserStruct; // @offset $14
  end;

  TXProgressBar = class(TXGuiLayer) // @size $298
  public
    constructor Create(AOwner: TComponent); override; // @addr $769C6C @slot $2C
    destructor Destroy; override; // @addr $769CD4
    function UpdateProgress(Stage, Percent: Integer): Boolean; // @addr $769D0C
    procedure BeginProgress; // @addr $769E24
    procedure EndProgress; // @addr $769E60
    procedure FinishProgress; // @addr $769E90
    function LoadFromFile(FileName: AnsiString): Boolean; override; // @addr $769EA8 @slot $170
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $769F60 @slot $30
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $76AFC4 @slot $C8
    procedure ClearItems; // @addr $769FD0
    procedure DeleteChildren; override; // @addr $769FDC @slot $78
    function AddPart(StageWeight: Integer): Integer; // @addr $76AF20
    procedure ClearParts; // @addr $76AF78
    procedure LocaleChildren(Parent: TOSWBaseSceneObject); // @addr $76AAC4
    procedure LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean); override; // @addr $76ABD8 @slot $D4
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $76ADA0 @slot $D8
  public
    FProgressControls: TPersistentObjectList; // @offset $280
    FPercent: Integer; // @offset $284
    FDisplayCount: Integer; // @offset $288
    FFullScreen: Boolean; // @offset $28C
    FLayoutLoaded: Boolean; // @offset $28D
    FStages: array of TXProgressBarPart; // @offset $290
    FProject: TObject; // @offset $294
  end;

  TXProgressBarTypeBaseClass = class of TXProgressBarTypeBase;

procedure RegisterProgressBarClass(ProgressBarType: TXProgressBarTypeBaseClass); // @addr $769BA0
function GetRegisterdProgressBarClass(Name: AnsiString): TXProgressBarTypeBaseClass; // @addr $769BC8

implementation

uses OSWGeometry, SysUtils, XLocaleTable, XProject, XResource, XWideTable;

var
  ProgressBarTypes: TPersistentObjectList; // @addr $9051B4

{ @routine $769BA0 RegisterProgressBarClass }
procedure RegisterProgressBarClass(ProgressBarType: TXProgressBarTypeBaseClass);
begin
  if ProgressBarTypes.IndexOf(TObject(ProgressBarType)) < 0 then
    ProgressBarTypes.Add(TObject(ProgressBarType));
end;
{ @end $769BA0 }

{ @routine $769BC8 GetRegisterdProgressBarClass }
function GetRegisterdProgressBarClass(Name: AnsiString): TXProgressBarTypeBaseClass;
var
  Index: Integer;
begin
  for Index := 0 to ProgressBarTypes.Count - 1 do
  begin
    Result := TXProgressBarTypeBaseClass(ProgressBarTypes[Index]);
    if SameText(Result.ClassName, Name) then Exit;
  end;
  Result := nil;
end;
{ @end $769BC8 }

{ @routine $769C6C TXProgressBar_Create }
constructor TXProgressBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FProgressControls := TPersistentObjectList.Create;
  FPercent := -1;
  FDisplayCount := 0;
  FFullScreen := False;
  FLayoutLoaded := False;
end;
{ @end $769C6C }

{ @routine $769CD4 TXProgressBar_Destroy }
destructor TXProgressBar.Destroy;
begin
  ClearItems;
  inherited Destroy;
  FProgressControls.Free;
end;
{ @end $769CD4 }

{ @routine $769D0C TXProgressBar_UpdateProgress }
function TXProgressBar.UpdateProgress(Stage, Percent: Integer): Boolean;
var
  Index, TotalWeight: Integer;
  Progress: Single;
begin
  Result := False;
  if not FLayoutLoaded or (Stage > High(FStages)) then Exit;
  FStages[Stage].Percent := Percent;
  TotalWeight := 0;
  for Index := High(FStages) downto 0 do
    TotalWeight := TotalWeight + FStages[Index].Weight;
  Percent := 0;
  for Index := High(FStages) downto 0 do
    Percent := Percent + Round(FStages[Index].Percent * FStages[Index].Weight / TotalWeight);
  if Percent > 100 then Percent := 100;
  if Percent = FPercent then Exit;
  FPercent := Percent;
  Progress := FPercent / 100;
  for Index := FProgressControls.Count - 1 downto 0 do
    TXProgressBarTypeBase(FProgressControls[Index]).DoProgress(Progress);
  Result := True;
end;
{ @end $769D0C }

{ @routine $769E24 TXProgressBar_BeginProgress }
procedure TXProgressBar.BeginProgress;
begin
  if FLayoutLoaded then
  begin
    FDisplayCount := FDisplayCount + 1;
    if FDisplayCount = 1 then
    begin
      FPercent := -1;
      UpdateProgress(0, 0);
      SetVisible(True);
    end;
  end;
end;
{ @end $769E24 }

{ @routine $769E60 TXProgressBar_EndProgress }
procedure TXProgressBar.EndProgress;
begin
  if FLayoutLoaded then
  begin
    FDisplayCount := FDisplayCount - 1;
    if FDisplayCount <= 0 then
    begin
      SetVisible(False);
      FDisplayCount := 0;
    end;
  end;
end;
{ @end $769E60 }

{ @routine $769E90 TXProgressBar_FinishProgress }
procedure TXProgressBar.FinishProgress;
begin
  SetVisible(False);
  FDisplayCount := 0;
end;
{ @end $769E90 }

{ @routine $769EA8 TXProgressBar_LoadFromFile }
function TXProgressBar.LoadFromFile(FileName: AnsiString): Boolean;
begin
  FPercent := -1;
  FFullScreen := False;
  if Assigned(Scene.CurrentBuffer) then
  begin
    FWidth := Scene.CurrentBuffer.Width;
    FHeight := Scene.CurrentBuffer.Height;
    SetLogicWidth(Scene.CurrentBuffer.Width);
    SetLogicHeight(Scene.CurrentBuffer.Height);
  end;
  Result := inherited LoadFromFile(FileName);
end;
{ @end $769EA8 }

{ @routine $769F60 TXProgressBar_DoProgress }
procedure TXProgressBar.DoProgress(const Times: TProgressTimes);
begin
  if FVisible then
  begin
    if Assigned(Scene.CurrentBuffer) then
    begin
      FWidth := Scene.CurrentBuffer.Width;
      FHeight := Scene.CurrentBuffer.Height;
      SetLogicWidth(Scene.CurrentBuffer.Width);
      SetLogicHeight(Scene.CurrentBuffer.Height);
    end;
    inherited DoProgress(Times);
  end;
end;
{ @end $769F60 }

{ @routine $769FD0 TXProgressBar_ClearItems }
procedure TXProgressBar.ClearItems;
begin
  FProgressControls.Clean;
end;
{ @end $769FD0 }

{ @routine $769FDC TXProgressBar_DeleteChildren }
procedure TXProgressBar.DeleteChildren;
begin
  ClearItems;
  FLayoutLoaded := False;
  inherited DeleteChildren;
end;
{ @end $769FDC }

{ @routine $769FF8 TXProgressBarTypeBase_Create }
constructor TXProgressBarTypeBase.Create(ProgressBar: TXProgressBar);
begin
  FControl := nil;
  FMinimum := 0;
  FMaximum := 1;
  FProgressBar := ProgressBar;
end;
{ @end $769FF8 }

{ @routine $76A030 TXProgressBarTypeBase_LoadFromStruct }
procedure TXProgressBarTypeBase.LoadFromStruct(Parser: TOSWParserStruct);
begin
  FMinimum := Parser.ReadAsInteger('min', 0);
  FMaximum := Parser.ReadAsInteger('max', 0);
end;
{ @end $76A030 }

{ @routine $76A074 TXProgressBarTypeBase_SaveToStruct }
procedure TXProgressBarTypeBase.SaveToStruct(Parser: TOSWParserStruct);
begin
  Parser.WriteAsInteger('min', FMinimum);
  Parser.WriteAsInteger('max', FMaximum);
end;
{ @end $76A074 }

{ @routine $76A0B4 TXProgressBarTypeBase_StartProgress }
procedure TXProgressBarTypeBase.StartProgress;
begin
end;
{ @end $76A0B4 }

{ @routine $76A0B8 TXProgressBarTypeRotate_DoProgress }
procedure TXProgressBarTypeRotate.DoProgress(Progress: Single);
begin
  FControl.FRotation := OSWGeometry.Lerp(FMinimum, FMaximum, Progress);
end;
{ @end $76A0B8 }

{ @routine $76A0EC TXProgressBarTypeOffsetHeight_DoProgress }
procedure TXProgressBarTypeOffsetHeight.DoProgress(Progress: Single);
begin
  FControl.FPositionY := OSWGeometry.Trunc(OSWGeometry.Lerp(FMinimum, FMaximum, Progress));
end;
{ @end $76A0EC }

{ @routine $76A128 TXProgressBarTypeOffsetWidth_DoProgress }
procedure TXProgressBarTypeOffsetWidth.DoProgress(Progress: Single);
begin
  FControl.FPositionX := OSWGeometry.Trunc(OSWGeometry.Lerp(FMinimum, FMaximum, Progress));
end;
{ @end $76A128 }

{ @routine $76A164 TXProgressBarTypeStretchHeight_DoProgress }
procedure TXProgressBarTypeStretchHeight.DoProgress(Progress: Single);
begin
  FControl.FHeight := OSWGeometry.Trunc(OSWGeometry.Lerp(FMinimum, FMaximum, Progress));
  FControl.SetLogicHeight(FControl.FHeight);
end;
{ @end $76A164 }

{ @routine $76A1B4 TXProgressBarTypeStretchWidth_DoProgress }
procedure TXProgressBarTypeStretchWidth.DoProgress(Progress: Single);
begin
  FControl.FWidth := OSWGeometry.Trunc(OSWGeometry.Lerp(FMinimum, FMaximum, Progress));
  FControl.SetLogicWidth(FControl.FWidth);
end;
{ @end $76A1B4 }

{ @routine $76A204 TXProgressBarTypeRandomMat_Create }
constructor TXProgressBarTypeRandomMat.Create(ProgressBar: TXProgressBar);
begin
  inherited Create(ProgressBar);
end;
{ @end $76A204 }

{ @routine $76A23C TXProgressBarTypeRandomMat_Destroy }
destructor TXProgressBarTypeRandomMat.Destroy;
begin
  FSetup.Free;
  inherited Destroy;
end;
{ @end $76A23C }

{ @routine $76A26C TXProgressBarTypeRandomMat_DoProgress }
procedure TXProgressBarTypeRandomMat.DoProgress(Progress: Single);
var
  Percent: Integer;
begin
  if Assigned(FSetup) then
  begin
    Percent := OSWGeometry.Trunc(Progress * 100);
    if (Percent >= FMinimum) and (Percent <= FMaximum) then
    begin
      if not FInitialized and (FControl is TOSWImageGuiControl) and (FSetup.GetCount > 0) then
      begin
        TOSWImageGuiControl(FControl).SetMaterialName(
          FSetup.GetChildByIndex(Round((FSetup.GetCount - 1) * Random)).Value);
      end;
      FInitialized := True;
    end
    else FInitialized := False;
  end;
end;
{ @end $76A26C }

{ @routine $76A31C TXProgressBarTypeRandomMat_StartProgress }
procedure TXProgressBarTypeRandomMat.StartProgress;
begin
  FInitialized := False;
end;
{ @end $76A31C }

{ @routine $76A324 TXProgressBarTypeRandomMat_LoadFromStruct }
procedure TXProgressBarTypeRandomMat.LoadFromStruct(Parser: TOSWParserStruct);
begin
  inherited LoadFromStruct(Parser);
  FSetup.Free;
  FSetup := Parser.GetChild('setup');
  if Assigned(FSetup) then FSetup.Detach;
end;
{ @end $76A324 }

{ @routine $76A36C TXProgressBarTypeRandomMat_SaveToStruct }
procedure TXProgressBarTypeRandomMat.SaveToStruct(Parser: TOSWParserStruct);
begin
  inherited SaveToStruct(Parser);
  if Assigned(FSetup) then Parser.Assign(FSetup, False);
end;
{ @end $76A36C }

{ @routine $76A390 TXProgressBarTypeRandomText_Create }
constructor TXProgressBarTypeRandomText.Create(ProgressBar: TXProgressBar);
begin
  inherited Create(ProgressBar);
end;
{ @end $76A390 }

{ @routine $76A3C8 TXProgressBarTypeRandomText_Destroy }
destructor TXProgressBarTypeRandomText.Destroy;
begin
  FSetup.Free;
  inherited Destroy;
end;
{ @end $76A3C8 }

{ @routine $76A3F8 TXProgressBarTypeRandomText_DoProgress }
procedure TXProgressBarTypeRandomText.DoProgress(Progress: Single);
var
  Percent, Index: Integer;
  Text, Localized: AnsiString;
begin
  if Assigned(FSetup) then
  begin
    Percent := OSWGeometry.Trunc(Progress * 100);
    if (Percent >= FMinimum) and (Percent <= FMaximum) then
    begin
      if not FInitialized and (FControl is TOSWBaseGuiTextControl) and (FSetup.GetCount > 0) then
      begin
        Text := FSetup.GetChildByIndex(Round((FSetup.GetCount - 0.9) * Random)).Value;
        if Assigned(FProgressBar) and Assigned(FProgressBar.FProject) then
        begin
          Localized := TXLocaleTable(TXProject(FProgressBar.FProject).Resources.FLocaleTable).GetValueByKey(Text);
          if Localized <> '' then Text := Localized;
          Text := TXLocaleTableList(TXProject(FProgressBar.FProject).Resources.FLocaleTableList).ExecTags(Text);
        end;
        TOSWBaseGuiTextControl(FControl).SetCaption(Text);
        for Index := FControl.GetCount - 1 downto 0 do
          if FControl.Get(Index) is TOSWBaseGuiTextControl then
            TOSWBaseGuiTextControl(FControl.Get(Index)).SetCaption(Text);
      end;
      FInitialized := True;
    end
    else FInitialized := False;
  end;
end;
{ @end $76A3F8 }

{ @routine $76A5C4 TXProgressBarTypeRandomText_LoadFromStruct }
procedure TXProgressBarTypeRandomText.LoadFromStruct(Parser: TOSWParserStruct);
begin
  inherited LoadFromStruct(Parser);
  FSetup.Free;
  FSetup := Parser.GetChild('setup');
  if Assigned(FSetup) then FSetup.Detach;
end;
{ @end $76A5C4 }

{ @routine $76A60C TXProgressBarTypeRandomText_SaveToStruct }
procedure TXProgressBarTypeRandomText.SaveToStruct(Parser: TOSWParserStruct);
begin
  inherited SaveToStruct(Parser);
  if Assigned(FSetup) then Parser.Assign(FSetup, False);
end;
{ @end $76A60C }

{ @routine $76A630 TXProgressBarTypeRandomText_StartProgress }
procedure TXProgressBarTypeRandomText.StartProgress;
begin
  FInitialized := False;
end;
{ @end $76A630 }

{ @routine $76A638 TXProgressBarTypeRandomTextW_Create }
constructor TXProgressBarTypeRandomTextW.Create(ProgressBar: TXProgressBar);
begin
  inherited Create(ProgressBar);
end;
{ @end $76A638 }

{ @routine $76A670 TXProgressBarTypeRandomTextW_Destroy }
destructor TXProgressBarTypeRandomTextW.Destroy;
begin
  FSetup.Free;
  inherited Destroy;
end;
{ @end $76A670 }

{ @routine $76A6A0 TXProgressBarTypeRandomTextW_DoProgress }
procedure TXProgressBarTypeRandomTextW.DoProgress(Progress: Single);
var
  Percent, Index: Integer;
  Text: WideString;
begin
  if Assigned(FSetup) then
  begin
    Percent := OSWGeometry.Trunc(Progress * 100);
    if (Percent >= FMinimum) and (Percent <= FMaximum) then
    begin
      if not FInitialized and (FControl is TOSWBaseGuiTextControl) and (FSetup.GetCount > 0) then
      begin
        Text := FSetup.GetChildByIndex(Round((FSetup.GetCount - 0.9) * Random)).GetAsWideString;
        if Assigned(FProgressBar) and Assigned(FProgressBar.FProject) then
        begin
          if TXWideTable(TXProject(FProgressBar.FProject).Resources.FWideTable).GetValueByKey(AnsiString(Text)) <> '' then
            Text := TXWideTable(TXProject(FProgressBar.FProject).Resources.FWideTable).GetValueByKey(AnsiString(Text))
          else if TXLocaleTable(TXProject(FProgressBar.FProject).Resources.FLocaleTable).GetValueByKey(AnsiString(Text)) <> '' then
            Text := WideString(TXLocaleTable(TXProject(FProgressBar.FProject).Resources.FLocaleTable).GetValueByKey(AnsiString(Text)));
          Text := WideString(TXLocaleTableList(TXProject(FProgressBar.FProject).Resources.FLocaleTableList).ExecTags(AnsiString(Text)));
        end;
        TOSWBaseGuiTextControl(FControl).SetWideCaption(Text);
        for Index := FControl.GetCount - 1 downto 0 do
          if FControl.Get(Index) is TOSWBaseGuiTextControl then
            TOSWBaseGuiTextControl(FControl.Get(Index)).SetWideCaption(Text);
      end;
      FInitialized := True;
    end
    else FInitialized := False;
  end;
end;
{ @end $76A6A0 }

{ @routine $76A930 TXProgressBarTypeRandomTextW_LoadFromStruct }
procedure TXProgressBarTypeRandomTextW.LoadFromStruct(Parser: TOSWParserStruct);
begin
  inherited LoadFromStruct(Parser);
  FSetup.Free;
  FSetup := Parser.GetChild('setup');
  if Assigned(FSetup) then FSetup.Detach;
end;
{ @end $76A930 }

{ @routine $76A978 TXProgressBarTypeRandomTextW_SaveToStruct }
procedure TXProgressBarTypeRandomTextW.SaveToStruct(Parser: TOSWParserStruct);
begin
  inherited SaveToStruct(Parser);
  if Assigned(FSetup) then Parser.Assign(FSetup, False);
end;
{ @end $76A978 }

{ @routine $76A99C TXProgressBarTypeRandomTextW_StartProgress }
procedure TXProgressBarTypeRandomTextW.StartProgress;
begin
  FInitialized := False;
end;
{ @end $76A99C }

{ @routine $76A9A4 TXProgressBarTypeSetup_Create }
constructor TXProgressBarTypeSetup.Create(ProgressBar: TXProgressBar);
begin
  FSetup := nil;
  inherited Create(ProgressBar);
end;
{ @end $76A9A4 }

{ @routine $76A9E0 TXProgressBarTypeSetup_Destroy }
destructor TXProgressBarTypeSetup.Destroy;
begin
  FSetup.Free;
  inherited Destroy;
end;
{ @end $76A9E0 }

{ @routine $76AA10 TXProgressBarTypeSetup_DoProgress }
procedure TXProgressBarTypeSetup.DoProgress(Progress: Single);
var
  Percent: Integer;
begin
  if Assigned(FSetup) then
  begin
    Percent := OSWGeometry.Trunc(Progress * 100);
    if (Percent >= FMinimum) and (Percent <= FMaximum) then
      FControl.LoadFromStruct(FSetup, False);
  end;
end;
{ @end $76AA10 }

{ @routine $76AA58 TXProgressBarTypeSetup_LoadFromStruct }
procedure TXProgressBarTypeSetup.LoadFromStruct(Parser: TOSWParserStruct);
begin
  inherited LoadFromStruct(Parser);
  FSetup.Free;
  FSetup := Parser.GetChild('setup');
  if Assigned(FSetup) then FSetup.Detach;
end;
{ @end $76AA58 }

{ @routine $76AAA0 TXProgressBarTypeSetup_SaveToStruct }
procedure TXProgressBarTypeSetup.SaveToStruct(Parser: TOSWParserStruct);
begin
  inherited SaveToStruct(Parser);
  if Assigned(FSetup) then Parser.Assign(FSetup, False);
end;
{ @end $76AAA0 }

{ @routine $76AAC4 TXProgressBar_LocaleChildren }
procedure TXProgressBar.LocaleChildren(Parent: TOSWBaseSceneObject);
var
  Index: Integer;
  Text, Localized: AnsiString;
begin
  for Index := 0 to Parent.GetCount - 1 do
  begin
    if Parent.Get(Index) is TOSWBaseGuiTextControl then
    begin
      Text := TOSWBaseGuiTextControl(Parent.Get(Index)).FText;
      Localized := TXLocaleTable(TXProject(FProject).Resources.FLocaleTable).GetValueByKey(Text);
      if Localized <> '' then Text := Localized;
      TOSWBaseGuiTextControl(Parent.Get(Index)).SetCaption(
        TXLocaleTableList(TXProject(FProject).Resources.FLocaleTableList).ExecTags(Text));
    end;
    LocaleChildren(Parent.Get(Index));
  end;
end;
{ @end $76AAC4 }

{ @routine $76ABD8 TXProgressBar_LoadFromStruct }
procedure TXProgressBar.LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean);
var
  Index: Integer;
  Entry: TOSWParserStruct;
  Control: TOSWBaseGuiControl;
  Name: AnsiString;
  ControlClass: TXProgressBarTypeBaseClass;
  ProgressControl: TXProgressBarTypeBase;
begin
  if Reset then ClearItems;
  inherited LoadFromStruct(Parser, Reset);
  FLayoutLoaded := True;
  if Parser = nil then Exit;
  FFullScreen := Parser.ReadAsBoolean('FullScreen', FFullScreen);
  Parser := Parser.GetChild('progress');
  if Assigned(Parser) then
    for Index := 0 to Parser.GetCount - 1 do
    begin
      Entry := Parser.GetChildByIndex(Index);
      Name := Entry.ReadAsString('name', '');
      if SameText('self', Name) then Control := Self
      else Control := GetElementByName(Name);
      if Control = nil then Continue;
      ControlClass := GetRegisterdProgressBarClass(Entry.ReadAsString('class', ''));
      if ControlClass = nil then Continue;
      ProgressControl := ControlClass.Create(Self);
      ProgressControl.FControl := Control;
      FProgressControls.Add(ProgressControl);
      ProgressControl.LoadFromStruct(Entry);
      ProgressControl.DoProgress(0);
    end;
  LocaleChildren(Self);
end;
{ @end $76ABD8 }

{ @routine $76ADA0 TXProgressBar_SaveToStruct }
procedure TXProgressBar.SaveToStruct(Parser: TOSWParserStruct);
var
  UnreferencedValue: array[0..3] of Byte;
  Index: Integer;
  Control: TXProgressBarTypeBase;
  Entry: TOSWParserStruct;
begin
  inherited SaveToStruct(Parser);
  Parser.WriteAsBoolean('FullScreen', FFullScreen);
  Parser := Parser.AddChild('progress');
  for Index := 0 to FProgressControls.Count - 1 do
  begin
    Control := TXProgressBarTypeBase(FProgressControls[Index]);
    Entry := Parser.AddChild('*');
    if Control.FControl = Self then Entry.WriteAsString('name', 'self')
    else Entry.WriteAsString('name', Control.FControl.FName);
    Entry.WriteAsString('class', Control.ClassName);
    Control.SaveToStruct(Entry);
  end;
end;
{ @end $76ADA0 }

{ @routine $76AF20 TXProgressBar_AddPart }
function TXProgressBar.AddPart(StageWeight: Integer): Integer;
begin
  SetLength(FStages, High(FStages) + 2);
  with FStages[High(FStages)] do
  begin
    Weight := StageWeight;
    Percent := 0;
  end;
  Result := High(FStages) + 1;
end;
{ @end $76AF20 }

{ @routine $76AF78 TXProgressBar_ClearParts }
procedure TXProgressBar.ClearParts;
var
  Index: Integer;
begin
  SetLength(FStages, 0);
  for Index := FProgressControls.Count - 1 downto 0 do
    TXProgressBarTypeBase(FProgressControls[Index]).StartProgress;
end;
{ @end $76AF78 }

{ @routine $76AFC4 TXProgressBar_InternalRender }
procedure TXProgressBar.InternalRender(var RCI: TRenderContextInfo);
begin
end;
{ @end $76AFC4 }

// @unit-initialization $76B004
// @unit-finalization $76AFC8
initialization
  ProgressBarTypes := TPersistentObjectList.Create;
  RegisterProgressBarClass(TXProgressBarTypeStretchWidth);
  RegisterProgressBarClass(TXProgressBarTypeStretchHeight);
  RegisterProgressBarClass(TXProgressBarTypeOffsetWidth);
  RegisterProgressBarClass(TXProgressBarTypeOffsetHeight);
  RegisterProgressBarClass(TXProgressBarTypeRotate);
  RegisterProgressBarClass(TXProgressBarTypeSetup);
  RegisterProgressBarClass(TXProgressBarTypeRandomMat);
  RegisterProgressBarClass(TXProgressBarTypeRandomText);
  RegisterProgressBarClass(TXProgressBarTypeRandomTextW);
finalization
  ProgressBarTypes.Free;

end.
