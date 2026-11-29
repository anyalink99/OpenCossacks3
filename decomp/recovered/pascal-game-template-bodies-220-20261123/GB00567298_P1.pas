unit GB00567298_P1;
interface
type
  TLODState = class(TObject)
    Pad0: array[0..$20-5] of Byte;
    F20: Integer;
    function dep_004FB258: Integer;
  end;
  TLODStateOwner = class(TObject)
    Pad0: array[0..$8-5] of Byte;
    F8: TLODState;
  end;
  TLODUnit = class(TObject)
    Pad0: array[0..$54-5] of Byte;
    F54: Single;
    Pad1: array[0..$60-$58-1] of Byte;
    F60: TLODStateOwner;
    Pad2: array[0..$84-$64-1] of Byte;
    F84: Byte;
  end;
  TLODUnitList = class(TObject)
    function dep_00562434: Integer;
    function dep_0056233C(J: Integer): TLODUnit;
  end;
  TLODLevel = class(TObject)
    F4: Integer;
    F8: Integer;
    FC: Integer;
    Pad0: array[0..$18-$10-1] of Byte;
    F18: Single;
    F1C: Single;
    F20: Single;
  end;
  TLODTarget = class(TObject)
    Pad0: array[0..$29-5] of Byte;
    F29: Boolean;
    F2C: Integer;
  end;
  TLODLevels = class(TObject)
    function dep_00546B1C(I: Integer): TLODLevel;
    function dep_00546B4C: Integer;
  end;
  TLODSource = class(TObject)
    function dep_0085AAE4: Boolean;
    function dep_0085B214(Id: Integer; Kind: Byte): TLODTarget;
  end;
  TXLODActor = class(TObject)
    Pad0: array[0..$1AC-5] of Byte;
    F1AC: TLODLevels;
    F1B0: Boolean;
    function dep_0056554C: Integer;
    function dep_005658F4(I: Integer): TLODUnitList;
    procedure sub_00567298(Source: TLODSource);
  end;
implementation
procedure TXLODActor.sub_00567298(Source: TLODSource);
var
  U: TLODUnit;
  Level: TLODLevel;
  Target: TLODTarget;

  procedure dep_005671B0;
  var I, J: Integer;
  begin
    for I := dep_0056554C - 1 downto 0 do
      for J := dep_005658F4(I).dep_00562434 - 1 downto 0 do
      begin
        U := dep_005658F4(I).dep_0056233C(J);
        if (U.F60.F8.F20 = 2) and (U.F54 >= Level.F18) and (U.F54 < Level.F20) then
          if U.F60.F8.dep_004FB258 > Target.F2C then
          begin
            Level.F4 := Level.F8;
            Level.FC := -2;
          end
          else
            U.F84 := 1;
      end;
  end;

var
  I: Integer;
begin
  if not F1B0 and Source.dep_0085AAE4 then
    for I := F1AC.dep_00546B4C - 1 downto 0 do
    begin
      Level := F1AC.dep_00546B1C(I);
      Target := Source.dep_0085B214(Level.F4, 1);
      if (Target <> nil) and Target.F29 then dep_005671B0;
      Target := Source.dep_0085B214(Level.F4, 2);
      if (Target <> nil) and Target.F29 then dep_005671B0;
    end;
  F1B0 := True;
end;
function TLODState.dep_004FB258: Integer; begin Result := 0; end;
function TLODUnitList.dep_00562434: Integer; begin Result := 0; end;
function TLODUnitList.dep_0056233C(J: Integer): TLODUnit; begin Result := nil; end;
function TLODLevels.dep_00546B1C(I: Integer): TLODLevel; begin Result := nil; end;
function TLODLevels.dep_00546B4C: Integer; begin Result := 0; end;
function TLODSource.dep_0085AAE4: Boolean; begin Result := False; end;
function TLODSource.dep_0085B214(Id: Integer; Kind: Byte): TLODTarget; begin Result := nil; end;
function TXLODActor.dep_0056554C: Integer; begin Result := 0; end;
function TXLODActor.dep_005658F4(I: Integer): TLODUnitList; begin Result := nil; end;
end.
