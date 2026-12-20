unit XStars;

{$I oc3.inc}

{ Port of the native unit XStars (0x0058B08C..0x0058BC48): the star collection of the sky dome (TXStars, items
  TXStar), its random star generation by game hour, rendering as GL points, parser loading and the binary stream
  format (written inside the sky dome state). Translated from the disassembly of the game; the 32-bit offsets of
  the game are kept as comments. }

interface

uses Classes, SysUtils, OC3Random, XDateTimeManager, OSWVectorTypes, OSWTexture;

type
  { Seventy-second route (META19): a star of the star collection (published angles and magnitude). }
  TXStar = class(TCollectionItem)
  private
    FPhi: Single;                                { 0C }
    FTheta: Single;                              { 10 }
    FMagnitude: Single;                          { 14 }
    FColor: TVector;                             { 18; identifier not evidenced; role from code }
  public
    constructor Create(Collection: TCollection); override;                 { 0x0058B08C }
    destructor Destroy; override;                                          { 0x0058B0C4 }
    procedure Assign(Source: TPersistent); override;                       { 0x0058B0EC }
    { 0x0058B134: white, Phi 0, Theta Pi/2, Magnitude 1 }
    procedure Sub_0058B134;
    { 0x0058B17C: reads colour, Phi, Theta, Magnitude (7 Singles) }
    procedure Sub_0058B17C(Stream: TStream);
    { 0x0058B234: writes colour, Phi, Theta, Magnitude (7 Singles) }
    procedure Sub_0058B234(Stream: TStream);
    property Color: TVector read FColor write FColor;
  published
    property Phi: Single read FPhi write FPhi;
    property Theta: Single read FTheta write FTheta;
    property Magnitude: Single read FMagnitude write FMagnitude;
  end;

  { Twenty-second route (class-metadata-witness-22, META16), fifth batch: own fields named by the published field
    accessors of the class TypeInfo; setters bound to the installed bodies. }
  TXStars = class(TCollection)
  private
    FVisible: Boolean;                           { 18 }
    FActive: Boolean;                            { 19 }
    FTwinkle: Boolean;                           { 1A }
    FRadius: Single;                             { 1C }
    FMaxStarsCount: Integer;                     { 20 }
    FStartHour: Integer;                         { 24 }
    FEndHour: Integer;                           { 28 }
    FDateTimeManager: TXDateTimeManager;         { 2C }
    FFileName: String;                           { 30 }
    procedure SetVisible(Value: Boolean);                                  { 0x0058B680 }
    procedure SetActive(Value: Boolean);                                   { 0x0058B684 }
    procedure SetTwinkle(Value: Boolean);                                  { 0x0058B688 }
    procedure SetRadius(Value: Single);                                    { 0x0058B68C }
    procedure SetMaxStarsCount(Value: Integer);                            { 0x0058B69C }
    procedure SetStartHour(Value: Integer);                                { 0x0058B6A0 }
    procedure SetEndHour(Value: Integer);                                  { 0x0058B6A4 }
    procedure SetDateTimeManager(Value: TXDateTimeManager);                { 0x0058B6A8 }
  public
    constructor Create;                                                    { 0x0058B2D8 }
    destructor Destroy; override;                                          { 0x0058B348 }
    procedure Assign(Source: TPersistent); override;                       { 0x0058B370 }
    { 0x0058B3D4: resets the defaults and clears the stars }
    procedure Sub_0058B3D4;
    { 0x0058B434: adds or removes one star per call depending on the game hour }
    procedure Sub_0058B434;
    { 0x0058B4A8: renders the stars as GL points }
    procedure Sub_0058B4A8(var rci: TRenderContextInfo);
    { 0x0058B630: the star of index I (nil out of range) }
    function Sub_0058B630(I: Integer): TXStar;
    { 0x0058B658: adds a default star if below MaxStarsCount (else nil) }
    function Sub_0058B658: TXStar;
    { 0x0058B6AC: adds up to N random stars }
    procedure Sub_0058B6AC(N: Integer);
    { 0x0058B7F0: deletes N stars from the front (clears if N > Count) }
    procedure Sub_0058B7F0(N: Integer);
    { 0x0058B820: loads a star description file }
    procedure Sub_0058B820(const AFileName: String);
    { 0x0058B88C: loads a star description from a stream (parser format) }
    procedure Sub_0058B88C(Stream: TStream);
    { 0x0058BA1C: reads the binary star state }
    procedure Sub_0058BA1C(Stream: TStream);
    { 0x0058BB1C: writes the binary star state }
    procedure Sub_0058BB1C(Stream: TStream);
  published
    property Visible: Boolean read FVisible write SetVisible;
    property Active: Boolean read FActive write SetActive;
    property Twinkle: Boolean read FTwinkle write SetTwinkle;
    property Radius: Single read FRadius write SetRadius;
    property MaxStarsCount: Integer read FMaxStarsCount write SetMaxStarsCount;
    property StartHour: Integer read FStartHour write SetStartHour;
    property EndHour: Integer read FEndHour write SetEndHour;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property FileName: String read FFileName;
  end;

