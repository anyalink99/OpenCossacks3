unit XLightSourceManager;

interface

uses Classes, SysUtils, OSWScene, OSWSerializer;

type
  TXLightSourceManager = class(TObject) // @size $20
  public
    FScene: TOSWScene; // @offset $04
    FFileName: AnsiString; // @offset $08
    FMainIndex: Integer; // @offset $0C
    FShadowIndex: Integer; // @offset $10
    FLensFlareIndex: Integer; // @offset $14
    FMoonIndex: Integer; // @offset $18
    FAttached: Boolean; // @offset $1C
    constructor Create(AScene: TOSWScene); // @addr $5929CC
    destructor Destroy; override; // @addr $592A0C
    function Add: TOSWLightSource; // @addr $592A34
    procedure SetScene(Value: TOSWScene); // @addr $592BB8
    function GetMainLight: TOSWLightSource; // @addr $592A6C
    function GetShadowLight: TOSWLightSource; // @addr $592AA4
    function GetLensFlareLight: TOSWLightSource; // @addr $592AE0
    function GetMoonLight: TOSWLightSource; // @addr $592B18
    procedure Delete(Index: Integer); // @unbound
    procedure Defragmentation; // @unbound
    function GetByName(const Name: AnsiString): TOSWLightSource; // @unbound
    function Get(Index: Integer): TOSWLightSource; // @addr $592B50
    function GetCount: Integer; // @addr $592BBC
    procedure Clear; // @addr $592B84
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(const Path: AnsiString); // @addr $592BF8
    procedure LoadFromStream(Stream: TStream); // @addr $592C64
    procedure LoadFromBinStream(Stream: TStream); // @addr $592CC4
    procedure SaveToBinStream(Stream: TStream); // @addr $5930A8
    procedure PrepareData; // @addr $592BB4
  published
    property Count: Integer read GetCount;
    property Scene: TOSWScene read FScene write SetScene;
    property FileName: AnsiString read FFileName;
    property MainIndex: Integer read FMainIndex write FMainIndex;
    property ShadowIndex: Integer read FShadowIndex write FShadowIndex;
    property LensFlareIndex: Integer read FLensFlareIndex write FLensFlareIndex;
    property MoonIndex: Integer read FMoonIndex write FMoonIndex;
    property Attached: Boolean read FAttached write FAttached;
  end;

implementation

uses OSWApplicationFileIO, XMisc;

{ @routine $5929CC TXLightSourceManager_Create }
constructor TXLightSourceManager.Create(AScene: TOSWScene);
begin
  FScene := AScene;
  MainIndex := 0;
  ShadowIndex := 0;
  LensFlareIndex := -1;
  MoonIndex := -1;
  Attached := True;
end;
{ @end $5929CC }

{ @routine $592A0C TXLightSourceManager_Destroy }
destructor TXLightSourceManager.Destroy;
begin
  inherited Destroy;
end;
{ @end $592A0C }

procedure TXLightSourceManager.Delete(Index: Integer);
begin
  if Assigned(Get(Index)) then Get(Index).Free;
end;

{ @routine $592A34 TXLightSourceManager_Add }
function TXLightSourceManager.Add: TOSWLightSource;
begin
  if Assigned(Scene) then
  begin
    if GetCount < Scene.Lights.Count then Result := TOSWLightSource(Scene.Objects.AddNewChild(TOSWLightSource))
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $592A34 }

{ @routine $592A6C TXLightSourceManager_GetMainLight }
function TXLightSourceManager.GetMainLight: TOSWLightSource;
begin
  if Assigned(Scene) then
  begin
    if (MainIndex >= 0) and (MainIndex < Scene.Lights.Count) then Result := TOSWLightSource(Scene.Lights[MainIndex])
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $592A6C }

{ @routine $592AA4 TXLightSourceManager_GetShadowLight }
function TXLightSourceManager.GetShadowLight: TOSWLightSource;
begin
  if Assigned(Scene) then
  begin
    if (ShadowIndex >= 0) and (ShadowIndex < Scene.Lights.Count) then Result := TOSWLightSource(Scene.Lights[ShadowIndex])
    else Result := GetMainLight;
  end
  else Result := nil;
