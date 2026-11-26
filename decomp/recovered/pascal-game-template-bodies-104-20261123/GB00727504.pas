unit GB00727504;
interface
type
TSArr = array of Single;
TSArr2 = array of TSArr;
TBArr = array of Byte;
TBArr2 = array of TBArr;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$30-$10-1] of Byte;
  F30: Boolean;
  Pad2: array[0..$54-$31-1] of Byte;
  F54, F58, F5C: Single;
end;
TL1C = class(TObject)
  function dep_00425DDC: Integer;
end;
T34 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TL1C;
  function dep_0074A008(I: Integer): TItem;
end;
T168 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
end;
T10 = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: T168;
end;
TDef = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC, F10: Integer;
  F14, F18, F1C, F20, F24, F28, F2C: Single;
  F30: Integer;
  F34, F38: Single;
  F3C: Integer;
end;
TF10 = class(TObject)
  function dep_00729A74(const S: AnsiString): TDef;
end;
TF20 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TF10;
end;
TFB4 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TF20;
end;
T5C = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: TFB4;
end;
TQ = class(TObject)
  function dep_0082EDCC(I, J: Integer): Single;
  procedure dep_0082EE04(I, J: Integer; V: Single);
end;
TE8 = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: Single;
end;
TV = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TQ;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4, FD8: Integer;
  Pad2: array[0..$E8-$DC-1] of Byte;
  FE8: TE8;
  function dep_0080FFE0(X, Z: Single): Single;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
  Pad1: array[0..$2C-$14-1] of Byte;
  F2C: Boolean;
  Pad2: array[0..$5C-$2D-1] of Byte;
  F5C: T5C;
  Pad3: array[0..$9C-$60-1] of Byte;
  F9C: TSArr2;
  Pad4: array[0..$B0-$A0-1] of Byte;
  FB0: TBArr2;
  function dep_0071D89C: TV;
  procedure dep_00726AE8(X, Y: Integer; C: Integer; D: Single);
  procedure dep_00726D2C(A, B, C, D: Single);
  procedure dep_00726FF8(X, Y: Integer; A, B: Single);
  procedure dep_007272C4(B: Boolean; X, Y, Z: Single);
  procedure sub_00727504;
end;
function dep_008CE498(const S: AnsiString): AnsiString;
function dep_00439FEC(X: Extended): Integer;
function dep_004A6A5C(X: Single): Integer;
function dep_004A6B30(X, Lo, Hi: Single): Boolean;
function dep_004A6C14(A, B: Extended): Extended;
function dep_004A6BA4(A, B: Extended): Extended;
function dep_00406B7C(P: Pointer): Integer;
implementation
function TL1C.dep_00425DDC: Integer; begin Result := 0; end;
function T34.dep_0074A008(I: Integer): TItem; begin Result := nil; end;
function TF10.dep_00729A74(const S: AnsiString): TDef; begin Result := nil; end;
function TQ.dep_0082EDCC(I, J: Integer): Single; begin Result := 0; end;
procedure TQ.dep_0082EE04(I, J: Integer; V: Single); begin end;
function TV.dep_0080FFE0(X, Z: Single): Single; begin Result := 0; end;
function TX.dep_0071D89C: TV; begin Result := nil; end;
procedure TX.dep_00726AE8(X, Y: Integer; C: Integer; D: Single); begin end;
procedure TX.dep_00726D2C(A, B, C, D: Single); begin end;
procedure TX.dep_00726FF8(X, Y: Integer; A, B: Single); begin end;
procedure TX.dep_007272C4(B: Boolean; X, Y, Z: Single); begin end;
function dep_008CE498(const S: AnsiString): AnsiString; begin end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004A6B30(X, Lo, Hi: Single): Boolean; begin Result := False; end;
function dep_004A6C14(A, B: Extended): Extended; begin Result := 0; end;
function dep_004A6BA4(A, B: Extended): Extended; begin Result := 0; end;
function dep_00406B7C(P: Pointer): Integer; begin Result := 0; end;
procedure TX.sub_00727504;
var L4, L8, LC, L10, L14, L18: Integer; L1C, L20, L24, L28, L2C, L30: Single; L34: AnsiString; L38: TDef; L3C: T168; I, K, M: Integer;
begin

