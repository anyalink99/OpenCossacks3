unit XDateTimeManager;

interface

uses Classes, DateUtils, OSWMisc, OSWSerializer;

type
  TXDateTimeManager = class(TObject) // @size $24
  public
    FDateTime: Double; // @offset $08
    FElapsed: Single; // @offset $10
    FSpeedFactor: Single; // @offset $14
    FNormalSpeedFactor: Single; // @offset $18
    FEnabled: Boolean; // @offset $1C
    FFileName: AnsiString; // @offset $20
    constructor Create; // @addr $872CEC
    destructor Destroy; override; // @addr $872D28
    procedure DoProgress(const Times: TProgressTimes); // @addr $872D5C
    function GetCurrentIntervalFactor: Single; // @addr $872DBC
    procedure PrepareData; // @addr $872DE4
    function GetNormalSpeedFactor: Single; // @addr $872E1C
    procedure SetNormalSpeedFactor(Value: Single); // @addr $872E48
    procedure SetSpeedFactor(Value: Single); // @addr $872E6C
    function GetSpeedFactor: Single; // @addr $872E90
    function GetYear: Word; // @addr $872EBC
    function GetMonth: Word; // @addr $872EC8
    function GetDay: Word; // @addr $872ED4
    function GetHour: Word; // @addr $872EE0
    function GetMinute: Word; // @addr $872EEC
    function GetSecond: Word; // @addr $872EF8
    procedure SetYear(Value: Word); // @addr $872F04
    procedure SetMonth(Value: Word); // @addr $872F98
    procedure SetDay(Value: Word); // @addr $87302C
    procedure SetHour(Value: Word); // @addr $8730C0
    procedure SetMinute(Value: Word); // @addr $873150
    procedure SetSecond(Value: Word); // @addr $8731E0
    procedure SetCurrentDateTime(Value: TDateTime); // @addr $873270
    function GetCurrentDateTime: TDateTime; // @addr $873284
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $87329C
    procedure LoadFromStream(Stream: TStream); // @addr $873308
    procedure LoadFromBinStream(Stream: TStream); // @addr $8734D8
    procedure SaveToBinStream(Stream: TStream); // @addr $8735B0
    procedure Activate; // @addr $873688
    procedure Deactivate; // @unbound
  published
    property Enabled: Boolean read FEnabled write FEnabled;
    property Year: Word read GetYear write SetYear;
    property Month: Word read GetMonth write SetMonth;
    property Day: Word read GetDay write SetDay;
    property Hour: Word read GetHour write SetHour;
    property Minute: Word read GetMinute write SetMinute;
    property Second: Word read GetSecond write SetSecond;
    property CurrentDateTime: TDateTime read GetCurrentDateTime write SetCurrentDateTime;
    property DeltaTime: Single read FElapsed write FElapsed;
    property SpeedFactor: Single read GetSpeedFactor write SetSpeedFactor;
    property NormalSpeedFactor: Single read GetNormalSpeedFactor write SetNormalSpeedFactor;
    property CurrentIntervalFactor: Single read GetCurrentIntervalFactor;
    property FileName: AnsiString read FFileName write FFileName;
  end;

function ActiveManager: TXDateTimeManager; // @addr $872CE4
function StarForceEncodeDateTime(Year, Month, Day, Hour, Minute, Second, Millisecond: Word): TDateTime; stdcall; // @addr $873690

implementation

uses SysUtils, OSWApplicationFileIO;

var
  ActiveDateTimeManager: TXDateTimeManager; // @addr $9052C4

{ @routine $872CE4 ActiveManager }
function ActiveManager: TXDateTimeManager;
begin
  Result := ActiveDateTimeManager;
end;
{ @end $872CE4 }

{ @routine $872CEC TXDateTimeManager_Create }
constructor TXDateTimeManager.Create;
begin
  inherited Create;
  PrepareData;
end;
{ @end $872CEC }

{ @routine $872D28 TXDateTimeManager_Destroy }
destructor TXDateTimeManager.Destroy;
begin
  if ActiveDateTimeManager = Self then ActiveDateTimeManager := nil;
  inherited Destroy;
end;
{ @end $872D28 }

{ @routine $872D5C TXDateTimeManager_DoProgress }
procedure TXDateTimeManager.DoProgress(const Times: TProgressTimes);
var
  Speed: Single;
begin
  if FEnabled and (FSpeedFactor > 0) then
  begin
    Speed := FSpeedFactor;
    FElapsed := FElapsed + Times.DeltaTime;
    FDateTime := IncSecond(FDateTime, System.Trunc(FElapsed * Speed));
    FElapsed := System.Frac(FElapsed * Speed) / Speed;
  end;
end;
{ @end $872D5C }

