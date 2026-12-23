unit XDateTimeManager;
{$I oc3.inc}

{ Game date / time and game speed (native unit XDateTimeManager, code 0x872CE4..0x8738EC; the global manager
  instance is the variable 0x9052C4). Field layout from port\decl\XDateTimeManager.pas; every routine written from
  the disassembly of decomp/game-g/cossacks.exe.
  Binary record (Sub_008734D8 / Sub_008735B0, 21 bytes): Year, Month, Day, Hour, Minute, Second (Word each),
  SpeedFactor, NormalSpeedFactor (Single), Enabled (Byte). }

interface

uses
  Classes, SysUtils, DateUtils, OSWMisc, OSWSerializer, OSWApplicationFileIO;

type
  TXDateTimeManager = class(TObject)
  public
    FCurrentDateTime: TDateTime;                 { 08 }
    FDeltaTime: Single;                          { 10 milliseconds not yet added to the date }
    FSpeedFactor: Single;                        { 14 }
    FNormalSpeedFactor: Single;                  { 18 }
    FEnabled: Boolean;                           { 1C }
    FFileName: String;                           { 20 }
    constructor Create;                                              { 0x872CEC }
    destructor Destroy; override;                                    { 0x872D28 }
    procedure Sub_00872D5C(const progressTime: TProgressTimes);      { advance the game clock }
    function GetCurrentIntervalFactor: Single;                       { 0x872DBC SpeedFactor / NormalSpeedFactor }
    procedure Sub_00872DE4;                                          { reset: 2000-01-01 12:00, speed 200 }
    function GetNormalSpeedFactor: Single;                           { 0x872E1C }
    procedure SetNormalSpeedFactor(Value: Single);                   { 0x872E48 }
    procedure SetSpeedFactor(Value: Single);                         { 0x872E6C }
    function GetSpeedFactor: Single;                                 { 0x872E90 }
    function GetYear: Word;                                          { 0x872EBC }
    function GetMonth: Word;                                         { 0x872EC8 }
    function GetDay: Word;                                           { 0x872ED4 }
    function GetHour: Word;                                          { 0x872EE0 }
    function GetMinute: Word;                                        { 0x872EEC }
    function GetSecond: Word;                                        { 0x872EF8 }
    procedure SetYear(Value: Word);                                  { 0x872F04 }
    procedure SetMonth(Value: Word);                                 { 0x872F98 }
    procedure SetDay(Value: Word);                                   { 0x87302C }
    procedure SetHour(Value: Word);                                  { 0x8730C0 }
    procedure SetMinute(Value: Word);                                { 0x873150 }
    procedure SetSecond(Value: Word);                                { 0x8731E0 }
    procedure SetCurrentDateTime(const Value: TDateTime);            { 0x873270 }
    function GetCurrentDateTime: TDateTime;                          { 0x873284 }
    procedure Sub_0087329C(const FileName: AnsiString);              { load the text file }
    procedure Sub_00873308(Stream: TStream);                         { load the text tree }
    procedure Sub_008734D8(Stream: TStream);                         { read the binary record }
    procedure Sub_008735B0(Stream: TStream);                         { write the binary record }
    property Year: Word read GetYear write SetYear;
    property Month: Word read GetMonth write SetMonth;
    property Day: Word read GetDay write SetDay;
    property Hour: Word read GetHour write SetHour;
    property Minute: Word read GetMinute write SetMinute;
    property Second: Word read GetSecond write SetSecond;
    property SpeedFactor: Single read GetSpeedFactor write SetSpeedFactor;
    property NormalSpeedFactor: Single read GetNormalSpeedFactor write SetNormalSpeedFactor;
    property CurrentDateTime: TDateTime read GetCurrentDateTime write SetCurrentDateTime;
    property Enabled: Boolean read FEnabled write FEnabled;
    property FileName: String read FFileName;
  end;

var
  G009052C4: TXDateTimeManager;   { 0x9052C4 the global manager }