dep_008CE498('Smoothing castle terrain');
if F10.F168.F34 <> nil then begin
L10 := dep_0071D89C.FD4;
L14 := dep_0071D89C.FD8;
if F2C then LC := dep_00439FEC(dep_0071D89C.FE8.F118) else LC := 0;
L34 := '';
L38 := nil;
L3C := F10.F168;
for I := 0 to L3C.F34.F1C.dep_00425DDC - 1 do begin
if not L3C.F34.dep_0074A008(I).F30 then begin
if L34 <> L3C.F34.dep_0074A008(I).FC then begin
  L38 := F5C.FB4.F20.F10.dep_00729A74(L3C.F34.dep_0074A008(I).FC);
  if L38 <> nil then L34 := L38.F8;
end;
if L38 <> nil then begin
L20 := L3C.F34.dep_0074A008(I).F58;
L24 := dep_0071D89C.dep_0080FFE0(L3C.F34.dep_0074A008(I).F54, -L3C.F34.dep_0074A008(I).F5C);
if (L20 + L38.F14 > L24) or (L20 + L38.F18 < L24) then begin
L4 := dep_004A6A5C(L3C.F34.dep_0074A008(I).F54);
L8 := dep_004A6A5C(L3C.F34.dep_0074A008(I).F5C);
L4 := L4 + L10 div 2;
L8 := -L8 + L14 div 2;
for L18 := 0 to 0 do for K := 0 to 0 do
if dep_004A6B30(L4 + L18, 0, dep_0071D89C.FD4) and dep_004A6B30(L8 + K, 0, dep_0071D89C.FD8) then ;
end; end;
end else begin
L4 := dep_00439FEC(L3C.F34.dep_0074A008(I).F54 + L10 div 2);
L8 := dep_00439FEC(L14 div 2 - L3C.F34.dep_0074A008(I).F5C);
for L18 := 0 to 1 do for K := 0 to 1 do
if dep_004A6B30(L4 + L18, 0, dep_0071D89C.FD4) and dep_004A6B30(L8 + K, 0, dep_0071D89C.FD8) then FB0[LC + L4 + L18][LC + L8 + K] := 0;
end;
end;
with F10.F168 do
for I := 0 to F34.F1C.dep_00425DDC - 1 do
if not F34.dep_0074A008(I).F30 then begin
if L34 <> F34.dep_0074A008(I).FC then begin
  L38 := F5C.FB4.F20.F10.dep_00729A74(F34.dep_0074A008(I).FC);
  if L38 <> nil then L34 := L38.F8;
end;
if L38 <> nil then begin
L20 := F34.dep_0074A008(I).F58;
L24 := dep_0071D89C.dep_0080FFE0(F34.dep_0074A008(I).F54, -F34.dep_0074A008(I).F5C);
if (L20 + L38.F14 > L24) or (L20 + L38.F18 < L24) then begin
L1C := dep_004A6BA4(dep_004A6C14(L24, L20 + L38.F14), L20 + L38.F18);
L4 := dep_004A6A5C(F34.dep_0074A008(I).F54);
L8 := dep_004A6A5C(F34.dep_0074A008(I).F5C);
L4 := L4 + L10 div 2;
L8 := -L8 + L14 div 2;
if dep_004A6B30(L4, 0, dep_0071D89C.FD4) and dep_004A6B30(L8, 0, dep_0071D89C.FD8) then begin
L30 := Abs(dep_0071D89C.FC8.dep_0082EDCC(L4, L8) - L1C);
L28 := L30 * L38.F2C;
dep_0071D89C.FC8.dep_0082EE04(L4, L8, L1C);
with F34.dep_0074A008(I) do begin L2C := L30 * L38.F24; dep_00726D2C(F54, F5C, L2C, F58); end;
L4 := dep_004A6A5C(F34.dep_0074A008(I).F54);
L8 := dep_004A6A5C(F34.dep_0074A008(I).F5C);
dep_00726AE8(L4, L8, L38.F30, L28);
end; end; end; end;
for I := 0 to dep_00406B7C(Pointer(F9C)) - 1 do for M := 0 to dep_00406B7C(Pointer(F9C[0])) - 1 do F9C[I][M] := 3.4e38;
with F10.F168 do
for I := 0 to F34.F1C.dep_00425DDC - 1 do
if not F34.dep_0074A008(I).F30 then begin
if L34 <> F34.dep_0074A008(I).FC then begin
  L38 := F5C.FB4.F20.F10.dep_00729A74(F34.dep_0074A008(I).FC);
  if L38 <> nil then L34 := L38.F8;