{ @routine $872DBC TXDateTimeManager_GetCurrentIntervalFactor }
function TXDateTimeManager.GetCurrentIntervalFactor: Single;
begin
  Result := GetSpeedFactor / GetNormalSpeedFactor;
end;
{ @end $872DBC }

{ @routine $872DE4 TXDateTimeManager_PrepareData }
procedure TXDateTimeManager.PrepareData;
begin
  FEnabled := True;
  FDateTime := StarForceEncodeDateTime(2000, 1, 1, 12, 0, 0, 0);
  FElapsed := 0;
  FSpeedFactor := 200;
  FNormalSpeedFactor := 200;
end;
{ @end $872DE4 }

{ @routine $872E1C TXDateTimeManager_GetNormalSpeedFactor }
function TXDateTimeManager.GetNormalSpeedFactor: Single;
begin
  if FNormalSpeedFactor <> 0 then Result := FNormalSpeedFactor else Result := 200;
end;
{ @end $872E1C }

{ @routine $872E48 TXDateTimeManager_SetNormalSpeedFactor }
procedure TXDateTimeManager.SetNormalSpeedFactor(Value: Single);
begin
  if Value <> 0 then FNormalSpeedFactor := Value;
end;
{ @end $872E48 }

{ @routine $872E6C TXDateTimeManager_SetSpeedFactor }
procedure TXDateTimeManager.SetSpeedFactor(Value: Single);
begin
  if Value <> 0 then FSpeedFactor := Value;
end;
{ @end $872E6C }

{ @routine $872E90 TXDateTimeManager_GetSpeedFactor }
function TXDateTimeManager.GetSpeedFactor: Single;
begin
  if FSpeedFactor <> 0 then Result := FSpeedFactor else Result := 200;
end;
{ @end $872E90 }

{ @routine $872EBC TXDateTimeManager_GetYear }
function TXDateTimeManager.GetYear: Word;
begin
  Result := YearOf(FDateTime);
end;
{ @end $872EBC }

{ @routine $872EC8 TXDateTimeManager_GetMonth }
function TXDateTimeManager.GetMonth: Word;
begin
  Result := MonthOf(FDateTime);
end;
{ @end $872EC8 }

{ @routine $872ED4 TXDateTimeManager_GetDay }
function TXDateTimeManager.GetDay: Word;
begin
  Result := DayOf(FDateTime);
end;
{ @end $872ED4 }

{ @routine $872EE0 TXDateTimeManager_GetHour }
function TXDateTimeManager.GetHour: Word;
begin
  Result := HourOf(FDateTime);
end;
{ @end $872EE0 }

{ @routine $872EEC TXDateTimeManager_GetMinute }
function TXDateTimeManager.GetMinute: Word;
begin
  Result := MinuteOf(FDateTime);
end;
{ @end $872EEC }

{ @routine $872EF8 TXDateTimeManager_GetSecond }
function TXDateTimeManager.GetSecond: Word;
begin
  Result := SecondOf(FDateTime);
end;
{ @end $872EF8 }

{ @routine $872F04 TXDateTimeManager_SetYear }
procedure TXDateTimeManager.SetYear(Value: Word);
var
  Year, Month, Day, Hour, Minute, Second, Millisecond: Word;
begin
  DecodeDateTime(FDateTime, Year, Month, Day, Hour, Minute, Second, Millisecond);
  if IsValidDateTime(Value, Month, Day, Hour, Minute, Second, Millisecond) then
    FDateTime := EncodeDateTime(Value, Month, Day, Hour, Minute, Second, Millisecond);
end;
{ @end $872F04 }

{ @routine $872F98 TXDateTimeManager_SetMonth }
procedure TXDateTimeManager.SetMonth(Value: Word);
var
  Year, Month, Day, Hour, Minute, Second, Millisecond: Word;
begin
  DecodeDateTime(FDateTime, Year, Month, Day, Hour, Minute, Second, Millisecond);
  if IsValidDateTime(Year, Value, Day, Hour, Minute, Second, Millisecond) then
    FDateTime := EncodeDateTime(Year, Value, Day, Hour, Minute, Second, Millisecond);
end;
{ @end $872F98 }

{ @routine $87302C TXDateTimeManager_SetDay }
procedure TXDateTimeManager.SetDay(Value: Word);
var
  Year, Month, Day, Hour, Minute, Second, Millisecond: Word;
begin
  DecodeDateTime(FDateTime, Year, Month, Day, Hour, Minute, Second, Millisecond);
  if IsValidDateTime(Year, Month, Value, Hour, Minute, Second, Millisecond) then
    FDateTime := EncodeDateTime(Year, Month, Value, Hour, Minute, Second, Millisecond);
end;
{ @end $87302C }

