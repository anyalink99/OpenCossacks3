//6C5EA4 168 _Unit396.sub_006C5EA4 sub_006C5EA4
unit GB006C5EA4;
interface
type
TE = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Double;
  F18: Double;
  Pad1: array[0..$28-$20-1] of Byte;
  F28: Double;
  F30: Boolean;
  F31: Boolean;
  Pad2: array[0..$34-$32-1] of Byte;
  F34: AnsiString;
  F38: Boolean;
  procedure dep_00860D14(const S: AnsiString);
end;
T18 = class(TObject)
  function dep_00860358(const S: AnsiString): TE;
  function dep_00860340: TE;
end;
TT = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: AnsiString;
  Pad1: array[0..$18-$C-1] of Byte;
  F18: T18;
end;
TD = class(TObject)
  function dep_008611B8(const S: AnsiString): TT;
  function dep_008610E0: TT;
end;
TR = class(TObject) end;
function dep_00705944: TR;
function dep_00705DCC(R: TR): TD;
procedure sub_006C5EA4(R1, R2, R3: Integer; P1: Boolean; const P2: AnsiString; P3, P4: Boolean;
  P5, P6, P7: Single; const P8, P9: AnsiString);
implementation
procedure TE.dep_00860D14(const S: AnsiString); begin end;
function T18.dep_00860358(const S: AnsiString): TE; begin Result := nil; end;
function T18.dep_00860340: TE; begin Result := nil; end;
function TD.dep_008611B8(const S: AnsiString): TT; begin Result := nil; end;
function TD.dep_008610E0: TT; begin Result := nil; end;
function dep_00705944: TR; begin Result := nil; end;
function dep_00705DCC(R: TR): TD; begin Result := nil; end;
procedure sub_006C5EA4(R1, R2, R3: Integer; P1: Boolean; const P2: AnsiString; P3, P4: Boolean;
  P5, P6, P7: Single; const P8, P9: AnsiString);
var T: TT; E: TE;
begin
  if dep_00705DCC(dep_00705944) <> nil then
  begin
    T := dep_00705DCC(dep_00705944).dep_008611B8(P9);
    if T = nil then
    begin
      T := dep_00705DCC(dep_00705944).dep_008610E0;
      T.F8 := P9;
    end;
    E := T.F18.dep_00860358(P8);
    if E = nil then
    begin
      E := T.F18.dep_00860340;
      E.dep_00860D14(P8);
    end;
    E.F10 := P7;
    E.F18 := P6;
    E.F28 := P5;
    E.F30 := P4;
    E.F31 := P3;
    E.F34 := P2;
    E.F38 := P1;
  end;
end;
end.
