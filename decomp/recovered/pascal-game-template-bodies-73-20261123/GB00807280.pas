unit GB00807280;
interface
type
TR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008959F8(const Name: AnsiString): TObject;
end;
TL = class(TObject)
  procedure dep_00807180(O: TObject);
end;
TM = class(TObject)
  procedure dep_00577988(O: TObject);
end;
TV = class(TObject)
  F4: AnsiString;
  F8, FC, F10, F14, F18, F1C: Single;
  F20: Integer;
  F24: TL;
  F28: Integer;
  F2C: TL;
  F30: Integer;
  F34: TL;
  F38: TM;
  procedure sub_00807280(R: TR);
end;
implementation
function TR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TR.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TR.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TR.dep_008959F8(const Name: AnsiString): TObject; begin Result := nil; end;
procedure TL.dep_00807180(O: TObject); begin end;
procedure TM.dep_00577988(O: TObject); begin end;
procedure TV.sub_00807280(R: TR);
var C, G, B: Integer;
begin
  if R <> nil then begin
    F4 := R.dep_00896BAC('Name', F4);
    F8 := R.dep_00896B1C('CriticalDist', F8);
    FC := R.dep_00896B1C('TurnStep', FC);
    F10 := R.dep_00896B1C('MaxTurnStep', F10);
    F14 := R.dep_00896B1C('Scale', F14);
    F18 := R.dep_00896B1C('CircularAngle', F18);
    F1C := R.dep_00896B1C('MergePointsDistance', F1C);
    C := R.dep_00896A8C('RiverColor.Red', 0);
    G := R.dep_00896A8C('RiverColor.Green', 0);
    B := R.dep_00896A8C('RiverColor.Blue', 0);
    F20 := C + G shl 8 + B shl 16;
    F24.dep_00807180(R.dep_008959F8('DecalInfos'));
    if R.dep_008959F8('StartRiverColor') <> nil then begin
      C := R.dep_00896A8C('StartRiverColor.Red', 0);
      G := R.dep_00896A8C('StartRiverColor.Green', 0);
      B := R.dep_00896A8C('StartRiverColor.Blue', 0);
    F28 := C + G shl 8 + B shl 16;
      F2C.dep_00807180(R.dep_008959F8('StartDecalList'));
    end;
    if R.dep_008959F8('DeltaRiverColor') <> nil then begin
      C := R.dep_00896A8C('DeltaRiverColor.Red', 0);
      G := R.dep_00896A8C('DeltaRiverColor.Green', 0);
      B := R.dep_00896A8C('DeltaRiverColor.Blue', 0);
    F30 := C + G shl 8 + B shl 16;
      F34.dep_00807180(R.dep_008959F8('DeltaDecalList'));
    end;
    F38.dep_00577988(R.dep_008959F8('Bridges'));
  end;
end;

end.
