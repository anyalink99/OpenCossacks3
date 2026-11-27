unit GB005D784C;
interface
type
TV3 = record X, Y, Z: Single; end;
TCb = procedure(X, Y: Single; var Z: Single) of object;
T18 = class(TObject)
  Pd: array[0..$C0-5] of Byte; FC0: TCb;
  procedure dep_005D8454(X, Y: Single; var Z: Single);
end;
T44 = class(TObject) Pd: array[0..$1C-5] of Byte; F1C, F20, F24: Single; end;
T164 = class(TObject) Pd: array[0..$44-5] of Byte; F44: T44; end;
TI14 = class(TObject) Pd: array[0..$48-5] of Byte; F48, F4C, F50: Single; Pd2: array[0..$164-$54-1] of Byte; F164: T164; end;
TItem = class(TObject) Pd: array[0..$10-5] of Byte; F10: Single; F14: TI14; end;
T5C = class(TObject) Pd: Integer; F8: Integer;
  function dep_004A9D98(I: Integer): TV3; end;
T58 = class(TObject)
  procedure dep_004A96C4;
  procedure dep_004A9D04(A, B, C: Single);
  procedure dep_0084757C(var P: T5C);
end;
TGL = class(TObject)
  Pd: array[0..$8C-5] of Byte; S: set of 0..31;
  procedure dep_0088F148(B: Byte);
  procedure dep_0088F0F0(B: Byte);
end;
TP = class(TObject) Pd: array[0..$64-5] of Byte; F64: TGL; Pd2: array[0..$102-$68-1] of Byte; F102: Boolean; end;
TX = class(TObject)
  Pd: array[0..$18-5] of Byte; F18: T18; F1C: Boolean; Pd1: array[0..2] of Byte;
  F20: array[0..3] of Single; F30: array[0..3] of Single; F40, F44, F48, F4C: Single; F50: Boolean; Pd3: array[0..2] of Byte;
  F54: Single; F58: T58; F5C: T5C;
  function dep_00425DDC: Integer;
  function dep_005D7838(I: Integer): TItem;
  procedure sub_005D7AA8(P: TP);
end;
function dep_004A6A5C(X: Single): Integer;
function dep_004A2B6C(A, B, T: Single): Single;
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
implementation
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure T18.dep_005D8454(X, Y: Single; var Z: Single); begin end;
function T5C.dep_004A9D98(I: Integer): TV3; begin end;
procedure T58.dep_004A96C4; begin end;
procedure T58.dep_004A9D04(A, B, C: Single); begin end;
procedure T58.dep_0084757C(var P: T5C); begin end;
procedure TGL.dep_0088F148(B: Byte); begin end;
procedure TGL.dep_0088F0F0(B: Byte); begin end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_005D7838(I: Integer): TItem; begin Result := nil; end;
procedure TX.sub_005D7AA8(P: TP);
var M: TCb;
  procedure sub_005D784C(N: Integer; CX, CY, R, A0, A1: Single);
  var K: Integer; A, H: Single;
  begin
    dep_004AFC6C(5);
    for K := 0 to N do begin
      A := dep_004A2B6C(A0, A1, K / N);
      if F1C then begin M(Cos(A) * R + CX, Sin(A) * R + CY, H); H := H + F44; end else H := F44;
      dep_004AFCA4(@F30);
      dep_004AFE94(Cos(A) * R + CX, H, Sin(A) * R + CY);
      dep_004AFCA4(@F20);
      dep_004AFE94(Cos(A) * (R - F40) + CX, H, Sin(A) * (R - F40) + CY);
    end;
    for K := 0 to N do begin
      A := dep_004A2B6C(A0, A1, K / N);
      if F1C then begin M(Cos(A) * R + CX, Sin(A) * R + CY, H); H := H + F44; end else H := F44;
      dep_004AFCA4(@F30);
      dep_004AFE94(Cos(A) * R + CX, H, Sin(A) * R + CY);
      dep_004AFCA4(@F20);
      dep_004AFE94(Cos(A) * (R + F40) + CX, H, Sin(A) * (R + F40) + CY);
    end;
    dep_004AFCD4;
  end;
