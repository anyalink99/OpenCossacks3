unit GB007A13A0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPt = record X, Y: Integer; end;
T14 = class(TObject)
  Pad0: array[0..$14-1] of Byte;
  F18: Integer;
  F1C: Byte;
end;
TE = class(TObject)
  Pad0: array[0..$10-1] of Byte;
  F14: T14;
  Pad1: array[0..$4C-1] of Byte;
  F64: TVec3;
  F70: TVec3;
  Pad2: array[0..$10-1] of Byte;
  F8C: Single;
  Pad3: array[0..$58-1] of Byte;
  FE8: TVec3;
  FF4: Single;
  FF8: TVec3;
end;
T34 = class(TObject)
  Pad0: array[0..$4-1] of Byte;
  F8: Boolean;
  function dep_0079B1A0(B: Byte): Boolean;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TE;
end;
T4 = class(TObject)
  procedure dep_007D9374(const V: TVec3; var P: TPt);
end;
T38 = class(TObject)
  F4: T4;
  function dep_0084A7D8(X, Y: Integer): Boolean;
  function dep_0084A5A4(const V: TVec3; var R: TVec3; N: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$20-1] of Byte;
  F24: Boolean;
  Pad1: array[0..$3-1] of Byte;
  F28: TVec3;
  F34: T34;
  F38: T38;
  Pad2: array[0..$18-1] of Byte;
  F54: Integer;
  F58: Boolean;
  Pad3: array[0..$33-1] of Byte;
  F8C: Boolean;
  F8D: Boolean;
  Pad4: array[0..$2-1] of Byte;
  F90: TVec3;
  F9C: TVec3;
  FA8: TVec3;
  function dep_00792458(const V: TVec3): Single;
  procedure dep_007A1170(E: TE; var V: TVec3);
  procedure dep_007924E0(var V: TVec3; S: Single);
  procedure sub_007A13A0(B: Boolean);
end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A64E4(X: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
procedure dep_004A3B9C(var V: TVec3; A: Single);
procedure dep_004A359C(var V: TVec3);
implementation
function T34.dep_0079B1A0(B: Byte): Boolean; begin Result := False; end;
function T34.dep_0079AF6C: Integer; begin Result := 0; end;
function T34.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
procedure T4.dep_007D9374(const V: TVec3; var P: TPt); begin end;
function T38.dep_0084A7D8(X, Y: Integer): Boolean; begin Result := False; end;
function T38.dep_0084A5A4(const V: TVec3; var R: TVec3; N: Integer): Boolean; begin Result := False; end;
function TX.dep_00792458(const V: TVec3): Single; begin Result := 0; end;
procedure TX.dep_007A1170(E: TE; var V: TVec3); begin end;
procedure TX.dep_007924E0(var V: TVec3; S: Single); begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function dep_004A64E4(X: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
procedure dep_004A3B9C(var V: TVec3; A: Single); begin end;
procedure dep_004A359C(var V: TVec3); begin end;
procedure TX.sub_007A13A0(B: Boolean);
var L4, A8, LC, L10: Single; R: TPt; F: Boolean; V20, V2C, V38, V44, V50, V5C: TVec3;
  I: Integer; E: TE; M: T38;
begin
  V2C := dep_004A3C30(FA8, -Pi / 2);
  LC := dep_00792458(FA8);
  A8 := dep_004A6520(dep_004A67B8(dep_004A3528(F9C, FA8)));
  V44 := dep_004A2A60(F9C, FA8);
  if V44.Y > 0 then A8 := 360 - A8;
  if F8C then F24 := dep_004A29D0(FA8, F9C) < 0 else F24 := False;
  F := F34.dep_0079B1A0(4);
  for I := 0 to F34.dep_0079AF6C - 1 do begin
    E := F34.dep_0079AF38(I);
    if E.F14.F1C <> 4 then begin
      if not F8D then begin
        E.FF4 := LC;
        E.FF8 := V2C;
      end else if F then begin
        E.FF4 := dep_00792458(F9C);
        V5C := dep_004A3C30(F9C, -Pi / 2);
        E.FF8 := V5C;
      end else begin
        E.FF4 := LC;
        E.FF8 := V2C;
      end;
      E.FE8 := F28;
    end else begin
      L10 := dep_004A6520(dep_004A67B8(dep_004A3528(E.F70, F9C)));
      V44 := dep_004A2A60(E.F70, F9C);
      if V44.Y > 0 then L10 := 360 - L10;
      if F58 then dep_007A1170(F34.dep_0079AF38(I), V38)
      else V38 := F34.dep_0079AF38(I).F64;
      V20 := dep_004A2504(V38, F90);
      if not F8D then begin
        dep_004A3B9C(V20, -dep_004A64E4(A8));
        if F24 then dep_004A359C(V20);
        E.FF4 := LC + L10;
        V5C := dep_004A3C30(V2C, dep_004A64E4(L10));
        E.FF8 := V5C;
      end else begin
        E.FF4 := dep_00792458(E.F70);
        V5C := dep_004A3C30(E.F70, -Pi / 2);
        E.FF8 := V5C;
      end;
      V5C := dep_004A2338(F28, V20);
      E.FE8 := V5C;
    end;
    if F58 then begin
      L4 := E.F14.F18 * E.F8C / 2;
      if F24 then dep_007924E0(V20, Pi + E.FF4)
      else dep_007924E0(V20, E.FF4);
      V50 := dep_004A368C(V20, L4);
      V5C := dep_004A2338(E.FE8, V50);
      E.FE8 := V5C;
    end;
  end;
  if B then begin
    F38.F4.dep_007D9374(F28, R);
    M := F38;
    if not M.dep_0084A7D8(R.X, R.Y) then
      if F38.dep_0084A5A4(F28, V38, -1) then
        F28 := V38;
  end;
  F34.F8 := True;
  F54 := 1;
end;
end.
