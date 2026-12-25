unit XStars;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWTexture, XDateTimeManager;

type
  TXStar = class;
  TXStars = class;

  { InstanceSize 40 }
  TXStar = class(TCollectionItem)
  public
    FPhi: Single; // +C
    FTheta: Single; // +10
    FMagnitude: Single; // +14
    Color: TVector; // +18
    constructor Create(Collection: TCollection); override; // @005A07FC
    destructor Destroy; override; // @005A0834
    procedure Assign(Source: TPersistent); override; // @005A085C
    procedure PrepareData; // @005A08A4
    procedure LoadFromBinStream(Stream: TStream); // @005A08EC
    procedure SaveToBinStream(Stream: TStream); // @005A09A4
    property Phi: Single read FPhi write FPhi;
    property Theta: Single read FTheta write FTheta;
    property Magnitude: Single read FMagnitude write FMagnitude;
  end;

  { InstanceSize 52 }
  TXStars = class(TCollection)
  public
    FVisible: Boolean; // +18
    FActive: Boolean; // +19
    FTwinkle: Boolean; // +1A
    FRadius: Single; // +1C
    FMaxStarsCount: Integer; // +20
    FStartHour: Integer; // +24
    FEndHour: Integer; // +28
    FDateTimeManager: TXDateTimeManager; // +2C
    FFileName: string; // +30
    constructor Create; // @005A0A48
    destructor Destroy; override; // @005A0AB8
    procedure PrepareData; // @005A0B44
    procedure DoProgress(const AValue: TProgressTimes); // @005A0BA4
    procedure BuildList(const AValue: TRenderContextInfo); // @005A0C18
    function GetItemStar(Index: Integer): TXStar; // @005A0DA0
    function AddStar: TXStar; // @005A0DC8
    procedure SetVisible(Value: Boolean); // @005A0DF0
    procedure SetActive(Value: Boolean); // @005A0DF4
    procedure SetTwinkle(Value: Boolean); // @005A0DF8
    procedure SetRadius(Value: Single); // @005A0DFC
    procedure SetMaxStarsCount(Value: Integer); // @005A0E0C
    procedure SetStartHour(Value: Integer); // @005A0E10
    procedure SetEndHour(Value: Integer); // @005A0E14
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @005A0E18
    procedure AddRandomStars(Index: Integer); // @005A0E1C
    procedure RemoveRandomStars(Index: Integer); // @005A0F60
    procedure LoadFromFile(const AFileName: string); // @005A0F90
    procedure LoadFromStream(Stream: TStream); // @005A0FFC
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromBinFile(const S: string);
    procedure LoadFromBinStream(Stream: TStream); // @005A1334
    procedure SaveToBinFile(const S: string);
    procedure SaveToBinStream(Stream: TStream); // @005A1434
    property Visible: Boolean read FVisible write SetVisible;
    property Active: Boolean read FActive write SetActive;
    property Twinkle: Boolean read FTwinkle write SetTwinkle;
    property Radius: Single read FRadius write SetRadius;
    property MaxStarsCount: Integer read FMaxStarsCount write SetMaxStarsCount;
    property StartHour: Integer read FStartHour write SetStartHour;
    property EndHour: Integer read FEndHour write SetEndHour;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property FileName: string read FFileName;
    property ItemStar[Index: Integer]: TXStar read GetItemStar; // ?
  end;


implementation

uses
  OSWApplicationFileIO, OSWSerializer;

constructor TXStar.Create(Collection: TCollection); {@005A07FC}
begin
end;

destructor TXStar.Destroy; {@005A0834}
begin
end;

procedure TXStar.Assign(Source: TPersistent); {@005A085C}
begin
end;

procedure TXStar.PrepareData; {@005A08A4}
begin
end;

procedure TXStar.LoadFromBinStream(Stream: TStream); {@005A08EC}
begin
end;

procedure TXStar.SaveToBinStream(Stream: TStream); {@005A09A4}
begin
end;

constructor TXStars.Create; {@005A0A48}
begin
end;

destructor TXStars.Destroy; {@005A0AB8}
begin
end;

procedure TXStars.PrepareData; {@005A0B44}
begin
end;

procedure TXStars.DoProgress(const AValue: TProgressTimes); {@005A0BA4}
begin
end;

procedure TXStars.BuildList(const AValue: TRenderContextInfo); {@005A0C18}
begin
end;

function TXStars.GetItemStar(Index: Integer): TXStar; {@005A0DA0}
begin
end;

function TXStars.AddStar: TXStar; {@005A0DC8}
begin
end;

procedure TXStars.SetVisible(Value: Boolean); {@005A0DF0}
begin
end;

procedure TXStars.SetActive(Value: Boolean); {@005A0DF4}
begin
end;

procedure TXStars.SetTwinkle(Value: Boolean); {@005A0DF8}
begin
end;

procedure TXStars.SetRadius(Value: Single); {@005A0DFC}
begin
end;

procedure TXStars.SetMaxStarsCount(Value: Integer); {@005A0E0C}
begin
end;

procedure TXStars.SetStartHour(Value: Integer); {@005A0E10}
begin
end;

procedure TXStars.SetEndHour(Value: Integer); {@005A0E14}
begin
end;

procedure TXStars.SetDateTimeManager(Value: TXDateTimeManager); {@005A0E18}
begin
end;

procedure TXStars.AddRandomStars(Index: Integer); {@005A0E1C}
begin
end;

procedure TXStars.RemoveRandomStars(Index: Integer); {@005A0F60}
begin
end;

procedure TXStars.LoadFromFile(const AFileName: string); {@005A0F90}
begin
end;

procedure TXStars.LoadFromStream(Stream: TStream); {@005A0FFC}
begin
end;

procedure TXStars.SaveToFile(const FileName: string);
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

procedure TXStars.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  Number: Integer;
  Flag: Boolean;
  Value: Single;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  Flag := FVisible;
  Section.DoAsBoolean(Flag, 'visible');
  Flag := FActive;
  Section.DoAsBoolean(Flag, 'active');
  Flag := FTwinkle;
  Section.DoAsBoolean(Flag, 'twinkle');
  Value := FRadius;
  Section.DoAsSingle(Value, 'radius');
  Number := FMaxStarsCount;
  Section.DoAsInteger(Number, 'maxstarscount');
  Number := FStartHour;
  Section.DoAsInteger(Number, 'starthour');
  Number := FEndHour;
  Section.DoAsInteger(Number, 'endhour');
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXStars.LoadFromBinFile(const S: string);
begin
end;

procedure TXStars.LoadFromBinStream(Stream: TStream); {@005A1334}
begin
end;

procedure TXStars.SaveToBinFile(const S: string);
begin
end;

procedure TXStars.SaveToBinStream(Stream: TStream); {@005A1434}
begin
end;

end.
