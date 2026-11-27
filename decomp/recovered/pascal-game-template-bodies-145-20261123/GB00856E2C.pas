unit GB00856E2C;
interface
type
TV4 = array[0..3] of Single;
TSt = set of 0..31;
TP1 = procedure(A: Integer); stdcall;
TGS = class Pad0: array[0..259] of Byte; F108: TSt;
  procedure dep_0088F8A8(A, B, C: Integer);
  function dep_0088FD34(X: Integer): Byte;
  procedure dep_0088F088(E: Byte);
  procedure dep_0088F0D0(E: Byte; B: Boolean);
  procedure dep_0088F0E0(E: Byte; B: Boolean);
  procedure dep_0088F3E8(A: Integer; const V1, V2, V3, V4: TV4; N: Integer); end;
TRC = record Pad0: array[0..$47] of Byte; F48: Integer; Pad1: array[0..$13] of Byte; F60: Byte; Pad2: array[0..2] of Byte; F64: TGS; end;
TF4C = class Pad0: array[0..3] of Byte; F8: Integer;
   end;
TF50 = class 
  procedure dep_004C0F6C; end;
TTex = class 
  function dep_0081C014: Boolean;
  function dep_0081EA54: Integer;
  function dep_0081EA4C: Integer;
  function dep_0081EA68: Integer; end;
TF0 = class 
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40(var P: TRC); virtual; abstract;
  function dep_0085AF44(X: Integer): Boolean; end;
TV24 = class 
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  class function V30: Integer; virtual; abstract; end;
TR158 = class Pad0: array[0..31] of Byte; F24: TV24;
   end;
TF18 = class 
  function dep_004EF158: TR158; end;
TF160 = class Pad0: array[0..19] of Byte; F18: TF18;
   end;
TF80 = class 
  procedure dep_004EECC8(var P: TRC); end;
TF198 = class Pad0: array[0..123] of Byte; F80: TF80;
  procedure dep_004F025C(var P: TRC); end;
TS = class Pad0: array[0..71] of Byte; F4C: TF4C; F50: TF50; Pad1: array[0..0] of Byte; F55: Boolean; Pad2: array[0..129] of Byte; FD8: Integer; FDC: Integer; FE0: TF4C; Pad3: array[0..7] of Byte; FEC: TTex; FF0: TF0; Pad4: array[0..3] of Byte; FF8: Integer; FFC: Integer; Pad5: array[0..95] of Byte; F160: TF160; F164: Integer; Pad6: array[0..7] of Byte; F170: Boolean; Pad7: array[0..18] of Byte; F184: Boolean; Pad8: array[0..2] of Byte; F188: Integer; Pad9: array[0..4] of Byte; F191: Boolean; Pad10: array[0..1] of Byte; F194: Integer; F198: TF198; Pad11: array[0..7] of Byte; F1A4: Boolean; Pad12: array[0..2] of Byte; F1A8: Integer; Pad13: array[0..1] of Byte; F1AE: Boolean; F1AF: Boolean; Pad14: array[0..7] of Byte; V1B8: TV4; V1C8: TV4; V1D8: TV4; V1E8: TV4; V1F8: TV4; V208: TV4; V218: TV4; V228: TV4; F238: Integer; F23C: Integer;
  function dep_00855FE0: Boolean;
  function dep_00855FD8: Integer;
  function dep_0085600C: Boolean;
  procedure dep_00855EC4;
  procedure dep_00855F00;
  procedure dep_008579EC(var P: TRC);
  function sub_00856E2C(var P1: TRC): Boolean; end;
var dep_008FC6B8: ^Boolean;
  dep_008FC87C: ^Integer;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TGS.dep_0088F8A8(A, B, C: Integer); begin end;
