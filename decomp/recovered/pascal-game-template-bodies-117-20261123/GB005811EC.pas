unit GB005811EC;
interface
{$G+}
uses GC005811EC;
type
TSet8 = set of 0..7;
TMatD = array[0..15] of Double;
PVec3 = ^TVec3;
TGLS = class(TObject)
  F4: array[0..33] of Integer;
  F8C, F8D: Byte;
  F8E: TSet8;
  F8F: Byte;
  F90: array[0..31] of Integer;
  F110: Integer;
end;
TP1 = record
  F0, F4: Integer;
  F8: TVec3;
  F14: Integer;
  F18: TVec3;
  F24: array[0..5] of Integer;
  F3C, F40: Integer;
  F44: array[0..7] of Integer;
  F64: TGLS;
end;
TF50 = class(TObject)
  F4: array[0..8] of Integer;
  F28: TMat16;
  F68: TMat16;
  FA8, FAC: Integer;
  FB0: TMat16;
end;
TF5C = class(TObject)
  F4: array[0..18] of Integer;
  F50: TF50;
end;
TCol = class(TObject)
  function dep_004E9BEC: Pointer;
end;
TFE8 = class(TObject)
  F4: array[0..4] of Integer;
  F18, F1C: TCol;
end;
TQ = class(TObject)
  F4, F8: Integer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
  procedure dep_004C08D0;
  procedure dep_004C08EC;
  function dep_004C0900: Integer;
end;
TC004BF448 = class(TQ) end;
TX = class(TObject)
  F4: array[0..21] of Integer;
  F5C: TF5C;
  F60: Integer;
  F64: Boolean;
  F65: array[0..66] of Byte;
  FA8: Single;
  FAC: Integer;
  FB0: Single;
  FB4, FB8, FBC, FC0, FC4: Integer;
  FC8: Boolean;
  FC9: TSet8;
  FCA: Word;
  FCC, FD0: Integer;
  FD4, FD8: array of Single;
  FDC: Integer;
  FE0: Boolean;
  FE4: TQ;
  FE8: TFE8;
  FEC, FF0, FF4, FF8: Integer;
  FFC: Boolean;
  FFD: array[0..6] of Byte;
  F104: Boolean;
  function dep_004CA428: TVec4;
  procedure dep_00580A44(const P: TP1);
  procedure dep_00581080(const P: TP1; const V: TVec3);
  procedure dep_00580B7C(const P: TP1);
  procedure sub_005811EC(const P1: TP1);