end;
{ @end $592AA4 }

{ @routine $592AE0 TXLightSourceManager_GetLensFlareLight }
function TXLightSourceManager.GetLensFlareLight: TOSWLightSource;
begin
  if Assigned(Scene) then
  begin
    if (LensFlareIndex >= 0) and (LensFlareIndex < Scene.Lights.Count) then Result := TOSWLightSource(Scene.Lights[LensFlareIndex])
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $592AE0 }

{ @routine $592B18 TXLightSourceManager_GetMoonLight }
function TXLightSourceManager.GetMoonLight: TOSWLightSource;
begin
  if Assigned(Scene) then
  begin
    if (MoonIndex >= 0) and (MoonIndex < Scene.Lights.Count) then Result := TOSWLightSource(Scene.Lights[MoonIndex])
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $592B18 }

{ @routine $592B50 TXLightSourceManager_Get }
function TXLightSourceManager.Get(Index: Integer): TOSWLightSource;
begin
  if Assigned(Scene) then
  begin
    if (Index >= 0) and (Index < Scene.Lights.Count) then Result := TOSWLightSource(Scene.Lights[Index])
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $592B50 }

function TXLightSourceManager.GetByName(const Name: AnsiString): TOSWLightSource;
var
  I: Integer;
begin
  { With a scene, the retail implementation assigns Result only on a name match. }
  if Assigned(Scene) then
  begin
    for I := 0 to Scene.Lights.Count - 1 do
      if Assigned(Get(I)) and SameText(Get(I).Name, Name) then
      begin
        Result := Get(I);
        Break;
      end;
  end
  else Result := nil;
end;

{ @routine $592B84 TXLightSourceManager_Clear }
procedure TXLightSourceManager.Clear;
var
  I: Integer;
begin
  if Assigned(Scene) then
    for I := 0 to Scene.Lights.Count - 1 do Get(I).Free;
end;
{ @end $592B84 }

procedure TXLightSourceManager.Defragmentation;
var
  N: Integer;
begin
  if Assigned(Scene) then
  begin
    N := Scene.Lights.Count;
    Scene.Lights.Pack;
    Scene.Lights.Count := N;
  end;
end;

{ @routine $592BB4 TXLightSourceManager_PrepareData }
procedure TXLightSourceManager.PrepareData;
begin
end;
{ @end $592BB4 }

{ @routine $592BB8 TXLightSourceManager_SetScene }
procedure TXLightSourceManager.SetScene(Value: TOSWScene);
begin
  FScene := Value;
end;
{ @end $592BB8 }

{ @routine $592BBC TXLightSourceManager_GetCount }
function TXLightSourceManager.GetCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  if Assigned(Scene) then
    for I := 0 to Scene.Lights.Count - 1 do
      if Assigned(Scene.Lights[I]) then Inc(Result);
end;
{ @end $592BBC }

{ @routine $592BF8 TXLightSourceManager_LoadFromFile }
procedure TXLightSourceManager.LoadFromFile(const Path: AnsiString);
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
{ @end $592BF8 }

{ @routine $592C64 TXLightSourceManager_LoadFromStream }
procedure TXLightSourceManager.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do
    Add.LoadFromStruct(Parser.GetSection(I));
  Parser.Free;
end;
{ @end $592C64 }

procedure TXLightSourceManager.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXLightSourceManager.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Index: Integer;
begin
  Parser := TOSWParserEx.Create;
  for Index := 0 to GetCount - 1 do
    Get(Index).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXLightSourceManager.LoadFromBinFile(const FileName: AnsiString);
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

{ @routine $592CC4 TXLightSourceManager_LoadFromBinStream }
procedure TXLightSourceManager.LoadFromBinStream(Stream: TStream);
var
  Value: Single;
  Flag: Boolean;
  Style: TLightStyle;
  Amount, I: Integer;
  Light: TOSWLightSource;
