unit XAir;

interface

uses OSWMisc, Classes, Math, SysUtils, OSWGeometry, OSWSerializer, XDateTimeManager, OSWScene;

type
  TXAir = class(TObject) // @size $5C
  public
    Active: Boolean; // @offset $04
    DateTimeManager: TXDateTimeManager; // @offset $08
    Weather: Word; // @offset $0C
    WeatherTarget: Word; // @offset $0E
    WeatherIntervalTarget: Word; // @offset $10
    WeatherRandomStart: Word; // @offset $12
    WeatherRandomEnd: Word; // @offset $14
    WeatherRandom: Boolean; // @offset $16
    WindVector: TVector; // @offset $18
    WindVectorTarget: TVector; // @offset $28
    WindIntervalTarget: Word; // @offset $38
    WindRandom: Boolean; // @offset $3A
    FileName: AnsiString; // @offset $3C
    WeatherStart: Word; // @offset $40
    WeatherStartTime: Integer; // @offset $44
    WindStart: TVector; // @offset $48
    WindStartTime: Integer; // @offset $58
    constructor Create; // @addr $58E760
    destructor Destroy; override; // @addr $58E798
    procedure Assign(Source: TXAir); // @unbound
    procedure PrepareData; // @addr $58EA3C
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @addr $58EACC
    procedure SetWeather(Value: Word); // @addr $58EAD0
    procedure SetWeatherTarget(Value: Word); // @addr $58EB00
    procedure SetWeatherIntervalTarget(Value: Word); // @addr $58EB90
    procedure SetWeatherRandomStart(Value: Word); // @addr $58EC00
    procedure SetWeatherRandomEnd(Value: Word); // @addr $58EC08
    procedure SetWeatherRandom(Value: Boolean); // @addr $58EBFC
    procedure SetWindVector(const Value: TVector); // @addr $58EC10
    procedure SetWindVectorTarget(const Value: TVector); // @addr $58EC20
    procedure SetWindIntervalTarget(Value: Word); // @addr $58EC94
    procedure SetWindRandom(Value: Boolean); // @addr $58ED04
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromFile(const Path: AnsiString); // @addr $58ED08
    procedure LoadFromStream(Stream: TStream); // @addr $58ED74
    procedure LoadFromBinStream(Stream: TStream); // @addr $58F034
    procedure SaveToBinStream(Stream: TStream); // @addr $58F2C4
    procedure DoProgress(const Times: TProgressTimes); // @addr $58E7C0
  end;

implementation

uses OSWApplicationFileIO, XMisc;

{ @routine $58E760 TXAir_Create }
constructor TXAir.Create;
begin
  inherited Create;
end;
{ @end $58E760 }

{ @routine $58E798 TXAir_Destroy }
destructor TXAir.Destroy;
begin
  inherited Destroy;
end;
{ @end $58E798 }

{ @routine $58E7C0 TXAir_DoProgress }
procedure TXAir.DoProgress(const Times: TProgressTimes);
var
  Fraction: Single;
  Direction: TVector;
  NowSeconds: Integer;
begin
  if not Active then Exit;
  Randomize;
  Fraction := 1;
  NowSeconds := DateTimeManager.GetSecond + DateTimeManager.GetMinute * 60 +
      DateTimeManager.GetHour * 60 * 60 + DateTimeManager.GetDay * 60 * 60 * 24;
  if Assigned(DateTimeManager) then
  if WeatherIntervalTarget > 0 then
  begin
    Fraction := (NowSeconds - WeatherStartTime) / WeatherIntervalTarget;
    if Fraction <= 0 then Fraction := 1
    else Fraction := ClampValue(Fraction, 0, 1);
  end;
  SetWeather(OSWGeometry.Round(OSWGeometry.Lerp(WeatherStart, WeatherTarget, Fraction)));
  if WeatherRandom and (Fraction = 1) then
  begin
    SetWeatherTarget(RandomRange(WeatherRandomStart, WeatherRandomEnd));
    SetWeatherIntervalTarget(3600 + Random(3600));
  end;
  Fraction := 1;
  NowSeconds := DateTimeManager.GetSecond + DateTimeManager.GetMinute * 60 +
      DateTimeManager.GetHour * 60 * 60 + DateTimeManager.GetDay * 60 * 60 * 24;
  if Assigned(DateTimeManager) then
  if WindIntervalTarget > 0 then
    Fraction := ClampValue((NowSeconds - WindStartTime) / WindIntervalTarget, 0, 1);
  SetWindVector(VectorLerp(WindStart, WindVectorTarget, Fraction));
  if WindRandom and (Fraction = 1) then
  begin
    SetVector(Direction, (Random - 0.5) * 2, 0, (Random - 0.5) * 2, 1);
    SetWindVectorTarget(Direction);
    SetWindIntervalTarget(3600 + Random(3600));
  end;
