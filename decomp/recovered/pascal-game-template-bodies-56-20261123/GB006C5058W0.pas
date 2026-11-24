unit GB006C5058W0;
interface
type
TW006C5058_0 = class;
TW006C5058_1 = class;
TW006C5058_2 = class;
TW006C5058_3 = class;
TW006C5058_5 = class;
TW006C5058_0 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: TW006C5058_3;
end;
TW006C5058_1 = class(TObject)
  F4: AnsiString;
end;
TW006C5058_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW006C5058_5;
end;
TW006C5058_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_004AA618(P0: Integer): Integer;
end;
TW006C5058_5 = class(TObject)
  function dep_00866D3C(P0: Integer): TW006C5058_1;
end;
TV006C5058 = class(TObject) procedure sub_006C5058(A: Integer; B: Integer; S0: Integer; S1: Integer; var S2: AnsiString); end;
function dep_00705944: Integer;
function dep_00706048(P0: Integer; P1: Integer): TW006C5058_0;
function dep_008647A0(P0: TObject): TW006C5058_2;
implementation
function TW006C5058_3.dep_004AA618(P0: Integer): Integer;
begin Result := 0; end;
function TW006C5058_5.dep_00866D3C(P0: Integer): TW006C5058_1;
begin Result := nil; end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_00706048(P0: Integer; P1: Integer): TW006C5058_0;
begin Result := nil; end;
function dep_008647A0(P0: TObject): TW006C5058_2;
begin Result := nil; end;
procedure TV006C5058.sub_006C5058(A: Integer; B: Integer; S0: Integer; S1: Integer; var S2: AnsiString);
var L0: TW006C5058_0; L1: TW006C5058_1;
begin
  L0 := dep_00706048(dep_00705944, S1);
  L1 := TW006C5058_1(L0);
  if (L0 <> nil) and (Pointer(dep_008647A0(L0)) <> nil) and (dep_008647A0(L0).F1C <> nil) and (L0.F2C <> nil) and (S0 >= 0) and (S0 < L0.F2C.F8) then begin
with TW006C5058_0(L0) do begin
L1 := dep_008647A0(L0).F1C.dep_00866D3C(F2C.dep_004AA618(S0));
end;
if L1 <> nil then begin
S2 := L1.F4;
end else begin
S2 := '';
end;
end else begin
S2 := '';
end;
end;
end.
