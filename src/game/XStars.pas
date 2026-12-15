unit XStars;

interface

uses Classes, SysUtils, OSWMisc, OSWGeometry, OSWSerializer, OSWState, XDateTimeManager, OSWTexture;

type
  TXStar = class(TCollectionItem) // @size $28
  public
    FPhi: Single; // @offset $0C
    FTheta: Single; // @offset $10
    FMagnitude: Single; // @offset $14
    Color: TVector; // @offset $18
    destructor Destroy; override; // @addr $58B0C4
    procedure PrepareData; // @addr $58B134
    procedure LoadFromBinStream(Stream: TStream); // @addr $58B17C
    procedure SaveToBinStream(Stream: TStream); // @addr $58B234
    procedure Assign(Source: TPersistent); override; // @addr $58B0EC @slot $08
    constructor Create(Collection: TCollection); override; // @addr $58B08C @slot $1C
  published
    property Phi: Single read FPhi write FPhi;
    property Theta: Single read FTheta write FTheta;
    property Magnitude: Single read FMagnitude write FMagnitude;
  end;

  TXStars = class(TCollection) // @size $34
  public
    FVisible: Boolean; // @offset $18
    FActive: Boolean; // @offset $19
    FTwinkle: Boolean; // @offset $1A
    FRadius: Single; // @offset $1C
    FMaxStarsCount: Integer; // @offset $20
    FStartHour: Integer; // @offset $24
    FEndHour: Integer; // @offset $28
    FDateTimeManager: TXDateTimeManager; // @offset $2C
    FFileName: AnsiString; // @offset $30
    procedure SetVisible(Value: Boolean); // @addr $58B680
    procedure SetActive(Value: Boolean); // @addr $58B684
    procedure SetTwinkle(Value: Boolean); // @addr $58B688
    procedure SetRadius(Value: Single); // @addr $58B68C
    procedure SetMaxStarsCount(Value: Integer); // @addr $58B69C
    procedure SetStartHour(Value: Integer); // @addr $58B6A0
    procedure SetEndHour(Value: Integer); // @addr $58B6A4
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @addr $58B6A8
    constructor Create; // @addr $58B2D8
    destructor Destroy; override; // @addr $58B348
    procedure PrepareData; // @addr $58B3D4
    function GetItemStar(Index: Integer): TXStar; // @addr $58B630
    function AddStar: TXStar; // @addr $58B658
    procedure RemoveRandomStars(Amount: Integer); // @addr $58B7F0
    procedure DoProgress(const Times: TProgressTimes); // @addr $58B434
    procedure BuildList(var RCI: TRenderContextInfo); // @addr $58B4A8
    procedure AddRandomStars(CountToAdd: Integer); // @addr $58B6AC
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromFile(const Path: AnsiString); // @addr $58B820
    procedure LoadFromStream(Stream: TStream); // @addr $58B88C
    procedure LoadFromBinStream(Stream: TStream); // @addr $58BA1C
    procedure SaveToBinStream(Stream: TStream); // @addr $58BB1C
    procedure Assign(Source: TPersistent); override; // @addr $58B370 @slot $08
  published
    property Visible: Boolean read FVisible write SetVisible;
    property Active: Boolean read FActive write SetActive;
    property Twinkle: Boolean read FTwinkle write SetTwinkle;
    property Radius: Single read FRadius write SetRadius;
    property MaxStarsCount: Integer read FMaxStarsCount write SetMaxStarsCount;
    property StartHour: Integer read FStartHour write SetStartHour;
    property EndHour: Integer read FEndHour write SetEndHour;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property FileName: AnsiString read FFileName;
  end;

implementation

uses OSWOpenGL, OSWXOpenGL, OSWApplicationFileIO;

{ @routine $58B08C TXStar_Create }
constructor TXStar.Create(Collection: TCollection);
begin
  inherited Create(Collection);
end;
{ @end $58B08C }

{ @routine $58B0C4 TXStar_Destroy }
destructor TXStar.Destroy;
begin
  inherited Destroy;
end;
{ @end $58B0C4 }

{ @routine $58B0EC TXStar_Assign }
procedure TXStar.Assign(Source: TPersistent);
begin
  if Source is TXStar then
  begin
    Color := TXStar(Source).Color;
    Phi := TXStar(Source).Phi;
    Theta := TXStar(Source).Theta;
    Magnitude := TXStar(Source).Magnitude;
  end;
  inherited Assign(Source);
