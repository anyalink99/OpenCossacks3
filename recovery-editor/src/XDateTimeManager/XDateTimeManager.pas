unit XDateTimeManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWVectorTypes;

type
  TXDateTimeManager = class;

  { InstanceSize 36 }
  TXDateTimeManager = class(TObject)
  public
    FCurrentDateTime: TDateTime; // +8
    FDeltaTime: Single; // +10
    FSpeedFactor: Single; // +14
    FNormalSpeedFactor: Single; // +18
    FEnabled: Boolean; // +1C
    FFileName: string; // +20
    destructor Destroy; override; // @009F238C
    constructor Create; // @009F2350
    procedure DoProgress(const progressTime: TProgressTimes); // @009F23C0
    function GetCurrentIntervalFactor: Single; // @009F2420
    procedure PrepareData; // @009F2448
    function GetNormalSpeedFactor: Single; // @009F2480
    procedure SetNormalSpeedFactor(Value: Single); // @009F24AC
    procedure SetSpeedFactor(Value: Single); // @009F24D0
    function GetSpeedFactor: Single; // @009F24F4
    function GetYear: Word; // @009F2520
    function GetMonth: Word; // @009F252C
    function GetDay: Word; // @009F2538
    function GetHour: Word; // @009F2544
    function GetMinute: Word; // @009F2550
    function GetSecond: Word; // @009F255C
    procedure SetYear(Value: Word); // @009F2568
    procedure SetMonth(Value: Word); // @009F25FC
    procedure SetDay(Value: Word); // @009F2690
    procedure SetHour(Value: Word); // @009F2724
    procedure SetMinute(Value: Word); // @009F27B4
    procedure SetSecond(Value: Word); // @009F2844
    procedure SetCurrentDateTime(Value: TDateTime); // @009F28D4
    function GetCurrentDateTime: TDateTime; // @009F28E8
    procedure LoadFromFile(const FileName: string); // @009F2900
    procedure LoadFromStream(Stream: TStream); // @009F296C
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromBinFile(const S: string);
    procedure LoadFromBinStream(Stream: TStream); // @009F2D28
    procedure SaveToBinFile(const S: string);
    procedure SaveToBinStream(Stream: TStream); // @009F2E00
    procedure Activate; // @009F2ED8
    procedure Deactivate;
    property CurrentIntervalFactor: Single read GetCurrentIntervalFactor; // ?
    property NormalSpeedFactor: Single read GetNormalSpeedFactor write SetNormalSpeedFactor;
    property SpeedFactor: Single read GetSpeedFactor write SetSpeedFactor;
    property Year: Word read GetYear write SetYear;
    property Month: Word read GetMonth write SetMonth;
    property Day: Word read GetDay write SetDay;
    property Hour: Word read GetHour write SetHour;
    property Minute: Word read GetMinute write SetMinute;
    property Second: Word read GetSecond write SetSecond;
    property CurrentDateTime: TDateTime read GetCurrentDateTime write SetCurrentDateTime;
    property DeltaTime: Single read FDeltaTime write FDeltaTime; // ?
    property Enabled: Boolean read FEnabled write FEnabled;
    property FileName: string read FFileName write FFileName;
  end;

function ActiveManager: TXDateTimeManager; // @009F2348
function StarForceEncodeDateTime(Year, Month, Day, Hour, Min, Sec, MSec: Word): TDateTime; stdcall; // @009F2EE0

implementation

uses
  OSWApplicationFileIO, OSWSerializer;

destructor TXDateTimeManager.Destroy; {@009F238C}
begin
end;

constructor TXDateTimeManager.Create; {@009F2350}
begin
end;

procedure TXDateTimeManager.DoProgress(const progressTime: TProgressTimes); {@009F23C0}
begin
end;

function TXDateTimeManager.GetCurrentIntervalFactor: Single; {@009F2420}
begin
end;

procedure TXDateTimeManager.PrepareData; {@009F2448}
begin
end;

function TXDateTimeManager.GetNormalSpeedFactor: Single; {@009F2480}
begin
end;

procedure TXDateTimeManager.SetNormalSpeedFactor(Value: Single); {@009F24AC}
begin
end;

procedure TXDateTimeManager.SetSpeedFactor(Value: Single); {@009F24D0}
begin
end;

function TXDateTimeManager.GetSpeedFactor: Single; {@009F24F4}
begin
end;

function TXDateTimeManager.GetYear: Word; {@009F2520}
begin
end;

function TXDateTimeManager.GetMonth: Word; {@009F252C}
begin
end;

function TXDateTimeManager.GetDay: Word; {@009F2538}
begin
end;

function TXDateTimeManager.GetHour: Word; {@009F2544}
begin
end;

function TXDateTimeManager.GetMinute: Word; {@009F2550}
begin
end;

function TXDateTimeManager.GetSecond: Word; {@009F255C}
begin
end;

procedure TXDateTimeManager.SetYear(Value: Word); {@009F2568}
begin
end;

procedure TXDateTimeManager.SetMonth(Value: Word); {@009F25FC}
begin
end;

procedure TXDateTimeManager.SetDay(Value: Word); {@009F2690}
begin
end;

procedure TXDateTimeManager.SetHour(Value: Word); {@009F2724}
begin
end;

procedure TXDateTimeManager.SetMinute(Value: Word); {@009F27B4}
begin
end;

procedure TXDateTimeManager.SetSecond(Value: Word); {@009F2844}
begin
end;

procedure TXDateTimeManager.SetCurrentDateTime(Value: TDateTime); {@009F28D4}
begin
end;

function TXDateTimeManager.GetCurrentDateTime: TDateTime; {@009F28E8}
begin
end;

procedure TXDateTimeManager.LoadFromFile(const FileName: string); {@009F2900}
begin
end;

procedure TXDateTimeManager.LoadFromStream(Stream: TStream); {@009F296C}
begin
end;

procedure TXDateTimeManager.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXDateTimeManager.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  Value: Word;
  Factor: Single;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  Value := GetYear;
  Section.DoAsWord(Value, 'year');
  Value := GetMonth;
  Section.DoAsWord(Value, 'month');
  Value := GetDay;
  Section.DoAsWord(Value, 'day');
  Value := GetHour;
  Section.DoAsWord(Value, 'hour');
  Value := GetMinute;
  Section.DoAsWord(Value, 'minute');
  Value := GetSecond;
  Section.DoAsWord(Value, 'second');
  Factor := GetSpeedFactor;
  Section.DoAsSingle(Factor, 'speedfactor');
  Factor := GetNormalSpeedFactor;
  Section.DoAsSingle(Factor, 'normalspeedfactor');
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXDateTimeManager.LoadFromBinFile(const S: string);
begin
end;

procedure TXDateTimeManager.LoadFromBinStream(Stream: TStream); {@009F2D28}
begin
end;

procedure TXDateTimeManager.SaveToBinFile(const S: string);
begin
end;

procedure TXDateTimeManager.SaveToBinStream(Stream: TStream); {@009F2E00}
begin
end;

procedure TXDateTimeManager.Activate; {@009F2ED8}
begin
end;

procedure TXDateTimeManager.Deactivate;
begin
end;

function ActiveManager: TXDateTimeManager; {@009F2348}
begin
end;

function StarForceEncodeDateTime(Year, Month, Day, Hour, Min, Sec, MSec: Word): TDateTime; stdcall; {@009F2EE0}
begin
end;

end.