end;
{ @end $58E7C0 }

procedure TXAir.Assign(Source: TXAir);
begin
  if Assigned(Source) then
  begin
    Active := Source.Active;
    SetDateTimeManager(Source.DateTimeManager);
    SetWeather(Source.Weather);
    SetWeatherTarget(Source.WeatherTarget);
    SetWeatherIntervalTarget(Source.WeatherIntervalTarget);
    SetWeatherRandom(Source.WeatherRandom);
    WeatherStart := Source.WeatherStart;
    WeatherStartTime := Source.WeatherStartTime;
    SetWindVector(Source.WindVector);
    SetWindVectorTarget(Source.WindVectorTarget);
    SetWindIntervalTarget(Source.WindIntervalTarget);
    SetWindRandom(Source.WindRandom);
    WindStart := Source.WindStart;
    WindStartTime := Source.WindStartTime;
    FileName := Source.FileName;
  end;
end;

{ @routine $58EA3C TXAir_PrepareData }
procedure TXAir.PrepareData;
begin
  Active := True;
  FileName := '';
  Weather := 40;
  WeatherTarget := 40;
  WeatherIntervalTarget := 3600;
  WeatherRandom := False;
  WeatherRandomStart := 0;
  WeatherRandomStart := 100;
  SetVector(WindVector, 1, 0, 0, 1);
  SetVector(WindVectorTarget, 1, 0, 0, 1);
  WindIntervalTarget := 3600;
  WindRandom := False;
  WeatherStart := 0;
  WeatherStartTime := 0;
  SetVector(WindStart, 1, 0, 0, 1);
  WindStartTime := 0;
end;
{ @end $58EA3C }

{ @routine $58EACC TXAir_SetDateTimeManager }
procedure TXAir.SetDateTimeManager(Value: TXDateTimeManager);
begin
  DateTimeManager := Value;
end;
{ @end $58EACC }

{ @routine $58EAD0 TXAir_SetWeather }
procedure TXAir.SetWeather(Value: Word);
begin
  Weather := OSWGeometry.Round(ClampValue(Value, 0, 99));
end;
{ @end $58EAD0 }

{ @routine $58EB00 TXAir_SetWeatherTarget }
procedure TXAir.SetWeatherTarget(Value: Word);
begin
  WeatherTarget := OSWGeometry.Round(ClampValue(Value, 0, 99));
  WeatherStart := Weather;
  if Assigned(DateTimeManager) then
    WeatherStartTime := DateTimeManager.GetSecond + DateTimeManager.GetMinute * 60 +
      DateTimeManager.GetHour * 60 * 60 + DateTimeManager.GetDay * 60 * 60 * 24
  else WeatherStartTime := 0;
end;
{ @end $58EB00 }

{ @routine $58EB90 TXAir_SetWeatherIntervalTarget }
procedure TXAir.SetWeatherIntervalTarget(Value: Word);
begin
  WeatherIntervalTarget := Value;
  WeatherStart := Weather;
  if Assigned(DateTimeManager) then
    WeatherStartTime := DateTimeManager.GetSecond + DateTimeManager.GetMinute * 60 +
      DateTimeManager.GetHour * 60 * 60 + DateTimeManager.GetDay * 60 * 60 * 24
  else WeatherStartTime := 0;
end;
{ @end $58EB90 }

{ @routine $58EBFC TXAir_SetWeatherRandom }
procedure TXAir.SetWeatherRandom(Value: Boolean);
begin
  WeatherRandom := Value;
end;
{ @end $58EBFC }

{ @routine $58EC00 TXAir_SetWeatherRandomStart }
procedure TXAir.SetWeatherRandomStart(Value: Word);
begin
  WeatherRandomStart := Value;
end;
{ @end $58EC00 }

{ @routine $58EC08 TXAir_SetWeatherRandomEnd }
procedure TXAir.SetWeatherRandomEnd(Value: Word);
begin
  WeatherRandomEnd := Value;
