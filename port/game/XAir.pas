unit XAir;

{$I oc3.inc}

{ Port of the native unit XAir (0x0058E760..0x0058F508): the air state of the environment (weather value and
  wind vector with timed interpolation towards random or set targets), its parser loading and its binary stream
  format (part of the environment state of saves). Translated from the disassembly of the game; the 32-bit
  offsets of the game are kept as comments. }

interface

uses Classes, SysUtils, OC3Random, OSWVectorTypes, OSWMisc, XDateTimeManager;

type
  TXAir = class(TObject)
  private
    FActive: Boolean;                            { 04 }
    FDateTimeManager: TXDateTimeManager;         { 08 }
    FWeather: Word;                              { 0C }
    FWeatherTarget: Word;                        { 0E }
    FWeatherIntervalTarget: Word;                { 10 }
    FWeatherRandomStart: Word;                   { 12 }
    FWeatherRandomEnd: Word;                     { 14 }
    FWeatherRandom: Boolean;                     { 16 }
    FWindVector: TVector;                        { 18 }
    FWindVectorTarget: TVector;                  { 28 }
    FWindIntervalTarget: Word;                   { 38 }
    FWindRandom: Boolean;                        { 3A }
    FFileName: String;                           { 3C }
    FWeatherStart: Word;                         { 40 }
    FWeatherStartTime: Integer;                  { 44 }
    FWindStart: TVector;                         { 48 }
    FWindStartTime: Integer;                     { 58 }
    function GameSeconds: Integer;
  public
    constructor Create;                                                    { 0x0058E760 }
    destructor Destroy; override;                                          { 0x0058E798 }
    { 0x0058E7C0: advances weather and wind towards their targets (the progress times are not used) }
    procedure Sub_0058E7C0(const ProgressTime: TProgressTimes);
    { 0x0058EA3C: resets the defaults }
    procedure Sub_0058EA3C;
    { 0x0058EACC: sets the date/time manager }
    procedure Sub_0058EACC(Value: TXDateTimeManager);
    { 0x0058EAD0: SetWeather (clamped to 0..99) }
    procedure Sub_0058EAD0(Value: Word);
    { 0x0058EB00: SetWeatherTarget (clamped to 0..99, restarts the interpolation) }
    procedure Sub_0058EB00(Value: Word);
    { 0x0058EB90: SetWeatherIntervalTarget (restarts the interpolation) }
    procedure Sub_0058EB90(Value: Word);
    { 0x0058EBFC: SetWeatherRandom }
    procedure Sub_0058EBFC(Value: Boolean);
    { 0x0058EC00: SetWeatherRandomStart }
    procedure Sub_0058EC00(Value: Word);
    { 0x0058EC08: SetWeatherRandomEnd }
    procedure Sub_0058EC08(Value: Word);
    { 0x0058EC10: SetWindVector }
    procedure Sub_0058EC10(const Value: TVector);
    { 0x0058EC20: SetWindVectorTarget (restarts the interpolation) }
    procedure Sub_0058EC20(const Value: TVector);
    { 0x0058EC94: SetWindIntervalTarget (restarts the interpolation) }
    procedure Sub_0058EC94(Value: Word);
    { 0x0058ED04: SetWindRandom }
    procedure Sub_0058ED04(Value: Boolean);
    { 0x0058ED08: loads an air description file }
    procedure Sub_0058ED08(const AFileName: String);
    { 0x0058ED74: loads an air description from a stream (parser format) }
    procedure Sub_0058ED74(Stream: TStream);
    { 0x0058F034: reads the binary air state }
    procedure Sub_0058F034(Stream: TStream);
    { 0x0058F2C4: writes the binary air state }
    procedure Sub_0058F2C4(Stream: TStream);
    property Active: Boolean read FActive write FActive;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write Sub_0058EACC;
    property Weather: Word read FWeather write Sub_0058EAD0;
    property WeatherTarget: Word read FWeatherTarget write Sub_0058EB00;
    property WeatherIntervalTarget: Word read FWeatherIntervalTarget write Sub_0058EB90;
    property WeatherRandomStart: Word read FWeatherRandomStart write Sub_0058EC00;
    property WeatherRandomEnd: Word read FWeatherRandomEnd write Sub_0058EC08;
    property WeatherRandom: Boolean read FWeatherRandom write Sub_0058EBFC;
    property WindVector: TVector read FWindVector write Sub_0058EC10;
    property WindVectorTarget: TVector read FWindVectorTarget write Sub_0058EC20;
    property WindIntervalTarget: Word read FWindIntervalTarget write Sub_0058EC94;
    property WindRandom: Boolean read FWindRandom write Sub_0058ED04;
    property FileName: String read FFileName;
  end;