end;
{ @end $58B0EC }

{ @routine $58B134 TXStar_PrepareData }
procedure TXStar.PrepareData;
begin
  Color := VectorMake(1, 1, 1, 1);
  Phi := 0;
  Theta := Pi / 2;
  Magnitude := 1;
end;
{ @end $58B134 }

{ @routine $58B17C TXStar_LoadFromBinStream }
procedure TXStar.LoadFromBinStream(Stream: TStream);
var
  Value: Single;
  Components: TVector;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Value, SizeOf(Value));
    Components[0] := Value;
    Stream.Read(Value, SizeOf(Value));
    Components[1] := Value;
    Stream.Read(Value, SizeOf(Value));
    Components[2] := Value;
    Stream.Read(Value, SizeOf(Value));
    Components[3] := Value;
    Color := Components;
    Stream.Read(Value, SizeOf(Value));
    Phi := Value;
    Stream.Read(Value, SizeOf(Value));
    Theta := Value;
    Stream.Read(Value, SizeOf(Value));
    Magnitude := Value;
  end;
end;
{ @end $58B17C }

{ @routine $58B234 TXStar_SaveToBinStream }
procedure TXStar.SaveToBinStream(Stream: TStream);
var
  Value: Single;
begin
  if Assigned(Stream) then
  begin
    Value := Color[0];
    Stream.Write(Value, SizeOf(Value));
    Value := Color[1];
    Stream.Write(Value, SizeOf(Value));
    Value := Color[2];
    Stream.Write(Value, SizeOf(Value));
    Value := Color[3];
    Stream.Write(Value, SizeOf(Value));
    Value := Phi;
    Stream.Write(Value, SizeOf(Value));
    Value := Theta;
    Stream.Write(Value, SizeOf(Value));
    Value := Magnitude;
    Stream.Write(Value, SizeOf(Value));
  end;
end;
{ @end $58B234 }

{ @routine $58B2D8 TXStars_Create }
constructor TXStars.Create;
begin
  inherited Create(TXStar);
  FVisible := False;
  FActive := False;
  FTwinkle := True;
  FRadius := 1;
  FMaxStarsCount := 1000;
  FStartHour := 21;
  FEndHour := 7;
  FDateTimeManager := nil;
  FFileName := '';
end;
{ @end $58B2D8 }

{ @routine $58B348 TXStars_Destroy }
destructor TXStars.Destroy;
begin
  inherited Destroy;
end;
{ @end $58B348 }

{ @routine $58B370 TXStars_Assign }
procedure TXStars.Assign(Source: TPersistent);
begin
  if Source is TXStars then
  begin
    FVisible := TXStars(Source).Visible;
    FActive := TXStars(Source).Active;
    FTwinkle := TXStars(Source).Twinkle;
    FRadius := TXStars(Source).Radius;
    FMaxStarsCount := TXStars(Source).MaxStarsCount;
    FStartHour := TXStars(Source).StartHour;
    FEndHour := TXStars(Source).EndHour;
    FDateTimeManager := TXStars(Source).DateTimeManager;
    FFileName := TXStars(Source).FileName;
  end;
  inherited Assign(Source);
end;
{ @end $58B370 }

{ @routine $58B3D4 TXStars_PrepareData }
procedure TXStars.PrepareData;
begin
  SetVisible(True);
  SetActive(True);
  SetTwinkle(True);
  SetRadius(1);
  SetMaxStarsCount(1000);
  SetStartHour(21);
  SetEndHour(7);
  FFileName := '';
  Clear;
end;
{ @end $58B3D4 }

{ @routine $58B434 TXStars_DoProgress }
procedure TXStars.DoProgress(const Times: TProgressTimes);
begin
  if Active and Assigned(DateTimeManager) then
  begin
    if (DateTimeManager.GetHour > StartHour) or (DateTimeManager.GetHour < EndHour) then AddRandomStars(1)
    else if (DateTimeManager.GetHour > EndHour + 1) and (Count > 0) then Clear
    else RemoveRandomStars(1);
  end;
end;
{ @end $58B434 }