function Sub_00872CE4: TXDateTimeManager;                            { the global manager }
procedure Sub_00873688(Value: TXDateTimeManager);                    { set the global manager }
function SFEncodeDT(Year, Month, Day, Hour, Min, Sec, MSec: Word): TDateTime; stdcall;   { 0x873690 }
function Sub_00873690(Year, Month, Day, Hour, Min, Sec, MSec: Word): TDateTime; stdcall;

implementation

const
  cMSecsPerDayS: Single = 86400000.0;   { 0x50D7B8 / 0x8738A0 }
  cDefaultSpeed: Single = 200.0;        { 0x43480000 }

{ DateUtils.IncMilliSecond of the game's RTL (0x50D790): ((AValue * 86400000) + N) / 86400000 on the x87 stack }
function IncMilliSecondD7(const AValue: TDateTime; const N: Int64): TDateTime;
var
  E: Extended;
begin
  E := AValue;
  E := E * cMSecsPerDayS;
  E := E + N;
  E := E / cMSecsPerDayS;
  Result := E;
end;

{ 0x872CE4 }
function Sub_00872CE4: TXDateTimeManager;
begin
  Result := G009052C4;
end;

{ 0x873688 }
procedure Sub_00873688(Value: TXDateTimeManager);
begin
  G009052C4 := Value;
end;

{ 0x873690: EncodeDate + EncodeTime without exceptions: 0 for an invalid date, the date alone for an invalid time }
function SFEncodeDT(Year, Month, Day, Hour, Min, Sec, MSec: Word): TDateTime; stdcall;
const
  DayTable: array[Boolean, 1..12] of Word = (
    (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31),
    (31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31));
var
  DateD, TimeD: Double;
  Leap, Ok: Boolean;
  I, N: Integer;
  E: Extended;
begin
  DateD := 0;
  if (Year and 3) <> 0 then
    Leap := False
  else if (Year mod 100) <> 0 then
    Leap := True
  else
    Leap := (Year mod 400) = 0;
  Ok := False;
  if (Year >= 1) and (Year <= 9999) and (Month >= 1) and (Month <= 12) and (Day >= 1) and
     (Day <= DayTable[Leap, Month]) then
  begin
    for I := 1 to Month - 1 do
      Inc(Day, DayTable[Leap, I]);
    I := Year - 1;
    N := I * 365 + I div 4 - I div 100 + I div 400 + Day - 693594;
    DateD := N;
    Ok := True;
  end;
  if Ok then
  begin
    if (Hour < 24) and (Min < 60) and (Sec < 60) and (MSec < 1000) then
    begin
      N := Hour * 3600000 + Min * 60000 + Sec * 1000 + MSec;
      E := N;
      E := E / cMSecsPerDayS;
      TimeD := E;
      DateD := DateD + TimeD;
    end;
  end;
  Result := DateD;
end;

function Sub_00873690(Year, Month, Day, Hour, Min, Sec, MSec: Word): TDateTime; stdcall;
begin
  Result := SFEncodeDT(Year, Month, Day, Hour, Min, Sec, MSec);
end;

{ TXDateTimeManager }

{ 0x872CEC }
constructor TXDateTimeManager.Create;
begin
  inherited Create;
  Sub_00872DE4;
end;

{ 0x872D28 }
destructor TXDateTimeManager.Destroy;
begin
  if Self = G009052C4 then
    G009052C4 := nil;
  inherited Destroy;
end;

{ 0x872D5C }
procedure TXDateTimeManager.Sub_00872D5C(const progressTime: TProgressTimes);
var
  Speed: Single;
begin
  if FEnabled and (FSpeedFactor > 0) then
  begin
    Speed := FSpeedFactor;
    FDeltaTime := FDeltaTime + progressTime.deltaTime;
    FCurrentDateTime := IncMilliSecondD7(FCurrentDateTime, Trunc(FDeltaTime * Speed));
    FDeltaTime := Frac(FDeltaTime * Speed) / Speed;
  end;
end;

{ 0x872DBC }
function TXDateTimeManager.GetCurrentIntervalFactor: Single;
var
  S: Single;
begin
  S := GetSpeedFactor;
  Result := S / GetNormalSpeedFactor;
end;

{ 0x872DE4 }
procedure TXDateTimeManager.Sub_00872DE4;
begin
  FEnabled := True;
  FCurrentDateTime := SFEncodeDT(2000, 1, 1, 12, 0, 0, 0);
  FDeltaTime := 0;
  FSpeedFactor := cDefaultSpeed;
  FNormalSpeedFactor := cDefaultSpeed;
end;

{ 0x872E1C }
function TXDateTimeManager.GetNormalSpeedFactor: Single;
begin
  if FNormalSpeedFactor = 0 then
    Result := cDefaultSpeed
  else
    Result := FNormalSpeedFactor;
end;

{ 0x872E48 }
procedure TXDateTimeManager.SetNormalSpeedFactor(Value: Single);
begin
  if (Value < 0) or (Value > 0) then  { 872E59 }
    FNormalSpeedFactor := Value;
end;

{ 0x872E6C }
procedure TXDateTimeManager.SetSpeedFactor(Value: Single);
begin
  if (Value < 0) or (Value > 0) then  { 872E7D }
    FSpeedFactor := Value;
end;

{ 0x872E90 }
function TXDateTimeManager.GetSpeedFactor: Single;
begin
  if FSpeedFactor = 0 then
    Result := cDefaultSpeed
  else
    Result := FSpeedFactor;
end;

{ 0x872EBC..0x872EF8: DateUtils of the RTL }
function TXDateTimeManager.GetYear: Word;
begin
  Result := YearOf(FCurrentDateTime);
end;

function TXDateTimeManager.GetMonth: Word;
begin
  Result := MonthOf(FCurrentDateTime);
end;

function TXDateTimeManager.GetDay: Word;
begin
  Result := DayOf(FCurrentDateTime);
end;

function TXDateTimeManager.GetHour: Word;
begin
  Result := HourOf(FCurrentDateTime);
end;

function TXDateTimeManager.GetMinute: Word;
begin
  Result := MinuteOf(FCurrentDateTime);
end;

function TXDateTimeManager.GetSecond: Word;
begin
  Result := SecondOf(FCurrentDateTime);
end;

{ 0x872F04..0x8731E0: DecodeDateTime, replace one part, IsValidDateTime, EncodeDateTime (DateUtils of the RTL;
  PORT: FPC's DateUtils, same arithmetic for dates after 1899-12-30) }
procedure TXDateTimeManager.SetYear(Value: Word);
var
  Y, M, D, H, N, S, MS: Word;
begin
  DecodeDateTime(FCurrentDateTime, Y, M, D, H, N, S, MS);
  if IsValidDateTime(Value, M, D, H, N, S, MS) then
    FCurrentDateTime := EncodeDateTime(Value, M, D, H, N, S, MS);
end;

procedure TXDateTimeManager.SetMonth(Value: Word);
var
  Y, M, D, H, N, S, MS: Word;
begin
  DecodeDateTime(FCurrentDateTime, Y, M, D, H, N, S, MS);
  if IsValidDateTime(Y, Value, D, H, N, S, MS) then
    FCurrentDateTime := EncodeDateTime(Y, Value, D, H, N, S, MS);
end;

procedure TXDateTimeManager.SetDay(Value: Word);
var
  Y, M, D, H, N, S, MS: Word;
begin
  DecodeDateTime(FCurrentDateTime, Y, M, D, H, N, S, MS);
  if IsValidDateTime(Y, M, Value, H, N, S, MS) then
    FCurrentDateTime := EncodeDateTime(Y, M, Value, H, N, S, MS);
end;

procedure TXDateTimeManager.SetHour(Value: Word);
var
  Y, M, D, H, N, S, MS: Word;
begin
  DecodeDateTime(FCurrentDateTime, Y, M, D, H, N, S, MS);
  if IsValidDateTime(Y, M, D, Value, N, S, MS) then
    FCurrentDateTime := EncodeDateTime(Y, M, D, Value, N, S, MS);
end;

procedure TXDateTimeManager.SetMinute(Value: Word);
var
  Y, M, D, H, N, S, MS: Word;
begin
  DecodeDateTime(FCurrentDateTime, Y, M, D, H, N, S, MS);
  if IsValidDateTime(Y, M, D, H, Value, S, MS) then
    FCurrentDateTime := EncodeDateTime(Y, M, D, H, Value, S, MS);
end;

procedure TXDateTimeManager.SetSecond(Value: Word);
var
  Y, M, D, H, N, S, MS: Word;
begin
  DecodeDateTime(FCurrentDateTime, Y, M, D, H, N, S, MS);
  if IsValidDateTime(Y, M, D, H, N, Value, MS) then
    FCurrentDateTime := EncodeDateTime(Y, M, D, H, N, Value, MS);
end;

{ 0x873270 }
procedure TXDateTimeManager.SetCurrentDateTime(const Value: TDateTime);
begin
  FCurrentDateTime := Value;
end;

{ 0x873284 }
function TXDateTimeManager.GetCurrentDateTime: TDateTime;
begin
  Result := FCurrentDateTime;
end;

{ 0x87329C }
procedure TXDateTimeManager.Sub_0087329C(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_00873308(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x873308 }
procedure TXDateTimeManager.Sub_00873308(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  W: Word;
  F: Single;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Node := Parser.Sub_008990A4(0);
  if Node <> nil then
  begin
    W := 2003;
    Node.Sub_00895EB4(W, 'year');
    SetYear(W);
    W := 7;
    Node.Sub_00895EB4(W, 'month');
    SetMonth(W);
    W := 15;
    Node.Sub_00895EB4(W, 'day');
    SetDay(W);
    W := 15;
    Node.Sub_00895EB4(W, 'hour');
    SetHour(W);
    W := 30;
    Node.Sub_00895EB4(W, 'minute');
    SetMinute(W);
    W := 18;
    Node.Sub_00895EB4(W, 'second');
    SetSecond(W);
    F := 200;
    Node.Sub_00895F10(F, 'speedfactor');
    SetSpeedFactor(F);
    F := 200;
    Node.Sub_00895F10(F, 'normalspeedfactor');
    SetNormalSpeedFactor(F);
  end;
  Parser.Free;
end;

{ 0x8734D8 }
procedure TXDateTimeManager.Sub_008734D8(Stream: TStream);
var
  W: Word;
begin
  if Stream = nil then
    Exit;
  Stream.Read(W, 2);
  SetYear(W);
  Stream.Read(W, 2);
  SetMonth(W);
  Stream.Read(W, 2);
  SetDay(W);
  Stream.Read(W, 2);
  SetHour(W);
  Stream.Read(W, 2);
  SetMinute(W);
  Stream.Read(W, 2);
  SetSecond(W);
  Stream.Read(FSpeedFactor, 4);
  Stream.Read(FNormalSpeedFactor, 4);
  Stream.Read(FEnabled, 1);
end;

{ 0x8735B0 }
procedure TXDateTimeManager.Sub_008735B0(Stream: TStream);
var
  W: Word;
begin
  if Stream = nil then
    Exit;
  W := GetYear;
  Stream.Write(W, 2);
  W := GetMonth;
  Stream.Write(W, 2);
  W := GetDay;
  Stream.Write(W, 2);
  W := GetHour;
  Stream.Write(W, 2);
  W := GetMinute;
  Stream.Write(W, 2);
  W := GetSecond;
  Stream.Write(W, 2);
  Stream.Write(FSpeedFactor, 4);
  Stream.Write(FNormalSpeedFactor, 4);
  Stream.Write(FEnabled, 1);
end;

end.