end;
procedure dep_0088F148(G: TGLS; B: Byte);
procedure dep_0088FAF8(G: TGLS; B: Byte);
procedure dep_0088FB14(G: TGLS; B: Byte);
procedure dep_0088F0F0(G: TGLS; B: Byte);
procedure dep_004A21A0(var D: TVec3; const S: TVec4);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2A08(const A, B: TVec3): Single;
procedure dep_004A3D40(var D: TMatD; const S: TMat16);
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
procedure dep_004A22F4(var V: TVec3; X, Y, Z: Single);
function dep_004A6A5C(X: Single): Integer;
procedure dep_004AFEEC(OX, OY, OZ: Double; const M, P: TMatD; const VP: TVP; var WX, WY, WZ: Double); stdcall;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD54(const M: TMat16); stdcall;
procedure dep_004AFB34(R, G, B, A: Integer); stdcall;
procedure dep_004AFB8C(T: Cardinal); stdcall;
procedure dep_004AFB6C(T: Cardinal); stdcall;
procedure dep_004AFBAC(T: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC24(X, Y, W, H: Integer; F, T: Cardinal; P: Pointer); stdcall;
function dep_004BFA1C: Integer;
implementation
function TCol.dep_004E9BEC: Pointer; begin Result := nil; end;
constructor TQ.dep_004C05A4; begin end;
procedure TQ.dep_004C06C0; begin end;
procedure TQ.dep_004C08D0; begin end;
procedure TQ.dep_004C08EC; begin end;
function TQ.dep_004C0900: Integer; begin Result := 0; end;
function TX.dep_004CA428: TVec4; begin end;
procedure TX.dep_00580A44(const P: TP1); begin end;
procedure TX.dep_00581080(const P: TP1; const V: TVec3); begin end;
procedure TX.dep_00580B7C(const P: TP1); begin end;
procedure dep_0088F148(G: TGLS; B: Byte); begin end;
procedure dep_0088FAF8(G: TGLS; B: Byte); begin end;
procedure dep_0088FB14(G: TGLS; B: Byte); begin end;
procedure dep_0088F0F0(G: TGLS; B: Byte); begin end;
procedure dep_004A21A0(var D: TVec3; const S: TVec4); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A08(const A, B: TVec3): Single; begin Result := 0; end;
procedure dep_004A3D40(var D: TMatD; const S: TMat16); begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure dep_004A22F4(var V: TVec3; X, Y, Z: Single); begin end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure dep_004AFEEC(OX, OY, OZ: Double; const M, P: TMatD; const VP: TVP; var WX, WY, WZ: Double); stdcall; begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD54(const M: TMat16); stdcall; begin end;
procedure dep_004AFB34(R, G, B, A: Integer); stdcall; begin end;
procedure dep_004AFB8C(T: Cardinal); stdcall; begin end;
procedure dep_004AFB6C(T: Cardinal); stdcall; begin end;
procedure dep_004AFBAC(T: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC24(X, Y, W, H: Integer; F, T: Cardinal; P: Pointer); stdcall; begin end;
function dep_004BFA1C: Integer; begin Result := 0; end;
procedure TX.sub_005811EC(const P1: TP1);
var
  WX, WY, WZ: Double;
  L18: Single;
  L1C: Boolean;
  L20: Integer;
  V24, V30, V3C, V48: TVec3;
  M58, MD8: TMatD;
  M158: TMat16;
  VP: TVP;
  B: Boolean;
  Q: TQ;
  I: Integer;
begin
  if F64 and (P1.F64.F110 <> 1) then
  begin
    dep_004A21A0(V30, dep_004CA428);
    V3C := dep_004A2504(V30, PVec3(@P1.F8)^);
    if dep_004A2A08(P1.F18, V3C) > 0 then
    begin
      dep_004A3D40(M58, F5C.F50.F28);
      dep_004A3D40(MD8, F5C.F50.F68);
      VP[0] := 0;
      VP[1] := 0;
      VP[2] := P1.F3C;
      VP[3] := P1.F40;
      dep_004AFEEC(V30.X, V30.Y, V30.Z, MD8, M58, VP, WX, WY, WZ);
      dep_004A2188(V48, WX, WY, WZ);
      dep_004A22F4(V24, V48.X - P1.F3C * 0.5, V48.Y - P1.F40 * 0.5, 0);
      F104 := True;
    end
    else
    begin
      F104 := False;
      FE0 := False;
    end;
    if F104 then
    begin
      L1C := 7 in P1.F64.F8E;
      dep_0088F148(P1.F64, $17);
      dep_004AFD74($1700);
      dep_004AFDCC;
      dep_004AFD54(F5C.F50.FB0);
      dep_004AFD74($1701);
      dep_004AFDCC;
      M158 := dep_008F4B44;
      M158[0] := 2 / P1.F3C;
      M158[5] := 2 / P1.F40;
      dep_004AFD54(M158);
      if FC8 then
        if FFC and (dep_00901BB9 or dep_00901B36) then
        begin
          FE0 := True;
          dep_004AFB34(0, 0, 0, 0);
          dep_0088FAF8(P1.F64, 0);
          B := dep_00901B36;
          if B then
          begin
            if FE4 = nil then
              FE4 := TC004BF448.dep_004C05A4;
            Q := FE4;
            if Q.F8 = 0 then
            begin
              Q.dep_004C06C0;
              FE4.dep_004C08D0;
            end
            else if dep_004BFA1C = Q.F4 then
              FE4.dep_004C08D0
            else
              B := False;
          end;
          if not B then
            dep_004AFB8C($8165);
          dep_0088FB14(P1.F64, 3);
          dep_004AFC6C(7);
          dep_004AFE94(V24.X + 2, V24.Y, 1);
          dep_004AFE94(V24.X, V24.Y + 2, 1);
          dep_004AFE94(V24.X - 2, V24.Y, 1);
          dep_004AFE94(V24.X, V24.Y - 2, 1);
          dep_004AFCD4;
          dep_0088FB14(P1.F64, 2);
          if B then
          begin
            FE4.dep_004C08EC;
            FE0 := FE4.dep_004C0900 <> 0;
          end
          else
          begin
            dep_004AFB6C($8165);
            dep_004AFBAC($8166, @FE0);
          end;
          dep_0088FAF8(P1.F64, 1);
          dep_004AFB34(-1, -1, -1, -1);
        end
        else
        begin
          dep_004AFC24(dep_004A6A5C(V48.X), P1.F40 - dep_004A6A5C(P1.F40 - V48.Y), 1, 1, $1902, $1406, @L18);
          FE0 := L18 >= 1;
        end;
      if (FA8 > 0) and ((4 in FC9) or (0 in FC9)) then
      begin
        L20 := dep_008F2008;
        dep_008F2008 := FAC;
        dep_00580A44(P1);
        if 0 in FC9 then
        begin
          dep_004AFE74(V24.X, V24.Y, V24.Z);
          dep_004AFC6C(6);
          dep_004AFCA4(FE8.F18.dep_004E9BEC);
          dep_004AFE7C(0, 0);
          dep_004AFCA4(FE8.F1C.dep_004E9BEC);
          for I := 0 to FC4 - 1 do
            dep_004AFE7C(FA8 * FD8[I], FB0 * FA8 * FD4[I]);
          dep_004AFCD4;
          dep_004AFD54(M158);
        end;
        if 4 in FC9 then
          dep_00581080(P1, V24);
        dep_00580B7C(P1);
        dep_008F2008 := L20;
      end;
      dep_004AFDBC;
      dep_004AFD74($1700);
      dep_004AFDBC;
      if L1C then
        dep_0088F0F0(P1.F64, $17);
    end;
  end;
end;
end.
