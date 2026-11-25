unit GB0072B110;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_008959F8(const Name: AnsiString): TN;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(A: TN);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TC44 = class(TObject)
  procedure dep_00729D80(const S: AnsiString);
end;
TC48 = class(TObject)
  procedure dep_0072A2D8(const S: AnsiString);
end;
TC4C = class(TObject)
  procedure dep_0072A5E8(const S: AnsiString);
end;
TC50 = class(TObject)
  procedure dep_005E044C(const S: AnsiString);
end;
TC54 = class(TObject)
  procedure dep_0072AA14(const S: AnsiString);
end;
TRGB = record R, G, B: Integer; end;
PRGB = ^TRGB;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Single;
  F30: Single;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: TC44;
  F48: TC48;
  F4C: TC4C;
  F50: TC50;
  F54: TC54;
  Pad0: array[0..$78-$58-1] of Byte;
  F78: TRGB;
  F84: TRGB;
  F90: AnsiString;
  procedure dep_0072ADC4;
  procedure sub_0072B110(A: TN);
end;
var dep_00894E68: TD008986C0C;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(A: TN); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TC44.dep_00729D80(const S: AnsiString); begin end;
procedure TC48.dep_0072A2D8(const S: AnsiString); begin end;
procedure TC4C.dep_0072A5E8(const S: AnsiString); begin end;
procedure TC50.dep_005E044C(const S: AnsiString); begin end;
procedure TC54.dep_0072AA14(const S: AnsiString); begin end;
procedure TX.dep_0072ADC4; begin end;
procedure TX.sub_0072B110(A: TN);
var R, G, B: Integer; P1, P2: PRGB; D: TD008986C0;
begin
  if A <> nil then begin
    D := dep_00894E68.dep_008986C0;
    D.dep_0089917C(A);
    A := D.dep_008990A4(0);
    if A <> nil then begin
      F8 := A.dep_00896BAC('VariationsFileName', F8);
      FC := A.dep_00896BAC('DonjonsFileName', FC);
      F10 := A.dep_00896BAC('PatternsFileName', F10);
      F14 := A.dep_00896BAC('SchemesFileName', F14);
      F18 := A.dep_00896BAC('CastleTypesFileName', F18);
      F1C := A.dep_00896A8C('WallSouth', F1C);
      F20 := A.dep_00896A8C('WallNorth', F20);
      F24 := A.dep_00896A8C('WallWest', F24);
      F28 := A.dep_00896A8C('WallEast', F28);
      F2C := A.dep_00896B1C('WallPercent', F2C);
      F30 := A.dep_00896B1C('SchemeScale', F30);
      F34 := A.dep_00896A8C('WallMaskRadius', F34);
      F38 := A.dep_00896A8C('GatesMaskRadius', F38);
      R := A.dep_00896A8C('FillColor.Red', 0);
      G := A.dep_00896A8C('FillColor.Green', 0);
      B := A.dep_00896A8C('FillColor.Blue', 0);
      F3C := R + G shl 8 + B shl 16;
      R := A.dep_00896A8C('PatternColor.Red', 0);
      G := A.dep_00896A8C('PatternColor.Green', 0);
      B := A.dep_00896A8C('PatternColor.Blue', 0);
      F40 := R + G shl 8 + B shl 16;
      A.dep_008959F8('Patterns');
      P1 := @F78;
      P1^.R := A.dep_00896A8C('RoadPointsColor.Red', P1^.R);
      P1^.G := A.dep_00896A8C('RoadPointsColor.Green', P1^.G);
      P1^.B := A.dep_00896A8C('RoadPointsColor.Blue', P1^.B);
      P2 := @F84;
      P2^.R := A.dep_00896A8C('RoadConnectionsColor.Red', P2^.R);
      P2^.G := A.dep_00896A8C('RoadConnectionsColor.Green', P2^.G);
      P2^.B := A.dep_00896A8C('RoadConnectionsColor.Blue', P2^.B);
      F90 := A.dep_00896BAC('RoadDecalSetName', F90);
      F44.dep_00729D80(F8);
      F48.dep_0072A2D8(FC);
      F4C.dep_0072A5E8(F10);
      F50.dep_005E044C(F14);
      F54.dep_0072AA14(F18);
    end;
    D.Free;
    dep_0072ADC4;
  end;
end;
end.