begin
  if Assigned(Scene) and Assigned(Stream) then
  begin
    Clear;
    Stream.Read(Amount, SizeOf(Amount));
    for I := 0 to Amount - 1 do
    begin
      Light := Add;
      Stream.Read(Value, SizeOf(Value));
      Light.Ambient.SetColorComponent(0, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Ambient.SetColorComponent(1, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Ambient.SetColorComponent(2, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Ambient.SetColorComponent(3, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SetConstAttenuation(Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Diffuse.SetColorComponent(0, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Diffuse.SetColorComponent(1, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Diffuse.SetColorComponent(2, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Diffuse.SetColorComponent(3, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SetLinearAttenuation(Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SetQuadraticAttenuation(Value);
      Stream.Read(Style, SizeOf(Style));
      Light.SetLightStyle(Style);
      Stream.Read(Flag, SizeOf(Flag));
      Light.SetShining(Flag);
      Stream.Read(Value, SizeOf(Value));
      Light.Specular.SetColorComponent(0, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Specular.SetColorComponent(1, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Specular.SetColorComponent(2, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.Specular.SetColorComponent(2, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SetSpotCutOff(Value);
      Stream.Read(Value, SizeOf(Value));
      Light.FPosition.SetCoordinate(0, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.FPosition.SetCoordinate(1, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.FPosition.SetCoordinate(2, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.FPosition.SetCoordinate(3, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SpotDirection.SetCoordinate(0, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SpotDirection.SetCoordinate(1, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SpotDirection.SetCoordinate(2, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SpotDirection.SetCoordinate(3, Value);
      Stream.Read(Value, SizeOf(Value));
      Light.SetSpotExponent(Value);
      Light.Name := LoadStrStream(Stream);
    end;
  end;
end;
{ @end $592CC4 }

procedure TXLightSourceManager.SaveToBinFile(const FileName: AnsiString);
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

{ @routine $5930A8 TXLightSourceManager_SaveToBinStream }
procedure TXLightSourceManager.SaveToBinStream(Stream: TStream);
var
  Value: Single;
  Amount: Integer;
  Flag: Boolean;
  Style: TLightStyle;
  Text: AnsiString;
  I: Integer;
begin
  if Assigned(Scene) and Assigned(Stream) then
  begin
    Amount := GetCount;
    Stream.Write(Amount, SizeOf(Amount));
    for I := 0 to Scene.Lights.Count - 1 do
      if Assigned(Get(I)) then
      begin
        Value := Get(I).Ambient.Channels[0];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Ambient.Channels[1];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Ambient.Channels[2];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Ambient.Channels[3];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).ConstAttenuation;
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Diffuse.Channels[0];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Diffuse.Channels[1];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Diffuse.Channels[2];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Diffuse.Channels[3];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).LinearAttenuation;
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).QuadraticAttenuation;
        Stream.Write(Value, SizeOf(Value));
        Style := Get(I).LightStyle;
        Stream.Write(Style, SizeOf(Style));
        Flag := Get(I).Shining;
        Stream.Write(Flag, SizeOf(Flag));
        Value := Get(I).Specular.Channels[0];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Specular.Channels[1];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Specular.Channels[2];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).Specular.Channels[3];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).SpotCutOff;
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).FPosition.FCoords[0];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).FPosition.FCoords[1];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).FPosition.FCoords[2];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).FPosition.FCoords[3];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).SpotDirection.FCoords[0];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).SpotDirection.FCoords[1];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).SpotDirection.FCoords[2];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).SpotDirection.FCoords[3];
        Stream.Write(Value, SizeOf(Value));
        Value := Get(I).SpotExponent;
        Stream.Write(Value, SizeOf(Value));
        Text := Get(I).Name;
        SaveStrStream(Stream, Text);
      end;
  end;
end;
{ @end $5930A8 }

// @unit-initialization $593564
// @unit-finalization $593534
initialization
finalization
end.
