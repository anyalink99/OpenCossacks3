unit GB005155D8;
interface
type
TR16 = record A, B, C, D: Integer; end;
TSet = set of 0..7;
TEnt = record S: TSet; B1, B2, B3: Byte; X: Integer; end;
TQ = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  B44, B45, F46: Byte;
end;
T18 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Boolean;
  function dep_005151E8: TQ;
end;
TP = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: TObject;
  F14: Boolean;
  F18: T18;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Double;
  F30: TSet;
  function dep_00516C9C(const V: TR16): Boolean;
  procedure dep_00516FC4;
end;
TFC = class(TObject)
  function dep_004CA428: TR16;
end;
T24 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  procedure dep_00517064(P: TP);
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TFC;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: T24;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Single;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: array[0..255] of TEnt;
  procedure dep_0051641C(I: Integer; X: Single);
  function sub_005155D8(P: TP): Boolean;
end;
implementation
function T18.dep_005151E8: TQ; begin Result := nil; end;
function TP.dep_00516C9C(const V: TR16): Boolean; begin Result := False; end;
procedure TP.dep_00516FC4; begin end;
function TFC.dep_004CA428: TR16; begin end;
procedure T24.dep_00517064(P: TP); begin end;
procedure TX.dep_0051641C(I: Integer; X: Single); begin end;
function TX.sub_005155D8(P: TP): Boolean;
var V: TR16;
begin
  Result := False;
  if (P <> nil) and not P.F14 then
  begin
    V := FC.dep_004CA428;
    if P.dep_00516C9C(V) or not P.F18.FC then
    begin
      F24.dep_00517064(P);
      P.F10 := Self;
      P.F14 := True;
      P.F28 := F44;
      if P.F18.dep_005151E8 <> nil then
        P.F30 := F54[P.F18.dep_005151E8.F46].S - [2];
      P.F20 := 0;
      P.dep_00516FC4;
      dep_0051641C(F24.FC - 1, 0);
      Result := True;
    end;
  end;
end;
end.
