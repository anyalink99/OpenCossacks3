unit GB00859EB4I0;
interface
type
TV00859EB4 = class;
TW00859EB4_1 = class;
TW00859EB4_2 = class;
TW00859EB4_3 = class;
TW00859EB4_4 = class;
TW00859EB4_5 = class;
TV00859EB4 = class(TObject)
  F4: TW00859EB4_1;
  Pad0: array[0..7] of Byte;
  F10: Byte;
  F11: Byte;
  Pad1: array[0..1] of Byte;
  F14: TW00859EB4_5;
  Pad2: array[0..27] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  procedure sub_00859EB4(A: TW00859EB4_4; B: TW00859EB4_2);
end;
TW00859EB4_1 = class(TObject)
  function dep_004C0F3C(P0: Integer): Integer;
  procedure dep_004C10C4(P0: Integer; var P1);
  procedure dep_004C10DC(P0: Integer; var P1);
  procedure dep_004C1094(P0: Integer; P1: Integer);
  procedure dep_004C1080(P0: Integer; P1: Single);
  procedure dep_004C0F78(P0: Integer; P1: Integer; var P2);
end;
TW00859EB4_2 = class(TObject)
  F4: Integer;
  Pad0: array[0..11] of Byte;
  F14: Integer;
  Pad1: array[0..11] of Byte;
  F24: Integer;
  Pad2: array[0..59] of Byte;
  F64: Boolean;
  F65: Byte;
  F66: Boolean;
  Pad3: array[0..0] of Byte;
  F68: Integer;
  F6C: Integer;
  F70: Single;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
end;
TW00859EB4_3 = class(TObject)
  Pad0: array[0..135] of Byte;
  F8C: Byte;
end;
TW00859EB4_4 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW00859EB4_3;
end;
TW00859EB4_5 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): Integer;
end;
var dep_008FAC28: Integer;
var dep_008FAC2C: Integer;
var dep_008FAC30: Integer;
var dep_008FAC34: Integer;
var dep_008FAC38: Integer;
var dep_008FAC40: Integer;
var dep_008FAC3C: Integer;
var dep_008FAC44: Integer;
var dep_008FAC48: Integer;
var dep_008FAC4C: Integer;
var dep_008FAC50: Integer;
procedure dep_00859264(P0: Integer; P1: TObject);
implementation
function TW00859EB4_1.dep_004C0F3C(P0: Integer): Integer;
begin Result := 0; end;
procedure TW00859EB4_1.dep_004C10C4(P0: Integer; var P1);
begin end;
procedure TW00859EB4_1.dep_004C10DC(P0: Integer; var P1);
begin end;
procedure TW00859EB4_1.dep_004C1094(P0: Integer; P1: Integer);
begin end;
procedure TW00859EB4_1.dep_004C1080(P0: Integer; P1: Single);
begin end;
procedure TW00859EB4_1.dep_004C0F78(P0: Integer; P1: Integer; var P2);
begin end;
function TW00859EB4_5.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00859264(P0: Integer; P1: TObject);
begin end;
procedure TV00859EB4.sub_00859EB4(A: TW00859EB4_4; B: TW00859EB4_2);
var I1: Integer;
begin
  if (F10 and 1) <> 0 then begin
if F34 = -1 then begin
F34 := F4.dep_004C0F3C(dep_008FAC28);
end;
if F34 >= 0 then begin
F4.dep_004C10C4(F34, B.F4);
end;
end;
  if (F10 and 2) <> 0 then begin
if F38 = -1 then begin
F38 := F4.dep_004C0F3C(dep_008FAC2C);
end;
if F38 >= 0 then begin
F4.dep_004C10C4(F38, B.F14);
end;
end;
  if (F10 and 4) <> 0 then begin
if F3C = -1 then begin
F3C := F4.dep_004C0F3C(dep_008FAC30);
end;
if F3C >= 0 then begin
F4.dep_004C10DC(F3C, B.F24);
end;
end;
  if (F10 and 8) <> 0 then begin
if F40 = -1 then begin
F40 := F4.dep_004C0F3C(dep_008FAC34);
end;
if F40 >= 0 then begin
if (B.F64) and ((A.F64.F8C and 128) <> 0) then begin
F4.dep_004C1094(F40, (B.F65 + 1));
end else begin
F4.dep_004C1094(F40, 0);
end;
end;
end;
  if (F10 and 16) <> 0 then begin
if F44 = -1 then begin
F44 := F4.dep_004C0F3C(dep_008FAC38);
end;
if F44 >= 0 then begin
if B.F66 then begin
F4.dep_004C1094(F44, 1);
end else begin
F4.dep_004C1094(F44, 0);
end;
end;
end;
  if (F10 and 64) <> 0 then begin
if F48 = -1 then begin
F48 := F4.dep_004C0F3C(dep_008FAC40);
end;
if F48 >= 0 then begin
F4.dep_004C1094(F48, B.F6C);
end;
end;
  if (F10 and 32) <> 0 then begin
if F4C = -1 then begin
F4C := F4.dep_004C0F3C(dep_008FAC3C);
end;
if F4C >= 0 then begin
F4.dep_004C1094(F4C, B.F68);
end;
end;
  if (F10 and 128) <> 0 then begin
if F50 = -1 then begin
F50 := F4.dep_004C0F3C(dep_008FAC44);
end;
if F50 >= 0 then begin
F4.dep_004C1080(F50, B.F70);
end;
end;
  if (F11 and 1) <> 0 then begin
if F54 = -1 then begin
F54 := F4.dep_004C0F3C(dep_008FAC48);
end;
if F54 >= 0 then begin
F4.dep_004C1094(F54, B.F74);
end;
end;
  if (F11 and 2) <> 0 then begin
if F58 = -1 then begin
F58 := F4.dep_004C0F3C(dep_008FAC4C);
end;
if F58 >= 0 then begin
F4.dep_004C1094(F58, B.F78);
end;
end;
  if (F11 and 4) <> 0 then begin
if F5C = -1 then begin
F5C := F4.dep_004C0F3C(dep_008FAC50);
end;
if F5C >= 0 then begin
F4.dep_004C0F78(F5C, 6, B.F7C);
end;
end;
  for I1 := 0 to ((F14.FC) - 1) do begin
dep_00859264(F14.dep_0089DF30(I1), A);
end;
end;
end.