end;
{ @end $58EC08 }

{ @routine $58EC10 TXAir_SetWindVector }
procedure TXAir.SetWindVector(const Value: TVector);
begin
  WindVector := Value;
end;
{ @end $58EC10 }

{ @routine $58EC20 TXAir_SetWindVectorTarget }
procedure TXAir.SetWindVectorTarget(const Value: TVector);
begin
  WindVectorTarget := Value;
  WindStart := WindVector;
  if Assigned(DateTimeManager) then
    WindStartTime := DateTimeManager.GetSecond + DateTimeManager.GetMinute * 60 +
      DateTimeManager.GetHour * 60 * 60 + DateTimeManager.GetDay * 60 * 60 * 24
  else WindStartTime := 0;
end;
{ @end $58EC20 }

{ @routine $58EC94 TXAir_SetWindIntervalTarget }
procedure TXAir.SetWindIntervalTarget(Value: Word);
begin
  WindIntervalTarget := Value;
  WindStart := WindVector;
  if Assigned(DateTimeManager) then
    WindStartTime := DateTimeManager.GetSecond + DateTimeManager.GetMinute * 60 +
      DateTimeManager.GetHour * 60 * 60 + DateTimeManager.GetDay * 60 * 60 * 24
  else WindStartTime := 0;
end;
{ @end $58EC94 }

{ @routine $58ED04 TXAir_SetWindRandom }
procedure TXAir.SetWindRandom(Value: Boolean);
begin
  WindRandom := Value;
end;
{ @end $58ED04 }

{ @routine $58ED08 TXAir_LoadFromFile }
procedure TXAir.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FileName := Path;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $58ED08 }

{ @routine $58ED74 TXAir_LoadFromStream }
procedure TXAir.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Number: Integer;
  Flag: Boolean;
  Vector: TVector;
begin
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromStream(Stream) then
  begin
    Node := Parser.GetSection(0);
    if Assigned(Node) then
    begin
      Flag := True;
      Node.DoAsBoolean(Flag, 'active');
      Active := Flag;
      Number := 40;
      Node.DoAsInteger(Number, 'weather');
      SetWeather(Number);
      Number := 40;
      Node.DoAsInteger(Number, 'weathertarget');
      SetWeatherTarget(Number);
      Number := 3600;
      Node.DoAsInteger(Number, 'weatherintervaltarget');
      SetWeatherIntervalTarget(Number);
      Flag := False;
      Node.DoAsBoolean(Flag, 'weatherrandom');
      SetWeatherRandom(Flag);
      Number := 3600;
      Node.DoAsInteger(Number, 'windintervaltarget');
      SetWindIntervalTarget(Number);
      Flag := False;
      Node.DoAsBoolean(Flag, 'windrandom');
      SetWindRandom(Flag);
      SetWeatherRandomStart(Node.ReadAsInteger('weatherrandomstart', 0));
      SetWeatherRandomEnd(Node.ReadAsInteger('weatherrandomend', 100));
      Vector := XYZWHmgVector;
      Node.DoAsVector(Vector, 'windvector', 4);
      SetWindVector(Vector);
      Vector := XYZWHmgVector;
      Node.DoAsVector(Vector, 'windvectortarget', 4);
      SetWindVectorTarget(Vector);
    end;
  end;
  Parser.Free;
end;
{ @end $58ED74 }

procedure TXAir.SaveToFile(const Path: AnsiString);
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

procedure TXAir.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Node.DoAsBoolean(Active, 'Active');
  Node.DoAsWord(Weather, 'Weather');
  Node.DoAsWord(WeatherTarget, 'WeatherTarget');
  Node.DoAsWord(WeatherIntervalTarget, 'WeatherIntervalTarget');
  Node.DoAsBoolean(WeatherRandom, 'WeatherRandom');
  Node.DoAsVector(WindVector, 'WindVector', 4);
  Node.DoAsVector(WindVectorTarget, 'WindVectorTarget', 4);
  Node.DoAsWord(WindIntervalTarget, 'WindIntervalTarget');
  Node.DoAsBoolean(WindRandom, 'WindRandom');
  Node.WriteAsInteger('weatherrandomstart', WeatherRandomStart);
  Node.WriteAsInteger('weatherrandomend', WeatherRandomEnd);
  Parser.SaveToStream(Stream);
  Parser.Free;