{ @routine $58B4A8 TXStars_BuildList }
procedure TXStars.BuildList(var RCI: TRenderContextInfo);
var
  I: Integer;
  Star: TXStar;
  PointSmooth, AlphaTest, Lighting, DepthWrite: Boolean;
  Position: TAffineVector;
begin
  if Visible then
  begin
    PointSmooth := stPointSmooth in RCI.States.EnabledStates;
    AlphaTest := stAlphaTest in RCI.States.EnabledStates;
    Lighting := stLighting in RCI.States.EnabledStates;
    DepthWrite := RCI.States.DepthWriteMask;
    RCI.States.Enable(stPointSmooth);
    RCI.States.Enable(stAlphaTest);
    RCI.States.Disable(stLighting);
    RCI.States.SetDepthWriteMask(False);
    glBegin(0);
    for I := 0 to Count - 1 do
    begin
      Star := GetItemStar(I);
      Position[1] := Sin(Star.Theta);
      Position[0] := Cos(Star.Theta) * Cos(Star.Phi);
      Position[2] := Cos(Star.Theta) * Sin(Star.Phi);
      ScaleVector(Position, Radius);
      glColor4f(Star.Color[0], Star.Color[1], Star.Color[2], Star.Color[3]);
      if Twinkle then
      begin
        if Random(10) > 0 then glVertex3fv(@Position);
      end
      else glVertex3fv(@Position);
    end;
    glEnd;
    RCI.States.SetDepthWriteMask(DepthWrite);
    RCI.States.SetGLState(stLighting, Lighting);
    RCI.States.SetGLState(stAlphaTest, AlphaTest);
    RCI.States.SetGLState(stPointSmooth, PointSmooth);
  end;
end;
{ @end $58B4A8 }

{ @routine $58B630 TXStars_GetItemStar }
function TXStars.GetItemStar(Index: Integer): TXStar;
begin
  if (Index >= 0) and (Index < Count) then Result := TXStar(Items[Index])
  else Result := nil;
end;
{ @end $58B630 }

{ @routine $58B658 TXStars_AddStar }
function TXStars.AddStar: TXStar;
begin
  if Count < MaxStarsCount then
  begin
    Result := TXStar(Add);
    Result.PrepareData;
  end
  else Result := nil;
end;
{ @end $58B658 }

{ @routine $58B680 TXStars_SetVisible }
procedure TXStars.SetVisible(Value: Boolean);
begin
  FVisible := Value;
end;
{ @end $58B680 }

{ @routine $58B684 TXStars_SetActive }
procedure TXStars.SetActive(Value: Boolean);
begin
  FActive := Value;
end;
{ @end $58B684 }

{ @routine $58B688 TXStars_SetTwinkle }
procedure TXStars.SetTwinkle(Value: Boolean);
begin
  FTwinkle := Value;
end;
{ @end $58B688 }

{ @routine $58B68C TXStars_SetRadius }
procedure TXStars.SetRadius(Value: Single);
begin
  FRadius := Value;
end;
{ @end $58B68C }

{ @routine $58B69C TXStars_SetMaxStarsCount }
procedure TXStars.SetMaxStarsCount(Value: Integer);
begin
  FMaxStarsCount := Value;
end;
{ @end $58B69C }

{ @routine $58B6A0 TXStars_SetStartHour }
procedure TXStars.SetStartHour(Value: Integer);
begin
  FStartHour := Value;
end;
{ @end $58B6A0 }

{ @routine $58B6A4 TXStars_SetEndHour }
procedure TXStars.SetEndHour(Value: Integer);
begin
  FEndHour := Value;
end;
{ @end $58B6A4 }