{ @routine $8730C0 TXDateTimeManager_SetHour }
procedure TXDateTimeManager.SetHour(Value: Word);
var
  Year, Month, Day, Hour, Minute, Second, Millisecond: Word;
begin
  DecodeDateTime(FDateTime, Year, Month, Day, Hour, Minute, Second, Millisecond);
  if IsValidDateTime(Year, Month, Day, Value, Minute, Second, Millisecond) then
    FDateTime := EncodeDateTime(Year, Month, Day, Value, Minute, Second, Millisecond);
end;
{ @end $8730C0 }

{ @routine $873150 TXDateTimeManager_SetMinute }
procedure TXDateTimeManager.SetMinute(Value: Word);
var
  Year, Month, Day, Hour, Minute, Second, Millisecond: Word;
begin
  DecodeDateTime(FDateTime, Year, Month, Day, Hour, Minute, Second, Millisecond);
  if IsValidDateTime(Year, Month, Day, Hour, Value, Second, Millisecond) then
    FDateTime := EncodeDateTime(Year, Month, Day, Hour, Value, Second, Millisecond);
end;
{ @end $873150 }

{ @routine $8731E0 TXDateTimeManager_SetSecond }
procedure TXDateTimeManager.SetSecond(Value: Word);
var
  Year, Month, Day, Hour, Minute, Second, Millisecond: Word;
begin
  DecodeDateTime(FDateTime, Year, Month, Day, Hour, Minute, Second, Millisecond);
  if IsValidDateTime(Year, Month, Day, Hour, Minute, Value, Millisecond) then
    FDateTime := EncodeDateTime(Year, Month, Day, Hour, Minute, Value, Millisecond);
end;
{ @end $8731E0 }

{ @routine $873270 TXDateTimeManager_SetCurrentDateTime }
procedure TXDateTimeManager.SetCurrentDateTime(Value: TDateTime);
begin
  FDateTime := Value;
end;
{ @end $873270 }

{ @routine $873284 TXDateTimeManager_GetCurrentDateTime }
function TXDateTimeManager.GetCurrentDateTime: TDateTime;
begin
  Result := FDateTime;
end;
{ @end $873284 }

{ @routine $87329C TXDateTimeManager_LoadFromFile }
procedure TXDateTimeManager.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, $20, False);
    try
      LoadFromStream(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $87329C }

{ @routine $873308 TXDateTimeManager_LoadFromStream }
procedure TXDateTimeManager.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Part: Word;
  Factor: Single;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    Part := 2003;
    Node.DoAsWord(Part, 'year');
    SetYear(Part);
    Part := 7;
    Node.DoAsWord(Part, 'month');
    SetMonth(Part);
    Part := 15;
    Node.DoAsWord(Part, 'day');
    SetDay(Part);
    Part := 15;
    Node.DoAsWord(Part, 'hour');
    SetHour(Part);
    Part := 30;
    Node.DoAsWord(Part, 'minute');
    SetMinute(Part);
    Part := 18;
    Node.DoAsWord(Part, 'second');
    SetSecond(Part);
    Factor := 200;
    Node.DoAsSingle(Factor, 'speedfactor');
    SetSpeedFactor(Factor);
    Factor := 200;
    Node.DoAsSingle(Factor, 'normalspeedfactor');
    SetNormalSpeedFactor(Factor);
  end;
  Parser.Free;
end;
{ @end $873308 }

procedure TXDateTimeManager.SaveToFile(const FileName: AnsiString);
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

procedure TXDateTimeManager.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Part: Word;
  Factor: Single;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Part := GetYear;
  Node.DoAsWord(Part, 'year');
  Part := GetMonth;
  Node.DoAsWord(Part, 'month');
  Part := GetDay;
  Node.DoAsWord(Part, 'day');
  Part := GetHour;
  Node.DoAsWord(Part, 'hour');
  Part := GetMinute;
  Node.DoAsWord(Part, 'minute');
  Part := GetSecond;
  Node.DoAsWord(Part, 'second');
  Factor := GetSpeedFactor;
  Node.DoAsSingle(Factor, 'speedfactor');
  Factor := GetNormalSpeedFactor;
  Node.DoAsSingle(Factor, 'normalspeedfactor');
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXDateTimeManager.LoadFromBinFile(const FileName: AnsiString);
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

{ @routine $8734D8 TXDateTimeManager_LoadFromBinStream }
procedure TXDateTimeManager.LoadFromBinStream(Stream: TStream);
var
  Part: Word;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Part, SizeOf(Part));
    SetYear(Part);
    Stream.Read(Part, SizeOf(Part));
    SetMonth(Part);
    Stream.Read(Part, SizeOf(Part));
    SetDay(Part);
    Stream.Read(Part, SizeOf(Part));
    SetHour(Part);
    Stream.Read(Part, SizeOf(Part));
    SetMinute(Part);
    Stream.Read(Part, SizeOf(Part));
    SetSecond(Part);
    Stream.Read(FSpeedFactor, SizeOf(FSpeedFactor));
    Stream.Read(FNormalSpeedFactor, SizeOf(FNormalSpeedFactor));
    Stream.Read(FEnabled, SizeOf(FEnabled));
  end;