end;
procedure TXAir.LoadFromBinFile(const FileName: AnsiString);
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

{ @routine $58F034 TXAir_LoadFromBinStream }
procedure TXAir.LoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Number: Word;
  Vector: TVector;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Flag, SizeOf(Flag));
    Active := Flag;
    Stream.Read(Number, SizeOf(Number));
    SetWeather(Number);
    Stream.Read(Number, SizeOf(Number));
    SetWeatherTarget(Number);
    Stream.Read(Number, SizeOf(Number));
    SetWeatherIntervalTarget(Number);
    Stream.Read(Flag, SizeOf(Flag));
    SetWeatherRandom(Flag);
    Stream.Read(Number, SizeOf(Number));
    SetWeatherRandomStart(Number);
    Stream.Read(Number, SizeOf(Number));
    SetWeatherRandomEnd(Number);
    Stream.Read(WeatherStart, SizeOf(WeatherStart));
    Stream.Read(WeatherStartTime, SizeOf(WeatherStartTime));
    Stream.Read(Value, SizeOf(Value));
    Vector[0] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[1] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[2] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[3] := Value;
    SetWindVector(Vector);
    Stream.Read(Value, SizeOf(Value));
    Vector[0] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[1] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[2] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[3] := Value;
    SetWindVectorTarget(Vector);
    Stream.Read(Number, SizeOf(Number));
    SetWindIntervalTarget(Number);
    Stream.Read(Flag, SizeOf(Flag));
    SetWindRandom(Flag);
    Stream.Read(Value, SizeOf(Value));
    Vector[0] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[1] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[2] := Value;
    Stream.Read(Value, SizeOf(Value));
    Vector[3] := Value;
    WindStart := Vector;
    Stream.Read(WindStartTime, SizeOf(WindStartTime));
    FileName := LoadStrStream(Stream);
  end;
end;
{ @end $58F034 }

procedure TXAir.SaveToBinFile(const FileName: AnsiString);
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

{ @routine $58F2C4 TXAir_SaveToBinStream }
procedure TXAir.SaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Number: Word;
begin
  if Assigned(Stream) then
  begin
    Flag := Active;
    Stream.Write(Flag, SizeOf(Flag));
    Number := Weather;
    Stream.Write(Number, SizeOf(Number));
    Number := WeatherTarget;
    Stream.Write(Number, SizeOf(Number));
    Number := WeatherIntervalTarget;
    Stream.Write(Number, SizeOf(Number));
    Flag := WeatherRandom;
    Stream.Write(Flag, SizeOf(Flag));
    Number := WeatherRandomStart;
    Stream.Write(Number, SizeOf(Number));
    Number := WeatherRandomEnd;
    Stream.Write(Number, SizeOf(Number));
    Stream.Write(WeatherStart, SizeOf(WeatherStart));
    Stream.Write(WeatherStartTime, SizeOf(WeatherStartTime));
    Value := WindVector[0];
    Stream.Write(Value, SizeOf(Value));
    Value := WindVector[1];
    Stream.Write(Value, SizeOf(Value));
    Value := WindVector[2];
    Stream.Write(Value, SizeOf(Value));
    Value := WindVector[3];
    Stream.Write(Value, SizeOf(Value));
    Value := WindVectorTarget[0];
    Stream.Write(Value, SizeOf(Value));
    Value := WindVectorTarget[1];
    Stream.Write(Value, SizeOf(Value));
    Value := WindVectorTarget[2];
    Stream.Write(Value, SizeOf(Value));
    Value := WindVectorTarget[3];
    Stream.Write(Value, SizeOf(Value));
    Number := WindIntervalTarget;
    Stream.Write(Number, SizeOf(Number));
    Flag := WindRandom;
    Stream.Write(Flag, SizeOf(Flag));
    Value := WindStart[0];
    Stream.Write(Value, SizeOf(Value));
    Value := WindStart[1];
    Stream.Write(Value, SizeOf(Value));
    Value := WindStart[2];
    Stream.Write(Value, SizeOf(Value));
    Value := WindStart[3];
    Stream.Write(Value, SizeOf(Value));
    Stream.Write(WindStartTime, SizeOf(WindStartTime));
    SaveStrStream(Stream, FileName);
  end;
end;
{ @end $58F2C4 }

// @unit-initialization $58F500
// @unit-finalization $58F4D0
initialization
finalization
end.