end;
if L38 <> nil then begin
L4 := dep_004A6A5C(F34.dep_0074A008(I).F54);
L8 := dep_004A6A5C(F34.dep_0074A008(I).F5C);
L4 := L4 + L10 div 2;
L8 := -L8 + L14 div 2;
if dep_004A6B30(L4, 0, dep_0071D89C.FD4) and dep_004A6B30(L8, 0, dep_0071D89C.FD8) then
with F34.dep_0074A008(I) do dep_00726FF8(dep_004A6A5C(F54), dep_004A6A5C(F5C), L38.F20, F58);
end; end;
with F10.F168 do begin
for I := 0 to F34.F1C.dep_00425DDC - 1 do
if not F34.dep_0074A008(I).F30 then begin
if L34 <> F34.dep_0074A008(I).FC then begin
  L38 := F5C.FB4.F20.F10.dep_00729A74(F34.dep_0074A008(I).FC);
  if L38 <> nil then L34 := L38.F8;
end;
if L38 <> nil then begin
L4 := dep_004A6A5C(F34.dep_0074A008(I).F54);
L8 := dep_004A6A5C(F34.dep_0074A008(I).F5C);
L4 := L4 + L10 div 2;
L8 := L8 + L14 div 2;
if dep_004A6B30(L4, 0, dep_0071D89C.FD4) and dep_004A6B30(L8, 0, dep_0071D89C.FD8) then
with F34.dep_0074A008(I) do dep_007272C4(False, F54, F5C, L38.F34);
end; end;
for I := 0 to F34.F1C.dep_00425DDC - 1 do
if not F34.dep_0074A008(I).F30 then begin
if L34 <> F34.dep_0074A008(I).FC then begin
  L38 := F5C.FB4.F20.F10.dep_00729A74(F34.dep_0074A008(I).FC);
  if L38 <> nil then L34 := L38.F8;
end;
if L38 <> nil then begin
L4 := dep_004A6A5C(F34.dep_0074A008(I).F54);
L8 := dep_004A6A5C(F34.dep_0074A008(I).F5C);
if dep_004A6B30(L4, (-L10) div 2, L10 div 2) and dep_004A6B30(L8, (-L14) div 2, L14 div 2) then begin
F34.dep_0074A008(I);
dep_00726AE8(L4, L8, L38.F3C, L38.F38);
end; end; end;
end;
with F10.F168 do
for I := 0 to F34.F1C.dep_00425DDC - 1 do
if F34.dep_0074A008(I).F30 then begin
if L34 <> F34.dep_0074A008(I).FC then begin
  L38 := F5C.FB4.F20.F10.dep_00729A74(F34.dep_0074A008(I).FC);
  if L38 <> nil then L34 := L38.F8;
end;
if L38 <> nil then begin
dep_00726D2C(F34.dep_0074A008(I).F54, F34.dep_0074A008(I).F5C, L38.F20, F34.dep_0074A008(I).F58);
dep_007272C4(True, F34.dep_0074A008(I).F54, F34.dep_0074A008(I).F5C, L38.F28);
end; end;
with F10.F168 do
for I := 0 to F34.F1C.dep_00425DDC - 1 do
if F34.dep_0074A008(I).F30 then begin
if L34 <> F34.dep_0074A008(I).FC then begin
  L38 := F5C.FB4.F20.F10.dep_00729A74(F34.dep_0074A008(I).FC);
  if L38 <> nil then L34 := L38.F8;
end;
if L38 <> nil then begin
L4 := dep_004A6A5C(F34.dep_0074A008(I).F54);
L8 := dep_004A6A5C(F34.dep_0074A008(I).F5C);
dep_00726AE8(L4, L8, L38.F30, L38.F28);
end; end;
end;
end;
end.
