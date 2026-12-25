unit XLightSourceManager;
{$I oc3.inc}

{ The light sources of a scene (native 0x005929CC..0x0059356B): adding/clearing the scene lights, the main,
  shadow, lens flare and moon lights by index, the light description file and the binary light block of the
  map/save streams. Translated from this repository's decomp/ recovery and checked against the disassembly of
  the game binary; the stream layout and the read/write order are the native ones (including the specular
  colour whose fourth value is read into the third component). }

interface

uses
  Classes, OSWMisc, OSWScene;

type
  TXLightSourceManager = class(TObject)
  private
    FScene: TOSWScene;                           { 04 }
    FFileName: AnsiString;                       { 08 }
    FMainIndex: Integer;                         { 0C }
    FShadowIndex: Integer;                       { 10 }
    FLensFlareIndex: Integer;                    { 14 }
    FMoonIndex: Integer;                         { 18 }
    FAttached: Boolean;                          { 1C }
  public
    constructor Create(TheScene: TOSWScene);                     { 0x005929CC }
    destructor Destroy; override;                                { 0x00592A0C }
    function Sub_00592A34: TOSWLightSource;                      { Add }
    function Sub_00592A6C: TOSWLightSource;                      { main light }
    function Sub_00592AA4: TOSWLightSource;                      { shadow light, else the main light }
    function Sub_00592AE0: TOSWLightSource;                      { lens flare light }
    function Sub_00592B18: TOSWLightSource;                      { moon light }
    function Sub_00592B50(Index: Integer): TOSWLightSource;      { light by index }
    procedure Sub_00592B84;                                      { Clear: frees the scene lights }
    procedure Sub_00592BB4;
    procedure SetScene(Value: TOSWScene);                        { 0x00592BB8 }
    function GetCount: Integer;                                  { 0x00592BBC }
    procedure Sub_00592BF8(const FileName: AnsiString);          { LoadFromFile }
    procedure Sub_00592C64(Stream: TStream);                     { LoadFromStream (description) }
    procedure Sub_00592CC4(Stream: TStream);                     { ReadLights (binary block) }
    procedure Sub_005930A8(Stream: TStream);                     { WriteLights (binary block) }
    procedure Sub_00592BB8(Value: TOSWScene); inline;
    function Sub_00592BBC: Integer; inline;
    property Count: Integer read GetCount;
    property Scene: TOSWScene read FScene write SetScene;
    property FileName: AnsiString read FFileName write FFileName;
    property MainIndex: Integer read FMainIndex write FMainIndex;
    property ShadowIndex: Integer read FShadowIndex write FShadowIndex;
    property LensFlareIndex: Integer read FLensFlareIndex write FLensFlareIndex;
    property MoonIndex: Integer read FMoonIndex write FMoonIndex;
    property Attached: Boolean read FAttached write FAttached;
  end;

implementation

uses OSWSerializer, OSWApplicationFileIO, ValueReader;

constructor TXLightSourceManager.Create(TheScene: TOSWScene);
begin
  inherited Create;
  FScene := TheScene;
  FMainIndex := 0;
  FShadowIndex := 0;
  FLensFlareIndex := -1;
  FMoonIndex := -1;
  FAttached := True;
end;

destructor TXLightSourceManager.Destroy;
begin
  inherited Destroy;
end;

function TXLightSourceManager.Sub_00592A34: TOSWLightSource;
begin
  if FScene <> nil then
  begin
    if GetCount < FScene.Lights.Count then
      Result := TOSWLightSource(FScene.Objects.Sub_004C9EE4(TOSWLightSource))
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TXLightSourceManager.Sub_00592A6C: TOSWLightSource;
begin
  if FScene <> nil then
  begin
    if (FMainIndex >= 0) and (FMainIndex < FScene.Lights.Count) then
      Result := TOSWLightSource(FScene.Lights.Get(FMainIndex))
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TXLightSourceManager.Sub_00592AA4: TOSWLightSource;
begin
  if FScene <> nil then
  begin
    if (FShadowIndex >= 0) and (FShadowIndex < FScene.Lights.Count) then
      Result := TOSWLightSource(FScene.Lights.Get(FShadowIndex))
    else
      Result := Sub_00592A6C;
  end
  else
    Result := nil;
end;

function TXLightSourceManager.Sub_00592AE0: TOSWLightSource;
begin
  if FScene <> nil then
  begin
    if (FLensFlareIndex >= 0) and (FLensFlareIndex < FScene.Lights.Count) then
      Result := TOSWLightSource(FScene.Lights.Get(FLensFlareIndex))
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TXLightSourceManager.Sub_00592B18: TOSWLightSource;
begin
  if FScene <> nil then
  begin
    if (FMoonIndex >= 0) and (FMoonIndex < FScene.Lights.Count) then
      Result := TOSWLightSource(FScene.Lights.Get(FMoonIndex))
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TXLightSourceManager.Sub_00592B50(Index: Integer): TOSWLightSource;
begin
  if FScene <> nil then
  begin
    if (Index >= 0) and (Index < FScene.Lights.Count) then
      Result := TOSWLightSource(FScene.Lights.Get(Index))
    else
      Result := nil;
  end
  else
    Result := nil;
end;

procedure TXLightSourceManager.Sub_00592B84;
var
  I: Integer;
