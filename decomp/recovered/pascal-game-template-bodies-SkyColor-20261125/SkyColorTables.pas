unit SkyColorTables;
{$A1}
interface
type
  { Borrowed views over game-owned objects. }
  TVector = packed record X,Y,Z,W: Single; end;
  TClock = class
    function Month: Word;
    function Hour: Word;
    function Minute: Word;
  end;
  TProperty = class
    function Color: TVector;
  end;
  TEntry = class
    Reserved04: array[0..3] of Byte;
    Channel08: TProperty;
    Reserved0C: array[0..3] of Byte;
    Channel10: TProperty;
    Reserved14: array[0..3] of Byte;
    Channel18: TProperty;
    Channel1C: TProperty;
    Reserved20: array[0..7] of Byte;
    Channel28: TProperty;
    Reserved2C: array[0..3] of Byte;
    Channel30: TProperty;
    Channel34: TProperty;
    Reserved38: array[0..8] of Byte;
    Channel41: TProperty;
  end;
  TDays = class
    function AtIndex(I: Integer): TEntry;
  end;
  TList = class
    function AtIndex(I: Integer): TEntry;
    function Count: Integer;
  end;
  TOverride = class
    Pad: array[4..19] of Byte;
    Index: Integer;
    Pad2: array[24..199] of Byte;
    Month, Unused, Hour, Minute: Integer;
  end;
  TBlend = class
    Pad: array[4..39] of Byte;
    Amount: Single;
  end;
  TTable = class
    Pad: array[4..51] of Byte;
    Clock: TClock;
    Entries: TList;
    Blend: TBlend;
    function Current: TEntry;
    function Days(Month: Integer): TDays;
    function OverrideState: TOverride;
    function Mix(A,B: TProperty; T: Single): TVector;
    function SampleChannel08: TVector;
    function SampleChannel10: TVector;
    function SampleChannel18: TVector;
    function SampleChannel1C: TVector;
    function SampleChannel28: TVector;
    function SampleChannel30: TVector;
    function SampleChannel34: TVector;
    function SampleChannel41: TVector;
  end;
implementation

{ Carrier definitions for native call boundaries. Only SampleChannel methods are installed. }
function TProperty.Color: TVector; begin end;
function TClock.Month: Word; begin Result:=0 end;
function TClock.Hour: Word; begin Result:=0 end;
function TClock.Minute: Word; begin Result:=0 end;
function TTable.Current: TEntry; begin Result:=nil end;
function TTable.Days(Month: Integer): TDays; begin Result:=nil end;
function TTable.OverrideState: TOverride; begin Result:=nil end;
function TDays.AtIndex(I:Integer): TEntry; begin Result:=nil end;
function TList.AtIndex(I:Integer): TEntry; begin Result:=nil end;
function TList.Count: Integer; begin Result:=0 end;
function TTable.Mix(A,B:TProperty; T:Single): TVector; begin end;
procedure SetVector(var V:TVector; A,B,C,D: Single); begin end;
function BlendVectors(const A,B:TVector; T:Single): TVector; begin end;
function TTable.SampleChannel08: TVector;
var
  State: TOverride;
begin
  if Current <> nil then Result := Current.Channel08.Color
  else if Clock <> nil then
    Result := Mix(Days(Clock.Month-1).AtIndex(Clock.Hour).Channel08,
                Days(Clock.Month-1).AtIndex(Clock.Hour+1).Channel08,Clock.Minute/60)
  else SetVector(Result,29 / 255, 126 / 255, 206 / 255, 1);
  State := OverrideState;
  if State <> nil then begin
    if (State.Index>=0) and (State.Index<Entries.Count) then
      Result := BlendVectors(Result,Entries.AtIndex(State.Index).Channel08.Color,Blend.Amount)
    else
      Result := BlendVectors(Result,Mix(Days(State.Month-1).AtIndex(State.Hour).Channel08,
              Days(State.Month-1).AtIndex(State.Hour+1).Channel08,State.Minute/60),Blend.Amount);
  end;
end;

function TTable.SampleChannel10: TVector;
var
  State: TOverride;
begin
  if Current <> nil then Result := Current.Channel10.Color
  else if Clock <> nil then
    Result := Mix(Days(Clock.Month-1).AtIndex(Clock.Hour).Channel10,
                Days(Clock.Month-1).AtIndex(Clock.Hour+1).Channel10,Clock.Minute/60)
  else SetVector(Result,128 / 255, 128 / 255, 128 / 255, 1);
  State := OverrideState;
  if State <> nil then begin
    if (State.Index>=0) and (State.Index<Entries.Count) then
      Result := BlendVectors(Result,Entries.AtIndex(State.Index).Channel10.Color,Blend.Amount)
    else
      Result := BlendVectors(Result,Mix(Days(State.Month-1).AtIndex(State.Hour).Channel10,
              Days(State.Month-1).AtIndex(State.Hour+1).Channel10,State.Minute/60),Blend.Amount);
  end;
end;

function TTable.SampleChannel18: TVector;
var
  State: TOverride;
