unit GB00827908;
interface
type
PInteger = ^Integer;
T4C = record A, B, C, D: Single; end;
TA3 = array[0..2] of Single;
TE8 = record X: array[0..7] of Byte; end;
TP64 = class Pad0: array[0..$110-5] of Byte; F110: Integer; end;
TP1 = class;
TCell = class Pad0: array[0..7] of Byte; FC: Integer; Pad1: array[0..23] of Byte; F28: Boolean; F29: Boolean; Pad2: array[0..9] of Byte; F34: Integer;
  procedure dep_008207F8(var R: T4C);
  procedure dep_00821460(P: TP1);
  procedure dep_00821254(P: TP1);
  procedure dep_0082121C(P: TP1);
  procedure dep_00821060(P: TP1); end;
TRow = array[0..65535] of TCell;
PRow = ^TRow;
TRows = array[0..65535] of PRow;
PRows = ^TRows;
TP1 = class Pad0: array[0..91] of Byte; F60: Byte; F61: Byte; F62: Byte; Pad1: array[0..0] of Byte; F64: TP64; Pad2: array[0..153] of Byte; F102: Boolean; end;
TV = class procedure dep_0089E0F0(B: Boolean); end;
TW = class procedure dep_004A95B4(B: Boolean); end;
TX = class procedure dep_00545D08; end;
TG = class Pad0: array[0..$30-5] of Byte; F30: Boolean;
  function dep_0085AAE4: Boolean; end;
T58 = class Pad0: array[0..$190-5] of Byte; F190: TG;
  procedure dep_0081EAA8(P: TP1; var A, B: Byte; var C: Integer; var D, E: Byte);
  procedure dep_0081EBA4(P: TP1; A, B: Byte; C: Integer; D, E: Byte); end;
T50 = class Pad0: array[0..$1A4-5] of Byte; F1A4: TV; F1A8: TW; end;
T5C = class Pad0: array[0..$50-5] of Byte; F50: T50; end;
TE = class;
TEv28 = procedure(P: TP1; E: TE) of object;
TE = class F4: TV; Pad2: array[0..$28-9] of Byte; F28: TEv28; end;
TS = class;
TEv178 = procedure(S: TS; P: TP1) of object;
TS = class Pad0: array[0..83] of Byte; F58: T58; F5C: T5C; Pad1: array[0..3] of Byte; F64: Boolean; Pad2: array[0..86] of Byte; FBC: PRows; Pad3: array[0..7] of Byte; FC8: Integer; FCC: Integer; FD0: Integer; FD4: Integer; Pad4: array[0..15] of Byte; FE8: TE8; Pad5: array[0..88] of Byte; F149: Byte; Pad6: array[0..2] of Byte; F14D: Byte; F14E: Byte; Pad7: array[0..0] of Byte; F150: Integer; Pad8: array[0..3] of Byte; F158: TV; F15C: TW; F160: Boolean; Pad9: array[0..22] of Byte; F178: TEv178; Pad10: array[0..35] of Byte; F1A4: TX; Pad11: array[0..27] of Byte; F1C4: TE; F1C8: TE; F1CC: TE; F1D0: Integer;
  function dep_00822048(A: Single): Integer;
  function dep_008220C4(A: Single): Integer;
  procedure dep_00826770(P: TP1);
  procedure dep_00825524(P: TP1);
  procedure dep_008254E8(P: TP1);
  procedure dep_00825228(P: TP1);
  procedure dep_008263A0(P: TP1; B: Boolean);
  procedure dep_008272E0(P: TP1; B: Boolean);
  procedure dep_00827814(P: TP1; B: Boolean);
  procedure dep_00826FA0(P: TP1);
  procedure dep_00827688(P: TP1);
  procedure dep_00825FE0(P: TP1);
  procedure dep_00826AD8(P: TP1);
  procedure dep_00826288(P: TP1; A: Integer; E: TE; B: Boolean);
  procedure dep_00826F88(P: TP1; E: TE);
  procedure sub_00827908(P1: TP1; P2: Integer; P3: Integer); end;