function TGS.dep_0088FD34(X: Integer): Byte; begin end;
procedure TGS.dep_0088F088(E: Byte); begin end;
procedure TGS.dep_0088F0D0(E: Byte; B: Boolean); begin end;
procedure TGS.dep_0088F0E0(E: Byte; B: Boolean); begin end;
procedure TGS.dep_0088F3E8(A: Integer; const V1, V2, V3, V4: TV4; N: Integer); begin end;
procedure TF50.dep_004C0F6C; begin end;
function TTex.dep_0081C014: Boolean; begin end;
function TTex.dep_0081EA54: Integer; begin end;
function TTex.dep_0081EA4C: Integer; begin end;
function TTex.dep_0081EA68: Integer; begin end;
function TF0.dep_0085AF44(X: Integer): Boolean; begin end;
function TF18.dep_004EF158: TR158; begin end;
procedure TF80.dep_004EECC8(var P: TRC); begin end;
procedure TF198.dep_004F025C(var P: TRC); begin end;
function TS.dep_00855FE0: Boolean; begin end;
function TS.dep_00855FD8: Integer; begin end;
function TS.dep_0085600C: Boolean; begin end;
procedure TS.dep_00855EC4; begin end;
procedure TS.dep_00855F00; begin end;
procedure TS.dep_008579EC(var P: TRC); begin end;
function TS.sub_00856E2C(var P1: TRC): Boolean;
begin
  Result := False;
  if F184 and dep_008FC6B8^ then
  begin
    if (FEC <> nil) and FEC.dep_0081C014 and (FEC.dep_0081EA54 <> 0) then
    begin
      TP1(dep_008FC87C^ + 0)(FEC.dep_0081EA4C + $84C0);
      P1.F64.dep_0088F8A8(FEC.dep_0081EA4C, FEC.dep_0081EA68, 0);
      P1.F64.dep_0088F088(P1.F64.dep_0088FD34(FEC.dep_0081EA68));
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    if (FE0 <> nil) and (FE0.F8 <> 0) then
    begin
      TP1(dep_008FC87C^ + 0)(FDC + $84C0);
      P1.F64.dep_0088F8A8(FDC, FD8, 0);
      P1.F64.dep_0088F088(P1.F64.dep_0088FD34(FD8));
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    if F1A4 then
    begin
      TP1(dep_008FC87C^ + 0)(F1A8 + $84C0);
      dep_004AFD74($1702);
      dep_004AFDBC;
      dep_004AFD74($1700);
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    if F191 and F55 and dep_00855FE0 and (F4C <> nil) and (F4C.F8 <> 0) then
    begin
      TP1(dep_008FC87C^ + 0)(F194 + $84C0);
      P1.F64.dep_0088F8A8(F194, dep_00855FD8, 0);
      P1.F64.dep_0088F088(P1.F64.dep_0088FD34(dep_00855FD8));
      dep_004AFD74($1702);
      dep_004AFDBC;
      dep_004AFD74($1700);
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    if F198 <> nil then
    begin
      if 2 in P1.F64.F108 then
        F198.F80.dep_004EECC8(P1);
      F198.dep_004F025C(P1);
      P1.F48 := 0;
    end;
    if dep_0085600C and FF0.dep_0085AF44(F188) then
      FF0.V40(P1);
    if F170 and dep_00855FE0 and (P1.F60 = 2) and (F4C <> nil) and (F4C.F8 <> 0) then
    begin
      dep_00855EC4;
      dep_00855F00;
      F170 := False;
    end;
    P1.F64.dep_0088F0D0($14, F1AF);
  end
  else if dep_0085600C and dep_008FC6B8^ then
  begin
    dep_008579EC(P1);
    if (FEC <> nil) and FEC.dep_0081C014 and (FEC.dep_0081EA54 <> 0) then
    begin
      TP1(dep_008FC87C^ + 0)(FEC.dep_0081EA4C + $84C0);
      P1.F64.dep_0088F8A8(FEC.dep_0081EA4C, FEC.dep_0081EA68, 0);
      P1.F64.dep_0088F088(P1.F64.dep_0088FD34(FEC.dep_0081EA68));
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    if (FE0 <> nil) and (FE0.F8 <> 0) then
    begin
      TP1(dep_008FC87C^ + 0)(FDC + $84C0);
      P1.F64.dep_0088F8A8(FDC, FD8, 0);
      P1.F64.dep_0088F088(P1.F64.dep_0088FD34(FD8));
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    if F55 and dep_00855FE0 and (F4C <> nil) and (F4C.F8 <> 0) then
    begin
      TP1(dep_008FC87C^ + 0)(FF8 + $84C0);
      P1.F64.dep_0088F8A8(FF8, dep_00855FD8, 0);
      P1.F64.dep_0088F088(P1.F64.dep_0088FD34(dep_00855FD8));
      dep_004AFD74($1702);
      dep_004AFDBC;
      dep_004AFD74($1700);
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    if F160 <> nil then
    begin
      TP1(dep_008FC87C^ + 0)(FFC + $84C0);
      P1.F64.dep_0088F8A8(FFC, F160.F18.dep_004EF158.F24.V30, 0);
      P1.F64.dep_0088F088(P1.F64.dep_0088FD34(F160.F18.dep_004EF158.F24.V30));
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    F50.dep_004C0F6C;
    if F170 and dep_00855FE0 and (P1.F60 = 2) and (F4C <> nil) and (F4C.F8 <> 0) then
    begin
      dep_00855EC4;
      dep_00855F00;
      F170 := False;
    end;
    P1.F64.dep_0088F0D0($14, F1AF);
  end
  else if F164 <> 0 then
  begin
    P1.F64.dep_0088F3E8($404, V1B8, V1C8, V1D8, V1E8, F238);
    P1.F64.dep_0088F3E8($405, V1F8, V208, V218, V228, F23C);
    P1.F64.dep_0088F0E0(4, F1AE);
    dep_008579EC(P1);
    if dep_008FC6B8^ then
    begin
      TP1(dep_008FC87C^ + 0)($84C1);
      P1.F64.dep_0088F8A8(1, $DE1, 0);
      P1.F64.dep_0088F088($14);
      dep_004AFD74($1702);
      dep_004AFDBC;
      dep_004AFD74($1700);
      TP1(dep_008FC87C^ + 0)($84C0);
    end;
    P1.F64.dep_0088F8A8(0, $DE1, 0);
    P1.F64.dep_0088F088($14);
    dep_004AFD74($1702);
    dep_004AFDBC;
    dep_004AFD74($1700);
    P1.F64.dep_0088F0D0($14, F1AF);
  end;
end;

end.