implementation

uses OSWGeometry, OSWSerializer, OSWApplicationFileIO, ValueReader;

{ Math.RandomRange of the game RTL (0x0043A394), on the game random generator }
function RandomRange(const AFrom, ATo: Integer): Integer;
begin
  if AFrom > ATo then
    Result := Random(AFrom - ATo) + ATo
  else
    Result := Random(ATo - AFrom) + AFrom;
end;

constructor TXAir.Create;
begin
  inherited Create;
end;

destructor TXAir.Destroy;
begin
  inherited Destroy;
end;

{ the game time in seconds as the game sums it (second + minute*60 + hour*3600 + day*86400) }
function TXAir.GameSeconds: Integer;
begin
  Result := Integer(FDateTimeManager.GetSecond);
  Result := Result + Integer(FDateTimeManager.GetMinute) * 60;
  Result := Result + Integer(FDateTimeManager.GetHour) * 60 * 60;
  Result := Result + Integer(FDateTimeManager.GetDay) * 60 * 60 * 24;
end;

procedure TXAir.Sub_0058E7C0(const ProgressTime: TProgressTimes);
var
  T, X, Z: Single;
  N: Integer;
  V: TVector;
begin
  if not FActive then
    Exit;
  Randomize;
  T := 1;
  { the game reads the clock before testing the manager for nil }
  N := GameSeconds;
  if (FDateTimeManager <> nil) and (FWeatherIntervalTarget > 0) then
  begin
    T := (N - FWeatherStartTime) / Integer(FWeatherIntervalTarget);
    if T > 0 then
      T := Sub_004A6E64(T, 0, 1)
    else
      T := 1;
  end;
  Sub_0058EAD0(Word(Sub_004A6A5C(Sub_004A2B6C(FWeatherStart, FWeatherTarget, T))));
  if FWeatherRandom and (T = 1) then
  begin
    Sub_0058EB00(Word(RandomRange(FWeatherRandomStart, FWeatherRandomEnd)));
    Sub_0058EB90(Word(Random(3600) + 3600));
  end;

  T := 1;
  N := GameSeconds;
  if (FDateTimeManager <> nil) and (FWindIntervalTarget > 0) then
  begin
    T := (N - FWindStartTime) / Integer(FWindIntervalTarget);
    T := Sub_004A6E64(T, 0, 1);
  end;
  V := Sub_004A2DB0(FWindStart, FWindVectorTarget, T);
  Sub_0058EC10(V);
  if FWindRandom and (T = 1) then
  begin
    X := (Random - 0.5) * 2;
    Z := (Random - 0.5) * 2;
    Sub_004A225C(V, X, 0, Z, 1);
    Sub_0058EC20(V);
    Sub_0058EC94(Word(Random(3600) + 3600));
  end;
end;

procedure TXAir.Sub_0058EA3C;
begin
  FActive := True;
  FFileName := '';
  FWeather := 40;
  FWeatherTarget := 40;
  FWeatherIntervalTarget := 3600;
  FWeatherRandom := False;
  { the game stores 0 and then 100 into WeatherRandomStart (WeatherRandomEnd stays) }
  FWeatherRandomStart := 0;
  FWeatherRandomStart := 100;
  Sub_004A225C(FWindVector, 1, 0, 0, 1);
  Sub_004A225C(FWindVectorTarget, 1, 0, 0, 1);
  FWindIntervalTarget := 3600;
  FWindRandom := False;
  FWeatherStart := 0;
  FWeatherStartTime := 0;
  Sub_004A225C(FWindStart, 1, 0, 0, 1);
  FWindStartTime := 0;