end;
{ @end $8734D8 }

procedure TXDateTimeManager.SaveToBinFile(const FileName: AnsiString);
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

{ @routine $8735B0 TXDateTimeManager_SaveToBinStream }
procedure TXDateTimeManager.SaveToBinStream(Stream: TStream);
var
  Part: Word;
begin
  if Assigned(Stream) then
  begin
    Part := GetYear;
    Stream.Write(Part, SizeOf(Part));
    Part := GetMonth;
    Stream.Write(Part, SizeOf(Part));
    Part := GetDay;
    Stream.Write(Part, SizeOf(Part));
    Part := GetHour;
    Stream.Write(Part, SizeOf(Part));
    Part := GetMinute;
    Stream.Write(Part, SizeOf(Part));
    Part := GetSecond;
    Stream.Write(Part, SizeOf(Part));
    Stream.Write(FSpeedFactor, SizeOf(FSpeedFactor));
    Stream.Write(FNormalSpeedFactor, SizeOf(FNormalSpeedFactor));
    Stream.Write(FEnabled, SizeOf(FEnabled));
  end;
end;
{ @end $8735B0 }

{ @routine $873688 TXDateTimeManager_Activate }
procedure TXDateTimeManager.Activate;
begin
  ActiveDateTimeManager := Self;
end;
{ @end $873688 }

procedure TXDateTimeManager.Deactivate;
begin
  ActiveDateTimeManager := nil;
end;

{ @routine $873690 StarForceEncodeDateTime }
function StarForceEncodeDateTime(Year, Month, Day, Hour, Minute, Second, Millisecond: Word): TDateTime; stdcall;
type
  TMonthDays = array[1..12] of Word;
var
  LeapYear, Valid: Boolean;
  Days: TMonthDays;
  DateValue, TimeValue: Double;
  MonthDays: array[Boolean] of TMonthDays;
  I: Integer;
begin
  DateValue := 0;
  MonthDays[True, 1] := 31;
  MonthDays[False, 1] := 31;
  MonthDays[True, 2] := 29;
  MonthDays[False, 2] := 28;
  MonthDays[True, 3] := 31;
  MonthDays[False, 3] := 31;
  MonthDays[True, 4] := 30;
  MonthDays[False, 4] := 30;
  MonthDays[True, 5] := 31;
  MonthDays[False, 5] := 31;
  MonthDays[True, 6] := 30;
  MonthDays[False, 6] := 30;
  MonthDays[True, 7] := 31;
  MonthDays[False, 7] := 31;
  MonthDays[True, 8] := 31;
  MonthDays[False, 8] := 31;
  MonthDays[True, 9] := 30;
  MonthDays[False, 9] := 30;
  MonthDays[True, 10] := 31;
  MonthDays[False, 10] := 31;
  MonthDays[True, 11] := 30;
  MonthDays[False, 11] := 30;
  MonthDays[True, 12] := 31;
  MonthDays[False, 12] := 31;
  LeapYear := (Year mod 4 = 0) and ((Year mod 100 <> 0) or (Year mod 400 = 0));
  Valid := False;
  Days := MonthDays[LeapYear];
  if (Year >= 1) and (Year <= 9999) and (Month >= 1) and (Month <= 12) and
     (Day >= 1) and (Day <= Days[Month]) then
  begin
    for I := 1 to Month - 1 do Inc(Day, Days[I]);
    I := Year - 1;
    DateValue := I * 365 + I div 4 - I div 100 + I div 400 + Day - 693594;
    Valid := True;
  end;
  if Valid then
  begin
    Valid := False;
    if (Hour < 24) and (Minute < 60) and (Second < 60) and (Millisecond < 1000) then
    begin
      TimeValue := (Hour * 3600000 + Minute * 60000 + Second * 1000 + Millisecond) / 86400000;
      Valid := True;
    end;
    if Valid then DateValue := DateValue + TimeValue;
  end;
  Result := DateValue;
end;
{ @end $873690 }

{$IFNDEF LINUX}
{$IFNDEF UTILITY}
exports StarForceEncodeDateTime index 1 name 'SFEncodeDT';
{$ENDIF}
{$ENDIF}

// @unit-initialization $8738DC
// @unit-finalization $8738A4
initialization
  ActiveDateTimeManager := nil;
finalization
  ActiveDateTimeManager := nil;
end.