implementation

uses OSWOpenGL, OSWGeometry, OSWState, OSWSerializer, OSWApplicationFileIO;

const
  cHalfPiBits: LongWord = $3FC90FDB;             { 0x0058B167: Single Pi/2 }

{ ------------------------------------ TXStar ------------------------------------ }

constructor TXStar.Create(Collection: TCollection);
begin
  inherited Create(Collection);
end;

destructor TXStar.Destroy;
begin
  inherited Destroy;
end;

procedure TXStar.Assign(Source: TPersistent);
begin
  if Source is TXStar then
  begin
    FColor := TXStar(Source).FColor;
    FPhi := TXStar(Source).FPhi;
    FTheta := TXStar(Source).FTheta;
    FMagnitude := TXStar(Source).FMagnitude;
  end;
  { the game always calls the inherited TPersistent.Assign here (0x0058B128) }
  inherited Assign(Source);
end;

procedure TXStar.Sub_0058B134;
begin
  FColor := Sub_004A21E8(1, 1, 1, 1);
  FPhi := 0;
  FTheta := PSingle(@cHalfPiBits)^;
  FMagnitude := 1;
end;

procedure TXStar.Sub_0058B17C(Stream: TStream);
var
  Value: Single;
  C: TVector;
begin
  if Stream = nil then
    Exit;
  Stream.Read(Value, 4); C[0] := Value;
  Stream.Read(Value, 4); C[1] := Value;
  Stream.Read(Value, 4); C[2] := Value;
  Stream.Read(Value, 4); C[3] := Value;
  FColor := C;
  Stream.Read(Value, 4); FPhi := Value;
  Stream.Read(Value, 4); FTheta := Value;
  Stream.Read(Value, 4); FMagnitude := Value;
end;

procedure TXStar.Sub_0058B234(Stream: TStream);
var
  Value: Single;
begin
  if Stream = nil then
    Exit;
  Value := FColor[0]; Stream.Write(Value, 4);
  Value := FColor[1]; Stream.Write(Value, 4);
  Value := FColor[2]; Stream.Write(Value, 4);
  Value := FColor[3]; Stream.Write(Value, 4);
  Value := FPhi; Stream.Write(Value, 4);
  Value := FTheta; Stream.Write(Value, 4);
  Value := FMagnitude; Stream.Write(Value, 4);
end;

{ ------------------------------------ TXStars ------------------------------------ }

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

destructor TXStars.Destroy;
begin
  inherited Destroy;
end;

procedure TXStars.Assign(Source: TPersistent);
begin
  if Source is TXStars then
  begin
    FVisible := TXStars(Source).FVisible;
    FActive := TXStars(Source).FActive;
    FTwinkle := TXStars(Source).FTwinkle;
    FRadius := TXStars(Source).FRadius;
    FMaxStarsCount := TXStars(Source).FMaxStarsCount;
    FStartHour := TXStars(Source).FStartHour;
    FEndHour := TXStars(Source).FEndHour;
    FDateTimeManager := TXStars(Source).FDateTimeManager;
    FFileName := TXStars(Source).FFileName;
  end;
  inherited Assign(Source);
end;

procedure TXStars.SetVisible(Value: Boolean);
begin
  FVisible := Value;
end;

procedure TXStars.SetActive(Value: Boolean);
begin
  FActive := Value;
end;

procedure TXStars.SetTwinkle(Value: Boolean);
begin
  FTwinkle := Value;
end;

procedure TXStars.SetRadius(Value: Single);
begin
  FRadius := Value;
end;

procedure TXStars.SetMaxStarsCount(Value: Integer);
begin
  FMaxStarsCount := Value;
end;

procedure TXStars.SetStartHour(Value: Integer);
begin
  FStartHour := Value;
end;

procedure TXStars.SetEndHour(Value: Integer);
begin
  FEndHour := Value;
end;