begin
  if Current <> nil then Result := Current.Channel18.Color
  else if Clock <> nil then
    Result := Mix(Days(Clock.Month-1).AtIndex(Clock.Hour).Channel18,
                Days(Clock.Month-1).AtIndex(Clock.Hour+1).Channel18,Clock.Minute/60)
  else SetVector(Result,1, 1, 1, 1);
  State := OverrideState;
  if State <> nil then begin
    if (State.Index>=0) and (State.Index<Entries.Count) then
      Result := BlendVectors(Result,Entries.AtIndex(State.Index).Channel18.Color,Blend.Amount)
    else
      Result := BlendVectors(Result,Mix(Days(State.Month-1).AtIndex(State.Hour).Channel18,
              Days(State.Month-1).AtIndex(State.Hour+1).Channel18,State.Minute/60),Blend.Amount);
  end;
end;

function TTable.SampleChannel1C: TVector;
var
  State: TOverride;
begin
  if Current <> nil then Result := Current.Channel1C.Color
  else if Clock <> nil then
    Result := Mix(Days(Clock.Month-1).AtIndex(Clock.Hour).Channel1C,
                Days(Clock.Month-1).AtIndex(Clock.Hour+1).Channel1C,Clock.Minute/60)
  else SetVector(Result,0, 0, 0, 1);
  State := OverrideState;
  if State <> nil then begin
    if (State.Index>=0) and (State.Index<Entries.Count) then
      Result := BlendVectors(Result,Entries.AtIndex(State.Index).Channel1C.Color,Blend.Amount)
    else
      Result := BlendVectors(Result,Mix(Days(State.Month-1).AtIndex(State.Hour).Channel1C,
              Days(State.Month-1).AtIndex(State.Hour+1).Channel1C,State.Minute/60),Blend.Amount);
  end;
end;

function TTable.SampleChannel28: TVector;
var
  State: TOverride;
begin
  if Current <> nil then Result := Current.Channel28.Color
  else if Clock <> nil then
    Result := Mix(Days(Clock.Month-1).AtIndex(Clock.Hour).Channel28,
                Days(Clock.Month-1).AtIndex(Clock.Hour+1).Channel28,Clock.Minute/60)
  else SetVector(Result,0, 0, 0, 1);
  State := OverrideState;
  if State <> nil then begin
    if (State.Index>=0) and (State.Index<Entries.Count) then
      Result := BlendVectors(Result,Entries.AtIndex(State.Index).Channel28.Color,Blend.Amount)
    else
      Result := BlendVectors(Result,Mix(Days(State.Month-1).AtIndex(State.Hour).Channel28,
              Days(State.Month-1).AtIndex(State.Hour+1).Channel28,State.Minute/60),Blend.Amount);
  end;
end;

function TTable.SampleChannel30: TVector;
var
  State: TOverride;
begin
  if Current <> nil then Result := Current.Channel30.Color
  else if Clock <> nil then
    Result := Mix(Days(Clock.Month-1).AtIndex(Clock.Hour).Channel30,
                Days(Clock.Month-1).AtIndex(Clock.Hour+1).Channel30,Clock.Minute/60)
  else SetVector(Result,0, 0, 0, 1);
  State := OverrideState;
  if State <> nil then begin
    if (State.Index>=0) and (State.Index<Entries.Count) then
      Result := BlendVectors(Result,Entries.AtIndex(State.Index).Channel30.Color,Blend.Amount)
    else
      Result := BlendVectors(Result,Mix(Days(State.Month-1).AtIndex(State.Hour).Channel30,
              Days(State.Month-1).AtIndex(State.Hour+1).Channel30,State.Minute/60),Blend.Amount);
  end;
end;

function TTable.SampleChannel34: TVector;
var
  State: TOverride;
begin
  if Current <> nil then Result := Current.Channel34.Color
  else if Clock <> nil then
    Result := Mix(Days(Clock.Month-1).AtIndex(Clock.Hour).Channel34,
                Days(Clock.Month-1).AtIndex(Clock.Hour+1).Channel34,Clock.Minute/60)
  else SetVector(Result,128 / 255, 128 / 255, 128 / 255, 1);
  State := OverrideState;
  if State <> nil then begin
    if (State.Index>=0) and (State.Index<Entries.Count) then
      Result := BlendVectors(Result,Entries.AtIndex(State.Index).Channel34.Color,Blend.Amount)
    else
      Result := BlendVectors(Result,Mix(Days(State.Month-1).AtIndex(State.Hour).Channel34,
              Days(State.Month-1).AtIndex(State.Hour+1).Channel34,State.Minute/60),Blend.Amount);
  end;
end;

function TTable.SampleChannel41: TVector;
var
  State: TOverride;
begin
  if Current <> nil then Result := Current.Channel41.Color
  else if Clock <> nil then
    Result := Mix(Days(Clock.Month-1).AtIndex(Clock.Hour).Channel41,
                Days(Clock.Month-1).AtIndex(Clock.Hour+1).Channel41,Clock.Minute/60)
  else SetVector(Result,140 / 255, 160 / 255, 180 / 255, 3 / 255);
  State := OverrideState;
  if State <> nil then begin
    if (State.Index>=0) and (State.Index<Entries.Count) then
      Result := BlendVectors(Result,Entries.AtIndex(State.Index).Channel41.Color,Blend.Amount)
    else
      Result := BlendVectors(Result,Mix(Days(State.Month-1).AtIndex(State.Hour).Channel41,
              Days(State.Month-1).AtIndex(State.Hour+1).Channel41,State.Minute/60),Blend.Amount);
  end;
end;

end.
