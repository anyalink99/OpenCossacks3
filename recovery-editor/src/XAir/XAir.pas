unit XAir;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, XDateTimeManager;

type
  TXAir = class;

  { InstanceSize 92 }
  TXAir = class(TObject)
  public
    FActive: Boolean; // +4
    FDateTimeManager: TXDateTimeManager; // +8
    FWeather: Word; // +C
    FWeatherTarget: Word; // +E
    FWeatherIntervalTarget: Word; // +10
    FWeatherRandomStart: Word; // +12
    FWeatherRandomEnd: Word; // +14
    FWeatherRandom: Boolean; // +16
    FWindVector: TVector; // +18
    FWindVectorTarget: TVector; // +28
    FWindIntervalTarget: Word; // +38
    FWindRandom: Boolean; // +3A
    FFileName: string; // +3C
    FWeatherStart: Word; // +40
    FWeatherStartTime: Integer; // +44
    WindStart: TVector; // +48
    FWindStartTime: Integer; // +58
    destructor Destroy; override; // @005A4554
    constructor Create; // @005A451C
    procedure DoProgress(const ProgressTime: TProgressTimes); // @005A457C
    procedure Assign(AAir: TXAir);
    procedure PrepareData; // @005A47F8
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @005A4888
    procedure SetWeather(Value: Word); // @005A488C
    procedure SetWeatherTarget(Value: Word); // @005A48BC
    procedure SetWeatherIntervalTarget(Value: Word); // @005A494C
    procedure SetWeatherRandom(Value: Boolean); // @005A49B8
    procedure SetWeatherRandomStart(Value: Word); // @005A49BC
    procedure SetWeatherRandomEnd(Value: Word); // @005A49C4
    procedure SetWindVector(const Value: TVector); // @005A49CC
    procedure SetWindVectorTarget(const Value: TVector); // @005A49DC
    procedure SetWindIntervalTarget(Value: Word); // @005A4A50
    procedure SetWindRandom(Value: Boolean); // @005A4AC0
    procedure LoadFromFile(const AFileName: string); // @005A4AC4
    procedure LoadFromStream(Stream: TStream); // @005A4B30
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromBinFile(const S: string);
    procedure LoadFromBinStream(Stream: TStream); // @005A5030
    procedure SaveToBinFile(const S: string);
    procedure SaveToBinStream(Stream: TStream); // @005A52C0
    property Active: Boolean read FActive write FActive;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property FileName: string read FFileName write FFileName;
    property Weather: Word read FWeather write SetWeather;
    property WeatherIntervalTarget: Word read FWeatherIntervalTarget write SetWeatherIntervalTarget;
    property WeatherRandom: Boolean read FWeatherRandom write SetWeatherRandom;
    property WeatherRandomEnd: Word read FWeatherRandomEnd write SetWeatherRandomEnd;
    property WeatherRandomStart: Word read FWeatherRandomStart write SetWeatherRandomStart;
    property WeatherStart: Word read FWeatherStart write FWeatherStart; // ?
    property WeatherStartTime: Integer read FWeatherStartTime write FWeatherStartTime; // ?
    property WeatherTarget: Word read FWeatherTarget write SetWeatherTarget;
    property WindIntervalTarget: Word read FWindIntervalTarget write SetWindIntervalTarget;
    property WindRandom: Boolean read FWindRandom write SetWindRandom;
    property WindStartTime: Integer read FWindStartTime write FWindStartTime; // ?
    property WindVector: TVector read FWindVector write SetWindVector;
    property WindVectorTarget: TVector read FWindVectorTarget write SetWindVectorTarget;
  end;


implementation

uses
  OSWApplicationFileIO, OSWSerializer;

destructor TXAir.Destroy; {@005A4554}
begin
end;

constructor TXAir.Create; {@005A451C}
begin
end;

procedure TXAir.DoProgress(const ProgressTime: TProgressTimes); {@005A457C}
begin
end;

procedure TXAir.Assign(AAir: TXAir);
begin
end;

procedure TXAir.PrepareData; {@005A47F8}
begin
end;

procedure TXAir.SetDateTimeManager(Value: TXDateTimeManager); {@005A4888}
begin
end;

procedure TXAir.SetWeather(Value: Word); {@005A488C}
begin
end;

procedure TXAir.SetWeatherTarget(Value: Word); {@005A48BC}
begin
end;

procedure TXAir.SetWeatherIntervalTarget(Value: Word); {@005A494C}
begin
end;

procedure TXAir.SetWeatherRandom(Value: Boolean); {@005A49B8}
begin
end;

procedure TXAir.SetWeatherRandomStart(Value: Word); {@005A49BC}
begin
end;

procedure TXAir.SetWeatherRandomEnd(Value: Word); {@005A49C4}
begin
end;

procedure TXAir.SetWindVector(const Value: TVector); {@005A49CC}
begin
end;

procedure TXAir.SetWindVectorTarget(const Value: TVector); {@005A49DC}
begin
end;

procedure TXAir.SetWindIntervalTarget(Value: Word); {@005A4A50}
begin
end;

procedure TXAir.SetWindRandom(Value: Boolean); {@005A4AC0}
begin
end;

procedure TXAir.LoadFromFile(const AFileName: string); {@005A4AC4}
begin
end;

procedure TXAir.LoadFromStream(Stream: TStream); {@005A4B30}
begin
end;

procedure TXAir.SaveToFile(const FileName: string);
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

procedure TXAir.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  Section.DoAsBoolean(FActive, 'Active');
  Section.DoAsWord(FWeather, 'Weather');
  Section.DoAsWord(FWeatherTarget, 'WeatherTarget');
  Section.DoAsWord(FWeatherIntervalTarget, 'WeatherIntervalTarget');
  Section.DoAsBoolean(FWeatherRandom, 'WeatherRandom');
  Section.DoAsVector(FWindVector, 'WindVector', 4);
  Section.DoAsVector(FWindVectorTarget, 'WindVectorTarget', 4);
  Section.DoAsWord(FWindIntervalTarget, 'WindIntervalTarget');
  Section.DoAsBoolean(FWindRandom, 'WindRandom');
  Section.WriteAsInteger('weatherrandomstart', FWeatherRandomStart);
  Section.WriteAsInteger('weatherrandomend', FWeatherRandomEnd);
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXAir.LoadFromBinFile(const S: string);
begin
end;

procedure TXAir.LoadFromBinStream(Stream: TStream); {@005A5030}
begin
end;

procedure TXAir.SaveToBinFile(const S: string);
begin
end;

procedure TXAir.SaveToBinStream(Stream: TStream); {@005A52C0}
begin
end;

end.