begin
  if FScene <> nil then
    for I := 0 to FScene.Lights.Count - 1 do
      Sub_00592B50(I).Free;
end;

procedure TXLightSourceManager.Sub_00592BB4;
begin
end;

procedure TXLightSourceManager.SetScene(Value: TOSWScene);
begin
  FScene := Value;
end;

function TXLightSourceManager.GetCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  if FScene <> nil then
    for I := 0 to FScene.Lights.Count - 1 do
      if FScene.Lights.Get(I) <> nil then
        Inc(Result);
end;

procedure TXLightSourceManager.Sub_00592BB8(Value: TOSWScene);
begin
  SetScene(Value);
end;

function TXLightSourceManager.Sub_00592BBC: Integer;
begin
  Result := GetCount;
end;

procedure TXLightSourceManager.Sub_00592BF8(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_00592C64(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXLightSourceManager.Sub_00592C64(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Sub_00592B84;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  for I := 0 to Parser.Sub_0089909C - 1 do
    Sub_00592A34.Sub_004CF7EC(Parser.Sub_008990A4(I));
  Parser.Free;
end;

procedure TXLightSourceManager.Sub_00592CC4(Stream: TStream);
var
  Light: TOSWLightSource;
  Value: Single;
  N, I: Integer;
  Style, Shining: Byte;
begin
  if (FScene = nil) or (Stream = nil) then
    Exit;
  Sub_00592B84;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
  begin
    Light := Sub_00592A34;
    Stream.Read(Value, 4); Light.Ambient.Red := Value;
    Stream.Read(Value, 4); Light.Ambient.Green := Value;
    Stream.Read(Value, 4); Light.Ambient.Blue := Value;
    Stream.Read(Value, 4); Light.Ambient.Alpha := Value;
    Stream.Read(Value, 4); Light.ConstAttenuation := Value;
    Stream.Read(Value, 4); Light.Diffuse.Red := Value;
    Stream.Read(Value, 4); Light.Diffuse.Green := Value;
    Stream.Read(Value, 4); Light.Diffuse.Blue := Value;
    Stream.Read(Value, 4); Light.Diffuse.Alpha := Value;
    Stream.Read(Value, 4); Light.LinearAttenuation := Value;
    Stream.Read(Value, 4); Light.QuadraticAttenuation := Value;
    Stream.Read(Style, 1); Light.LightStyle := TLightStyle(Style);
    Stream.Read(Shining, 1); Light.Shining := Boolean(Shining);
    Stream.Read(Value, 4); Light.Specular.Red := Value;
    Stream.Read(Value, 4); Light.Specular.Green := Value;
    Stream.Read(Value, 4); Light.Specular.Blue := Value;
    Stream.Read(Value, 4); Light.Specular.Blue := Value;   { native: the fourth value goes to component 2 }
    Stream.Read(Value, 4); Light.SpotCutOff := Value;
    Stream.Read(Value, 4); Light.Position.Sub_00890D34(0, Value);
    Stream.Read(Value, 4); Light.Position.Sub_00890D34(1, Value);
    Stream.Read(Value, 4); Light.Position.Sub_00890D34(2, Value);
    Stream.Read(Value, 4); Light.Position.Sub_00890D34(3, Value);
    Stream.Read(Value, 4); Light.SpotDirection.Sub_00890D34(0, Value);
    Stream.Read(Value, 4); Light.SpotDirection.Sub_00890D34(1, Value);
    Stream.Read(Value, 4); Light.SpotDirection.Sub_00890D34(2, Value);
    Stream.Read(Value, 4); Light.SpotDirection.Sub_00890D34(3, Value);
    Stream.Read(Value, 4); Light.SpotExponent := Value;
    Light.Name := ReadNativeString(Stream);
  end;
end;

procedure TXLightSourceManager.Sub_005930A8(Stream: TStream);
var
  Value: Single;
  N, I: Integer;
  B: Byte;
  S: AnsiString;
begin
  if (FScene = nil) or (Stream = nil) then
    Exit;
  N := GetCount;
  Stream.Write(N, 4);
  for I := 0 to FScene.Lights.Count - 1 do
    if Sub_00592B50(I) <> nil then
    begin
      Value := Sub_00592B50(I).Ambient.Red; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Ambient.Green; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Ambient.Blue; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Ambient.Alpha; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).ConstAttenuation; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Diffuse.Red; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Diffuse.Green; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Diffuse.Blue; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Diffuse.Alpha; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).LinearAttenuation; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).QuadraticAttenuation; Stream.Write(Value, 4);
      B := Byte(Sub_00592B50(I).LightStyle); Stream.Write(B, 1);
      B := Byte(Sub_00592B50(I).Shining); Stream.Write(B, 1);
      Value := Sub_00592B50(I).Specular.Red; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Specular.Green; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Specular.Blue; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Specular.Alpha; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).SpotCutOff; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Position.DirectVector[0]; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Position.DirectVector[1]; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Position.DirectVector[2]; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).Position.DirectVector[3]; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).SpotDirection.DirectVector[0]; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).SpotDirection.DirectVector[1]; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).SpotDirection.DirectVector[2]; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).SpotDirection.DirectVector[3]; Stream.Write(Value, 4);
      Value := Sub_00592B50(I).SpotExponent; Stream.Write(Value, 4);
      S := Sub_00592B50(I).Name;
      WriteNativeString(Stream, S);
    end;
end;

end.