var I: Integer; CX, CY, H, R, A0, A1, A: Single; N: Integer; B39, B3A, B3B: Boolean; K, Cnt, J: Integer;
begin
if P.F102 then Exit;
if Assigned(F18.FC0) then M := F18.FC0 else M := F18.dep_005D8454;
F58.dep_004A96C4;
for I := dep_00425DDC - 1 downto 0 do
 if dep_005D7838(I).F14.F164 <> nil then
  F58.dep_004A9D04(dep_005D7838(I).F14.F164.F44.F1C, dep_005D7838(I).F14.F164.F44.F24, dep_005D7838(I).F10)
 else
  F58.dep_004A9D04(dep_005D7838(I).F14.F48, dep_005D7838(I).F14.F50, dep_005D7838(I).F10);
F58.dep_0084757C(F5C);
B39 := 5 in P.F64.S;
B3A := 20 in P.F64.S;
B3B := 8 in P.F64.S;
case Integer(P) of 0: ; end;
P.F64.dep_0088F148(5);
P.F64.dep_0088F148(20);
P.F64.dep_0088F148(8);
for I := 0 to F5C.F8 div 2 - 1 do begin
 CX := F5C.dep_004A9D98(I * 2 * 1).X;
 CY := F5C.dep_004A9D98(I * 2 * 1).Y;
 R := F5C.dep_004A9D98(I * 2 * 1).Z;
 A0 := F5C.dep_004A9D98(I * 2 + 1).X;
 A1 := F5C.dep_004A9D98(I * 2 + 1).Y;
 if A0 > A1 then A0 := A0 - 2 * Pi;
 if not F50 then begin
  N := dep_004A6A5C((A1 - A0) / F54 + 1);
  dep_004AFC6C(5);
  for K := 0 to N do begin
   A := dep_004A2B6C(A0, A1, K / N);
   if F1C then begin M(Cos(A) * R + CX, Sin(A) * R + CY, H); H := H + F44; end else H := F44;
   dep_004AFCA4(@F30);
   dep_004AFE94(Cos(A) * R + CX, H, Sin(A) * R + CY);
   dep_004AFCA4(@F20);
   dep_004AFE94(Cos(A) * (R - F40) + CX, H, Sin(A) * (R - F40) + CY);
  end;
  dep_004AFCD4;
  dep_004AFC6C(5);
  for K := 0 to N do begin
   A := dep_004A2B6C(A0, A1, K / N);
   if F1C then begin M(Cos(A) * R + CX, Sin(A) * R + CY, H); H := H + F44; end else H := F44;
   dep_004AFCA4(@F30);
   dep_004AFE94(Cos(A) * R + CX, H, Sin(A) * R + CY);
   dep_004AFCA4(@F20);
   dep_004AFE94(Cos(A) * (R + F40) + CX, H, Sin(A) * (R + F40) + CY);
  end;
  dep_004AFCD4;
  N := dep_004A6A5C(Pi / F54 + 1);
  dep_004AFC6C(6);
  if F1C then begin M(Cos(A1) * R + CX, Sin(A1) * R + CY, H); H := H + F44; end else H := F44;
  dep_004AFCA4(@F30);
  dep_004AFE94(Cos(A1) * R + CX, H, Sin(A1) * R + CY);
  for K := 0 to N do begin
   A := dep_004A2B6C(A1, Pi + A1, K / N);
   dep_004AFCA4(@F20);
   dep_004AFE94(Cos(A1) * R + CX + Cos(A) * F40, H, Sin(A1) * R + CY + Sin(A) * F40);
  end;
  dep_004AFCD4;
  dep_004AFC6C(6);
  if F1C then begin M(Cos(A0) * R + CX, Sin(A0) * R + CY, H); H := H + F44; end else H := F44;
  dep_004AFCA4(@F30);
  dep_004AFE94(Cos(A0) * R + CX, H, Sin(A0) * R + CY);
  for K := 0 to N do begin
   A := dep_004A2B6C(A0 - Pi, Pi + A0, K / N);
   dep_004AFCA4(@F20);
   dep_004AFE94(Cos(A0) * R + CX + Cos(A) * F40, H, Sin(A0) * R + CY + Sin(A) * F40);
  end;
  dep_004AFCD4;
 end else begin
  Cnt := dep_004A6A5C((A1 - A0) / ((F48 + F4C) / R));
  A := A0;
  for K := 0 to Cnt - 1 do begin
   sub_005D784C(dep_004A6A5C(F48 / R / F54), CX, CY, R, A, F48 / R + A);
   A := (F48 + F4C) / R + A;
  end;
 end;
end;
if B39 then P.F64.dep_0088F0F0(5);
if B3A then P.F64.dep_0088F0F0(20);
if B3B then P.F64.dep_0088F0F0(8);
end;
end.