procedure TXStars.SetDateTimeManager(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
end;

procedure TXStars.Sub_0058B3D4;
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

procedure TXStars.Sub_0058B434;
begin
  if not FActive then
    Exit;
  if FDateTimeManager = nil then
    Exit;
  if (Integer(FDateTimeManager.GetHour) > FStartHour) or (Integer(FDateTimeManager.GetHour) < FEndHour) then
    Sub_0058B6AC(1)
  else if (Integer(FDateTimeManager.GetHour) > FEndHour + 1) and (Count > 0) then
    Clear
  else
    Sub_0058B7F0(1);
end;

procedure TXStars.Sub_0058B4A8(var rci: TRenderContextInfo);
var
  I: Integer;
  PointSmoothWas, AlphaTestWas, LightingWas, DepthMaskWas: Boolean;
  V: TAffineVector;
  P: TXStar;
  States: TOSWStateCache;
begin
  if not FVisible then
    Exit;
  States := TOSWStateCache(rci.GLStates);
  PointSmoothWas := States.Sub_StateEnabled(stPointSmooth);
  AlphaTestWas := States.Sub_StateEnabled(stAlphaTest);
  LightingWas := States.Sub_StateEnabled(stLighting);
  DepthMaskWas := States.DepthWriteMask;
  States.Sub_0088EF90(stPointSmooth);
  States.Sub_0088EF90(stAlphaTest);
  States.Sub_0088EFE8(stLighting);
  States.Sub_0088FAF8(False);
  glBegin(GL_POINTS);
  for I := 0 to Count - 1 do
  begin
    P := Sub_0058B630(I);
    V[1] := Sin(P.FTheta);
    V[0] := Cos(P.FTheta) * Cos(P.FPhi);
    V[2] := Cos(P.FTheta) * Sin(P.FPhi);
    Sub_004A35D4(V, FRadius);
    glColor4f(P.FColor[0], P.FColor[1], P.FColor[2], P.FColor[3]);
    if FTwinkle then
    begin
      if Random(10) > 0 then
        glVertex3fv(@V);
    end
    else
      glVertex3fv(@V);
  end;
  glEnd;
  States.Sub_0088FAF8(DepthMaskWas);
  States.Sub_0088F0E0(stLighting, LightingWas);
  States.Sub_0088F0E0(stAlphaTest, AlphaTestWas);
  States.Sub_0088F0E0(stPointSmooth, PointSmoothWas);
end;

function TXStars.Sub_0058B630(I: Integer): TXStar;
begin
  if (I >= 0) and (I < Count) then
    Result := TXStar(Items[I])
  else
    Result := nil;
end;

function TXStars.Sub_0058B658: TXStar;
begin
  if Count < FMaxStarsCount then
  begin
    Result := TXStar(Add);
    Result.Sub_0058B134;
  end
  else
    Result := nil;
end;

procedure TXStars.Sub_0058B6AC(N: Integer);
var
  I: Integer;
  P: TXStar;
  C: TVector;
begin
  if Count + N > FMaxStarsCount then
    N := FMaxStarsCount - Count;
  if N <= 0 then
    Exit;
  for I := 0 to N - 1 do
  begin
    P := Sub_0058B658;
    if P <> nil then
    begin
      P.FMagnitude := Random;
      P.FPhi := Random * Pi * 2.0;
      P.FTheta := (Random - 0.5) * Pi;
      C[0] := (255 - Random(55)) / 255.0;
      C[1] := (255 - Random(55)) / 255.0;
      C[2] := (255 - Random(55)) / 255.0;
      C[3] := (255 - Random(55)) / 255.0;
      P.FColor := C;
    end;
  end;
end;

procedure TXStars.Sub_0058B7F0(N: Integer);
var
  I: Integer;
begin
  if N <= Count then
  begin
    for I := 0 to N - 1 do
      Delete(0);
  end
  else
    Clear;
end;

procedure TXStars.Sub_0058B820(const AFileName: String);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(AFileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_0058B88C(Stream);
    FFileName := AFileName;
  finally
    Stream.Free;
  end;
end;

procedure TXStars.Sub_0058B88C(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  I: Integer;
  B: Boolean;
  F: Single;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Root := Parser.Sub_008990A4(0);
  if Root <> nil then
  begin
    if Root.Sub_00895DFC(B, 'visible') then
      SetVisible(B);
    if Root.Sub_00895DFC(B, 'active') then
      SetActive(B);
    if Root.Sub_00895DFC(B, 'twinkle') then
      SetTwinkle(B);
    if Root.Sub_00895F10(F, 'radius') then
      SetRadius(F);
    if Root.Sub_00895E58(I, 'maxstarscount') then
      SetMaxStarsCount(I);
    if Root.Sub_00895E58(I, 'starthour') then
      SetStartHour(I);
    if Root.Sub_00895E58(I, 'endhour') then
      SetEndHour(I);
  end;
  Parser.Free;
end;

procedure TXStars.Sub_0058BA1C(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  N, I: Integer;
begin
  if Stream = nil then
    Exit;
  Clear;
  Stream.Read(Flag, 1); SetVisible(Flag);
  Stream.Read(Flag, 1); SetActive(Flag);
  Stream.Read(Flag, 1); SetTwinkle(Flag);
  Stream.Read(Value, 4); SetRadius(Value);
  Stream.Read(N, 4); SetMaxStarsCount(N);
  Stream.Read(N, 4); SetStartHour(N);
  Stream.Read(N, 4); SetEndHour(N);
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
    Sub_0058B658.Sub_0058B17C(Stream);
end;

procedure TXStars.Sub_0058BB1C(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  N, I: Integer;
begin
  if Stream = nil then
    Exit;
  Flag := FVisible; Stream.Write(Flag, 1);
  Flag := FActive; Stream.Write(Flag, 1);
  Flag := FTwinkle; Stream.Write(Flag, 1);
  Value := FRadius; Stream.Write(Value, 4);
  N := FMaxStarsCount; Stream.Write(N, 4);
  N := FStartHour; Stream.Write(N, 4);
  N := FEndHour; Stream.Write(N, 4);
  N := Count; Stream.Write(N, 4);
  for I := 0 to Count - 1 do
    Sub_0058B630(I).Sub_0058B234(Stream);
end;

end.