end;

procedure TXAir.Sub_0058EACC(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
end;

procedure TXAir.Sub_0058EAD0(Value: Word);
begin
  FWeather := Word(Sub_004A6A5C(Sub_004A6E54(Value, 0, 99)));
end;

procedure TXAir.Sub_0058EB00(Value: Word);
begin
  FWeatherTarget := Word(Sub_004A6A5C(Sub_004A6E54(Value, 0, 99)));
  FWeatherStart := FWeather;
  if FDateTimeManager <> nil then
    FWeatherStartTime := GameSeconds
  else
    FWeatherStartTime := 0;
end;

procedure TXAir.Sub_0058EB90(Value: Word);
begin
  FWeatherIntervalTarget := Value;
  FWeatherStart := FWeather;
  if FDateTimeManager <> nil then
    FWeatherStartTime := GameSeconds
  else
    FWeatherStartTime := 0;
end;

procedure TXAir.Sub_0058EBFC(Value: Boolean);
begin
  FWeatherRandom := Value;
end;

procedure TXAir.Sub_0058EC00(Value: Word);
begin
  FWeatherRandomStart := Value;
end;

procedure TXAir.Sub_0058EC08(Value: Word);
begin
  FWeatherRandomEnd := Value;
end;

procedure TXAir.Sub_0058EC10(const Value: TVector);
begin
  FWindVector := Value;
end;

procedure TXAir.Sub_0058EC20(const Value: TVector);
begin
  FWindVectorTarget := Value;
  FWindStart := FWindVector;
  if FDateTimeManager <> nil then
    FWindStartTime := GameSeconds
  else
    FWindStartTime := 0;
end;

procedure TXAir.Sub_0058EC94(Value: Word);
begin
  FWindIntervalTarget := Value;
  FWindStart := FWindVector;
  if FDateTimeManager <> nil then
    FWindStartTime := GameSeconds
  else
    FWindStartTime := 0;
end;

procedure TXAir.Sub_0058ED04(Value: Boolean);
begin
  FWindRandom := Value;
end;

procedure TXAir.Sub_0058ED08(const AFileName: String);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(AFileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_0058ED74(Stream);
    FFileName := AFileName;
  finally
    Stream.Free;
  end;
end;

procedure TXAir.Sub_0058ED74(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  W: Integer;
  B: Boolean;
  V: TVector;
begin
  Parser := TOSWParserEx.Create;
  if Parser.Sub_0089917C(Stream) then
  begin
    Root := Parser.Sub_008990A4(0);
    if Root <> nil then
    begin
      B := True;
      Root.Sub_00895DFC(B, 'active');
      FActive := B;
      W := 40;
      Root.Sub_00895E58(W, 'weather');
      Sub_0058EAD0(Word(W));
      W := 40;
      Root.Sub_00895E58(W, 'weathertarget');
      Sub_0058EB00(Word(W));
      W := 3600;
      Root.Sub_00895E58(W, 'weatherintervaltarget');
      Sub_0058EB90(Word(W));
      B := False;
      Root.Sub_00895DFC(B, 'weatherrandom');
      Sub_0058EBFC(B);
      W := 3600;
      Root.Sub_00895E58(W, 'windintervaltarget');
      Sub_0058EC94(Word(W));
      B := False;
      Root.Sub_00895DFC(B, 'windrandom');
      Sub_0058ED04(B);
      Sub_0058EC00(Word(Root.Sub_00896A8C('weatherrandomstart', 0)));
      Sub_0058EC08(Word(Root.Sub_00896A8C('weatherrandomend', 100)));
      V := XYZWHmgVector;
      Root.Sub_00896550(V, 'windvector', 4);
      Sub_0058EC10(V);
      V := XYZWHmgVector;
      Root.Sub_00896550(V, 'windvectortarget', 4);
      Sub_0058EC20(V);
    end;
  end;
  Parser.Free;
end;

procedure TXAir.Sub_0058F034(Stream: TStream);
var
  Flag: Boolean;
  Value: Word;
  Scalar: Single;
  V: TVector;
begin
  if Stream = nil then
    Exit;
  Stream.Read(Flag, 1); FActive := Flag;
  Stream.Read(Value, 2); Sub_0058EAD0(Value);
  Stream.Read(Value, 2); Sub_0058EB00(Value);
  Stream.Read(Value, 2); Sub_0058EB90(Value);
  Stream.Read(Flag, 1); Sub_0058EBFC(Flag);
  Stream.Read(Value, 2); Sub_0058EC00(Value);
  Stream.Read(Value, 2); Sub_0058EC08(Value);
  Stream.Read(FWeatherStart, 2);
  Stream.Read(FWeatherStartTime, 4);
  Stream.Read(Scalar, 4); V[0] := Scalar;
  Stream.Read(Scalar, 4); V[1] := Scalar;
  Stream.Read(Scalar, 4); V[2] := Scalar;
  Stream.Read(Scalar, 4); V[3] := Scalar;
  Sub_0058EC10(V);
  Stream.Read(Scalar, 4); V[0] := Scalar;
  Stream.Read(Scalar, 4); V[1] := Scalar;
  Stream.Read(Scalar, 4); V[2] := Scalar;
  Stream.Read(Scalar, 4); V[3] := Scalar;
  Sub_0058EC20(V);
  Stream.Read(Value, 2); Sub_0058EC94(Value);
  Stream.Read(Flag, 1); Sub_0058ED04(Flag);
  Stream.Read(Scalar, 4); V[0] := Scalar;
  Stream.Read(Scalar, 4); V[1] := Scalar;
  Stream.Read(Scalar, 4); V[2] := Scalar;
  Stream.Read(Scalar, 4); V[3] := Scalar;
  FWindStart := V;
  Stream.Read(FWindStartTime, 4);
  FFileName := ValueReader.Sub_00846A44(Stream);
end;

procedure TXAir.Sub_0058F2C4(Stream: TStream);
var
  Flag: Boolean;
  Value: Word;
  Scalar: Single;
begin
  if Stream = nil then
    Exit;
  Flag := FActive; Stream.Write(Flag, 1);
  Value := FWeather; Stream.Write(Value, 2);
  Value := FWeatherTarget; Stream.Write(Value, 2);
  Value := FWeatherIntervalTarget; Stream.Write(Value, 2);
  Flag := FWeatherRandom; Stream.Write(Flag, 1);
  Value := FWeatherRandomStart; Stream.Write(Value, 2);
  Value := FWeatherRandomEnd; Stream.Write(Value, 2);
  Stream.Write(FWeatherStart, 2);
  Stream.Write(FWeatherStartTime, 4);
  Scalar := FWindVector[0]; Stream.Write(Scalar, 4);
  Scalar := FWindVector[1]; Stream.Write(Scalar, 4);
  Scalar := FWindVector[2]; Stream.Write(Scalar, 4);
  Scalar := FWindVector[3]; Stream.Write(Scalar, 4);
  Scalar := FWindVectorTarget[0]; Stream.Write(Scalar, 4);
  Scalar := FWindVectorTarget[1]; Stream.Write(Scalar, 4);
  Scalar := FWindVectorTarget[2]; Stream.Write(Scalar, 4);
  Scalar := FWindVectorTarget[3]; Stream.Write(Scalar, 4);
  Value := FWindIntervalTarget; Stream.Write(Value, 2);
  Flag := FWindRandom; Stream.Write(Flag, 1);
  Scalar := FWindStart[0]; Stream.Write(Scalar, 4);
  Scalar := FWindStart[1]; Stream.Write(Scalar, 4);
  Scalar := FWindStart[2]; Stream.Write(Scalar, 4);
  Scalar := FWindStart[3]; Stream.Write(Scalar, 4);
  Stream.Write(FWindStartTime, 4);
  ValueReader.Sub_00846A88(Stream, FFileName);
end;

end.
