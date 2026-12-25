unit XPatternFreqs;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWSerializer, OSWVectorTypes;

type
  TXPatternFreq = class;
  TXPatternFreqs = class;
  TXBridgePatternFreq = class;
  TXBridgePatternFreqs = class;

  { InstanceSize 20 }
  TXPatternFreq = class(TObject)
  public
    FPattern: string; // +4
    FField08: Pointer; // +8
    FFrequency: Single; // +C
    FField10: Integer; // +10
    constructor Create; virtual; // @0058C198
    procedure LoadFromStruct(Node: TOSWParserStruct); virtual; // @0058C1DC
    procedure SaveToStruct(Node: TOSWParserStruct); virtual; // @0058C270
    property FField0C: Single read FFrequency write FFrequency;
    property Frequency: Single read FFrequency write FFrequency;
    property Pattern: string read FPattern write FPattern;
  end;

  { InstanceSize 28 }
  TXPatternFreqs = class(TPersistentObjectList)
  public
    destructor Destroy; override; // @0058C2C0
    function GetPatternFreq(Index: Integer): TXPatternFreq; // @0058C2EC
    function AddPatternFreq: TXPatternFreq; // @0058C310
    function GetRandomPatternFreq: TXPatternFreq;
    procedure LoadFromStruct(Node: TOSWParserStruct); // @0058C3D4
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property PatternFreq[Index: Integer]: TXPatternFreq read GetPatternFreq; // ?
    property RandomPatternFreq: TXPatternFreq read GetRandomPatternFreq; // ?
  end;

  { InstanceSize 24 }
  TXBridgePatternFreq = class(TXPatternFreq)
  public
    FSize: Single; // +14
    constructor Create; override; // @0058C424
    destructor Destroy; override; // @0058C460
    procedure LoadFromStruct(Node: TOSWParserStruct); override; // @0058C488
    procedure SaveToStruct(Node: TOSWParserStruct); override; // @0058C4C4
    property Size: Single read FSize write FSize;
  end;

  { InstanceSize 28 }
  TXBridgePatternFreqs = class(TPersistentObjectList)
  public
    destructor Destroy; override; // @0058C4FC
    function GetBridgePatternFreq(Index: Integer): TXBridgePatternFreq;
    function AddBridgePatternFreq: TXBridgePatternFreq; // @0058C54C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @0058C56C
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property BridgePatternFreq[Index: Integer]: TXBridgePatternFreq read GetBridgePatternFreq; // ?
  end;


implementation

constructor TXPatternFreq.Create; {@0058C198}
begin
end;

procedure TXPatternFreq.LoadFromStruct(Node: TOSWParserStruct); {@0058C1DC}
begin
end;

procedure TXPatternFreq.SaveToStruct(Node: TOSWParserStruct); {@0058C270}
begin
end;

destructor TXPatternFreqs.Destroy; {@0058C2C0}
begin
end;

function TXPatternFreqs.GetPatternFreq(Index: Integer): TXPatternFreq; {@0058C2EC}
begin
end;

function TXPatternFreqs.AddPatternFreq: TXPatternFreq; {@0058C310}
begin
end;

function TXPatternFreqs.GetRandomPatternFreq: TXPatternFreq;
var
  I: Integer;
  Value, Sum: Single;
begin
  Sum := 0;
  for I := 0 to Count - 1 do
    Sum := Sum + GetPatternFreq(I).FFrequency;
  if Sum = 0 then
    Result := GetPatternFreq(0)
  else
  begin
    Value := Random * Sum;
    Sum := 0;
    for I := 0 to Count - 1 do
    begin
      Sum := Sum + GetPatternFreq(I).FFrequency;
      if Sum > Value then
        Break;
    end;
    Result := GetPatternFreq(I);
  end;
end;

procedure TXPatternFreqs.LoadFromStruct(Node: TOSWParserStruct); {@0058C3D4}
begin
end;

procedure TXPatternFreqs.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

constructor TXBridgePatternFreq.Create; {@0058C424}
begin
end;

destructor TXBridgePatternFreq.Destroy; {@0058C460}
begin
end;

procedure TXBridgePatternFreq.LoadFromStruct(Node: TOSWParserStruct); {@0058C488}
begin
end;

procedure TXBridgePatternFreq.SaveToStruct(Node: TOSWParserStruct); {@0058C4C4}
begin
end;

destructor TXBridgePatternFreqs.Destroy; {@0058C4FC}
begin
end;

function TXBridgePatternFreqs.GetBridgePatternFreq(Index: Integer): TXBridgePatternFreq;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXBridgePatternFreq(Get(Index))
  else
    Result := nil;
end;

function TXBridgePatternFreqs.AddBridgePatternFreq: TXBridgePatternFreq; {@0058C54C}
begin
end;

procedure TXBridgePatternFreqs.LoadFromStruct(Node: TOSWParserStruct); {@0058C56C}
begin
end;

procedure TXBridgePatternFreqs.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

end.
