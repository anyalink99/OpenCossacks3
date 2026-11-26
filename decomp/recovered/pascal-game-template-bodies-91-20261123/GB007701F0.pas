unit GB007701F0;
interface
type
TS = set of 0..7;
TD00404544 = class(TObject)
  F4: Byte;
  F8: AnsiString;
  FC: TS;
  F10: AnsiString;
  F14: Integer;
  F18: Byte;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  F22: TS;
  constructor dep_00404544;
end;
TD00404544C = class of TD00404544;
TC005A2184 = class(TObject)
  class function dep_005A261C(S: AnsiString; var A: TS; var B: Byte): Boolean;
end;
TC005A2184C = class of TC005A2184;
TL = class(TObject)
  procedure dep_0089DD90(X: TObject);
end;
TV007701F0 = class(TObject)
  Pad0: array[0..635] of Byte;
  F280: TL;
  function dep_00770440(const S: AnsiString): TD00404544;
  procedure sub_007701F0(const A, B: AnsiString; P4: Byte; P5, P6: AnsiString; P7: Integer; P8: Byte);
end;
var dep_0076B148: TD00404544C; dep_005A2184: TC005A2184C;
function dep_0040C138(const S: AnsiString): AnsiString;
implementation
constructor TD00404544.dep_00404544; begin end;
class function TC005A2184.dep_005A261C(S: AnsiString; var A: TS; var B: Byte): Boolean; begin Result := False; end;
procedure TL.dep_0089DD90(X: TObject); begin end;
function TV007701F0.dep_00770440(const S: AnsiString): TD00404544; begin Result := nil; end;
function dep_0040C138(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TV007701F0.sub_007701F0(const A, B: AnsiString; P4: Byte; P5, P6: AnsiString; P7: Integer; P8: Byte);
var X: TD00404544; L1: Byte; L2, L3: TS; P4A: Byte absolute P4;
begin
  P6 := dep_0040C138(P6);
  if (P6 <> '') and (P4 <> 0) and (P5 <> '') then
    if dep_005A2184.dep_005A261C(B, L3, L1) and dep_005A2184.dep_005A261C(A, L2, L1) then begin
      X := dep_00770440(P5);
      if X = nil then begin
        X := dep_0076B148.dep_00404544;
        X.F1C := P5;
        F280.dep_0089DD90(X);
      end;
      X.F21 := P8;
      X.F8 := A;
      X.F4 := L1;
      X.FC := L2;
      X.F14 := P7;
      X.F18 := P4;
      X.F10 := P6;
      X.F22 := L3 - L2;
    end;
end;
end.