function dep_00828E3C(var R: TE8; var A, B: TA3): Integer;
function dep_00829120(var R: TE8; var B: Boolean; X1, X2, X3, X4: Single): Boolean;
var dep_008FCBE4: PInteger;
implementation
procedure TCell.dep_008207F8(var R: T4C); begin end;
procedure TCell.dep_00821460(P: TP1); begin end;
procedure TCell.dep_00821254(P: TP1); begin end;
procedure TCell.dep_0082121C(P: TP1); begin end;
procedure TCell.dep_00821060(P: TP1); begin end;
procedure TV.dep_0089E0F0(B: Boolean); begin end;
procedure TW.dep_004A95B4(B: Boolean); begin end;
procedure TX.dep_00545D08; begin end;
function TG.dep_0085AAE4: Boolean; begin Result := False; end;
procedure T58.dep_0081EAA8(P: TP1; var A, B: Byte; var C: Integer; var D, E: Byte); begin end;
procedure T58.dep_0081EBA4(P: TP1; A, B: Byte; C: Integer; D, E: Byte); begin end;
function TS.dep_00822048(A: Single): Integer; begin Result := 0; end;
function TS.dep_008220C4(A: Single): Integer; begin Result := 0; end;
procedure TS.dep_00826770(P: TP1); begin end;
procedure TS.dep_00825524(P: TP1); begin end;
procedure TS.dep_008254E8(P: TP1); begin end;
procedure TS.dep_00825228(P: TP1); begin end;
procedure TS.dep_008263A0(P: TP1; B: Boolean); begin end;
procedure TS.dep_008272E0(P: TP1; B: Boolean); begin end;
procedure TS.dep_00827814(P: TP1; B: Boolean); begin end;
procedure TS.dep_00826FA0(P: TP1); begin end;
procedure TS.dep_00827688(P: TP1); begin end;
procedure TS.dep_00825FE0(P: TP1); begin end;
procedure TS.dep_00826AD8(P: TP1); begin end;
procedure TS.dep_00826288(P: TP1; A: Integer; E: TE; B: Boolean); begin end;
procedure TS.dep_00826F88(P: TP1; E: TE); begin end;
function dep_00828E3C(var R: TE8; var A, B: TA3): Integer; begin Result := 0; end;
function dep_00829120(var R: TE8; var B: Boolean; X1, X2, X3, X4: Single): Boolean; begin Result := False; end;
procedure TS.sub_00827908(P1: TP1; P2: Integer; P3: Integer);
var PX: Integer absolute P1; L5: Boolean; J, I, L14: Integer; L15, L16, L17, L18: Byte; L1C: Integer; L1D, L1E: Byte; A30, A3C: TA3; R4C: T4C; Cell: TCell;
begin
if FBC = nil then Exit;
if (P1.F64.F110 = 1) and not F160 then begin dep_00826770(P1); Exit; end;
if F160 then Exit;
F5C.F50.F1A4 := F158; F5C.F50.F1A8 := F15C;
F1C4 := nil; F1CC := nil; F1D0 := 0; F1C8 := nil;
if not P1.F102 then begin
dep_00828E3C(FE8, A30, A3C);
FC8 := dep_00822048(A30[F14D]);
FCC := dep_008220C4(A30[F14E]);
FD0 := dep_00822048(A3C[F14D]);
FD4 := dep_008220C4(A3C[F14E]);
end;
L16 := P1.F62;
if F149 = 0 then P1.F62 := 1 else P1.F62 := 2;
L15 := P1.F61;
P1.F61 := 1;
Inc(F150);
if not F64 then begin
for I := FCC to FD4 do
for J := FC8 to FD0 do begin
Cell := FBC^[J]^[I];
if (Cell.FC > 0) and (Cell.F34 <> F150) then begin
Cell.F34 := F150;
if F149 = 1 then begin
Cell.dep_008207F8(R4C);
if dep_00829120(FE8, L5, R4C.A, R4C.C, R4C.B, R4C.D) then begin
Cell.F29 := True; Cell.F28 := L5; Cell.dep_00821460(P1);
end else Cell.F29 := False;
end else begin
Cell.F29 := True; Cell.F28 := F149 = 0; Cell.dep_00821460(P1);
end;
end;
end;
end else if P1.F60 = 2 then begin
for I := FCC to FD4 do
for J := FC8 to FD0 do begin
Cell := FBC^[J]^[I];
if (Cell.FC > 0) and (Cell.F34 <> F150) then begin
Cell.F34 := F150;
if F149 = 1 then begin
Cell.dep_008207F8(R4C);
if dep_00829120(FE8, L5, R4C.A, R4C.C, R4C.B, R4C.D) then begin
Cell.F29 := True; Cell.F28 := L5; Cell.dep_00821254(P1);
end else Cell.F29 := False;
end else begin
Cell.F29 := True; Cell.F28 := F149 = 0; Cell.dep_00821254(P1);
end;
end;
end;
dep_00825524(P1);
end else if P1.F102 then begin
for I := FCC to FD4 do
for J := FC8 to FD0 do begin
Cell := FBC^[J]^[I];
if (Cell.FC > 0) and (Cell.F34 <> F150) then begin
Cell.F34 := F150;
if F149 = 1 then begin
Cell.dep_008207F8(R4C);
if dep_00829120(FE8, L5, R4C.A, R4C.C, R4C.B, R4C.D) then begin
Cell.F29 := True; Cell.F28 := L5; Cell.dep_0082121C(P1);
end else Cell.F29 := False;
end else begin
Cell.F29 := True; Cell.F28 := F149 = 0; Cell.dep_0082121C(P1);
end;
end;
end;
dep_008254E8(P1);
end else begin
for I := FCC to FD4 do
for J := FC8 to FD0 do begin
Cell := FBC^[J]^[I];
if (Cell.FC > 0) and (Cell.F34 <> F150) then begin
Cell.F34 := F150;
if F149 = 1 then begin
Cell.dep_008207F8(R4C);
if dep_00829120(FE8, L5, R4C.A, R4C.C, R4C.B, R4C.D) then begin
Cell.F29 := True; Cell.F28 := L5; Cell.dep_00821060(P1);
end else Cell.F29 := False;
end else begin
Cell.F29 := True; Cell.F28 := F149 = 0; Cell.dep_00821060(P1);
end;
end;
end;
dep_00825228(P1);
end;
if not P1.F102 then begin
dep_008263A0(P1, F58.F190.F30 and F58.F190.dep_0085AAE4);
F58.dep_0081EAA8(P1, L17, L18, L1C, L1D, L1E);
dep_00826FA0(P1);
F58.dep_0081EBA4(TP1(Integer(P1) * 1), L17, L18, L1C, L1D, L1E);
dep_008272E0(P1, F58.F190.F30 and F58.F190.dep_0085AAE4);
F58.dep_0081EAA8(P1, L17, L18, L1C, L1D, L1E);
dep_00827688(P1);
dep_00825FE0(P1);
if F1C4 <> nil then begin L14 := F150; F1C4.F28(TP1(Integer(P1) * 1), F1C4); F1C4.F4.dep_0089E0F0(False); end;
if F1CC <> nil then begin
F58.dep_0081EBA4(TP1(Integer(P1) * 1), L17, L18, L1C, L1D, L1E);
dep_00826288(TP1(Integer(P1) + 0), F1D0, F1CC, F58.F190.F30 and F58.F190.dep_0085AAE4);
F58.dep_0081EAA8(P1, L17, L18, L1C, L1D, L1E);
end;
if F1C8 <> nil then dep_00826F88(TP1(Integer(P1) * 1), F1C8);
if dep_008FCBE4^ > 0 then dep_00826AD8(P1);
if F1C4 <> nil then F150 := L14;
F58.dep_0081EBA4(TP1(Integer(P1) * 1), L17, L18, L1C, L1D, L1E);
end else begin
F58.dep_0081EAA8(P1, L17, L18, L1C, L1D, L1E);
dep_008263A0(P1, F58.F190.F30 and F58.F190.dep_0085AAE4);
dep_00826FA0(P1);
dep_008272E0(P1, F58.F190.F30 and F58.F190.dep_0085AAE4);
dep_00827688(P1);
F1A4.dep_00545D08;
if F1C4 <> nil then F1C4.F4.dep_0089E0F0(False);
if F1CC <> nil then F1CC.F4.dep_0089E0F0(False);
if F1C8 <> nil then F1C8.F4.dep_0089E0F0(False);
F58.dep_0081EBA4(TP1(Integer(P1) * 1), L17, L18, L1C, L1D, L1E);
end;
dep_00827814(P1, F58.F190.F30 and F58.F190.dep_0085AAE4);
F158.dep_0089E0F0(False);
F15C.dep_004A95B4(False);
F5C.F50.F1A4 := nil; F5C.F50.F1A8 := nil;
if Assigned(F178) then F178(Self, P1);
P1.F61 := L15; P1.F62 := L16;
end;
end.