{ @routine $58B6A8 TXStars_SetDateTimeManager }
procedure TXStars.SetDateTimeManager(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
end;
{ @end $58B6A8 }

{ @routine $58B6AC TXStars_AddRandomStars }
procedure TXStars.AddRandomStars(CountToAdd: Integer);
var
  I: Integer;
  Star: TXStar;
  Components: TVector;
  Amount: Integer;
begin
  Amount := CountToAdd;
  if Count + Amount > MaxStarsCount then Amount := MaxStarsCount - Count;
  if Amount > 0 then
  begin
    for I := 0 to Amount - 1 do
    begin
      Star := AddStar;
      if Assigned(Star) then
      begin
        Star.Magnitude := Random;
        Star.Phi := Random * Pi * 2;
        Star.Theta := (Random - 0.5) * Pi;
        Components[0] := (255 - Random(55)) / 255;
        Components[1] := (255 - Random(55)) / 255;
        Components[2] := (255 - Random(55)) / 255;
        Components[3] := (255 - Random(55)) / 255;
        Star.Color := Components;
      end;
    end;
  end;
end;
{ @end $58B6AC }

{ @routine $58B7F0 TXStars_RemoveRandomStars }
procedure TXStars.RemoveRandomStars(Amount: Integer);
var
  I: Integer;
begin
  if Amount <= Count then
    for I := 0 to Amount - 1 do Delete(0)
  else Clear;
end;
{ @end $58B7F0 }

{ @routine $58B820 TXStars_LoadFromFile }
procedure TXStars.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FFileName := Path;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $58B820 }

{ @routine $58B88C TXStars_LoadFromStream }
procedure TXStars.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Number: Integer;
  Flag: Boolean;
  Value: Single;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    if Node.DoAsBoolean(Flag, 'visible') then SetVisible(Flag);
    if Node.DoAsBoolean(Flag, 'active') then SetActive(Flag);
    if Node.DoAsBoolean(Flag, 'twinkle') then SetTwinkle(Flag);
    if Node.DoAsSingle(Value, 'radius') then SetRadius(Value);
    if Node.DoAsInteger(Number, 'maxstarscount') then SetMaxStarsCount(Number);
    if Node.DoAsInteger(Number, 'starthour') then SetStartHour(Number);
    if Node.DoAsInteger(Number, 'endhour') then SetEndHour(Number);
  end;
  Parser.Free;
end;
{ @end $58B88C }

procedure TXStars.SaveToFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXStars.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Number: Integer;
  Flag: Boolean;
  Value: Single;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Flag := Visible;
  Node.DoAsBoolean(Flag, 'visible');
  Flag := Active;
  Node.DoAsBoolean(Flag, 'active');
  Flag := Twinkle;
  Node.DoAsBoolean(Flag, 'twinkle');
  Value := Radius;
  Node.DoAsSingle(Value, 'radius');
  Number := MaxStarsCount;
  Node.DoAsInteger(Number, 'maxstarscount');
  Number := StartHour;
  Node.DoAsInteger(Number, 'starthour');
  Number := EndHour;
  Node.DoAsInteger(Number, 'endhour');
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXStars.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $58BA1C TXStars_LoadFromBinStream }
procedure TXStars.LoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Number, I: Integer;
begin
  if Assigned(Stream) then
  begin
    Clear;
    Stream.Read(Flag, SizeOf(Flag));
    SetVisible(Flag);
    Stream.Read(Flag, SizeOf(Flag));
    SetActive(Flag);
    Stream.Read(Flag, SizeOf(Flag));
    SetTwinkle(Flag);
    Stream.Read(Value, SizeOf(Value));
    SetRadius(Value);
    Stream.Read(Number, SizeOf(Number));
    SetMaxStarsCount(Number);
    Stream.Read(Number, SizeOf(Number));
    SetStartHour(Number);
    Stream.Read(Number, SizeOf(Number));
    SetEndHour(Number);
    Stream.Read(Number, SizeOf(Number));
    for I := 0 to Number - 1 do AddStar.LoadFromBinStream(Stream);
  end;
end;
{ @end $58BA1C }

procedure TXStars.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $58BB1C TXStars_SaveToBinStream }
procedure TXStars.SaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Number, I: Integer;
begin
  if Assigned(Stream) then
  begin
    Flag := Visible;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := Active;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := Twinkle;
    Stream.Write(Flag, SizeOf(Flag));
    Value := Radius;
    Stream.Write(Value, SizeOf(Value));
    Number := MaxStarsCount;
    Stream.Write(Number, SizeOf(Number));
    Number := StartHour;
    Stream.Write(Number, SizeOf(Number));
    Number := EndHour;
    Stream.Write(Number, SizeOf(Number));
    Number := Count;
    Stream.Write(Number, SizeOf(Number));
    for I := 0 to Count - 1 do GetItemStar(I).SaveToBinStream(Stream);
  end;
end;
{ @end $58BB1C }

// @unit-initialization $58BC40
// @unit-finalization $58BC10
initialization
end.
