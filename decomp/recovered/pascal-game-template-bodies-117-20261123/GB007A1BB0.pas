unit GB007A1BB0;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TI14 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$1C-$14-1] of Byte;
  F1C: Byte;
end;
TIt = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TI14;
  Pad1: array[0..$48-$18-1] of Byte;
  F48: TVec3;
  Pad2: array[0..$64-$54-1] of Byte;
  F64: TVec3;
  F70: TVec3;
  Pad3: array[0..$DC-$7C-1] of Byte;
  FDC: Single;
  Pad4: array[0..3] of Byte;
  FE4: Integer;
  function dep_007B1F4C: Integer;
  procedure dep_00791DE8;
  procedure dep_007B3C28;
  function dep_007B4F58(B: Byte): TVec3;
  function dep_007B4FE8(B: Byte): TVec3;
end;
T5C = class(TObject) Pad0: array[0..$14-5] of Byte; F14: Byte; end;
T34 = class(TObject) Pad0: array[0..$5C-5] of Byte; F5C: T5C; end;
TP4 = class(TObject) Pad0: array[0..$34-5] of Byte; F34: T34; end;
TP10 = class(TObject) F4: TP4; end;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Boolean;
  Pad1: array[0..6] of Byte;
  F10: TP10;
  F14: Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(I: Integer); virtual;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TIt;
  function dep_0079B1A0(B: Byte): Boolean;
end;
T384 = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$50-$C-1] of Byte;
  F50: Boolean;
end;
T38 = class(TObject)
  F4: T384;
  Pad0: array[0..3] of Byte;
  FC: TObject;
  procedure dep_0084DBF4(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TVec3;
  Pad1: array[0..$28-$1C-1] of Byte;
  F28: TVec3;
  F34: TL;
  F38: T38;
  Pad2: array[0..$48-$3C-1] of Byte;
  F48: Single;
  F4C: Single;
  F50: Boolean;
  Pad3: array[0..2] of Byte;
  F54: Integer;
  F58: Boolean;
  F59: Boolean;
  Pad4: array[0..1] of Byte;
  F5C: Single;
  F60: TVec3;
  F6C: Single;
  F70: Single;
  Pad5: Byte;
  F75: Boolean;
  F76: Boolean;
  Pad6: array[0..$80-$77-1] of Byte;
  F80: Single;
  F84: Single;
  F88: Single;
  Pad7: array[0..$90-$8C-1] of Byte;
  F90: TVec3;
  F9C: TVec3;
  FA8: TVec3;
  function dep_007A1170(It: TIt): TVec3;
  procedure dep_007A13A0(B: Boolean);
  procedure dep_007A182C(B: Boolean);
  procedure sub_007A1BB0(P: TL; B: Boolean);
end;
var
  dep_008FC308: PVec3;
  dep_008FC834: PVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_0078E2D4(O: TP10): TObject;
procedure dep_0085C838(O: TObject; A, B, C, D: Integer);
function dep_004A6A5C(S: Single): Integer;
function dep_0050FBB4(V, A, B: Single): Boolean;
procedure dep_004A23F8(var A: TVec3; const B: TVec3);
procedure dep_004A328C(var V: TVec3);
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_00510BBC(const A, B: TVec3): Single;
function dep_004A64E4(A: Single): Single;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(A: Single): Single;
function dep_004A6520(A: Single): Single;
function dep_004A3910(const A, B: TVec3): Single;
implementation
function TIt.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TIt.dep_00791DE8; begin end;
procedure TIt.dep_007B3C28; begin end;
function TIt.dep_007B4F58(B: Byte): TVec3; begin end;
function TIt.dep_007B4FE8(B: Byte): TVec3; begin end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4(I: Integer); begin end;
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TIt; begin Result := nil; end;
function TL.dep_0079B1A0(B: Byte): Boolean; begin Result := False; end;
procedure T38.dep_0084DBF4(O: TObject); begin end;
function TX.dep_007A1170(It: TIt): TVec3; begin end;
procedure TX.dep_007A13A0(B: Boolean); begin end;
procedure TX.dep_007A182C(B: Boolean); begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function dep_0078E2D4(O: TP10): TObject; begin Result := nil; end;
procedure dep_0085C838(O: TObject; A, B, C, D: Integer); begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_0050FBB4(V, A, B: Single): Boolean; begin Result := False; end;
procedure dep_004A23F8(var A: TVec3; const B: TVec3); begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_00510BBC(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(A: Single): Single; begin Result := 0; end;
function dep_004A6520(A: Single): Single; begin Result := 0; end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
procedure TX.sub_007A1BB0(P: TL; B: Boolean);
var
  D, T: Single;
  F3, F0, F1, F2: Boolean;
  PA, PB, Tmp, Sum: TVec3;
  N, X, Y, I, J, Cnt: Integer;
  It: TIt;
  L: TL;
  R: Boolean;
begin
  F34 := P;
  F34.F8 := False;
  F54 := 0;
  if F50 and (dep_004A31FC(F10) < F4C) then
  begin
    F54 := -1;
    Exit;
  end;
  if (F38.F4 = nil) or F38.F4.F50 then
  begin
    F38.dep_0084DBF4(dep_0078E2D4(P.F10));
    with F38.F4 do dep_0085C838(F38.FC, 0, 0, F8, F4);
    F38.F4.F50 := False;
  end;
  N := dep_004A6A5C(Sqrt(P.F10.F4.F34.F5C.F14));
  with F38.F4 do
  begin
    X := F4 div N;
    Y := F8 div N;
  end;
  if not dep_0050FBB4(F28.X, -X / 2, X / 2) then Exit;
  if not dep_0050FBB4(F28.Z, -Y / 2, Y / 2) then Exit;
  for I := F34.dep_0079AF6C - 1 downto 0 do
  begin
    It := F34.dep_0079AF38(I);
    if It.dep_007B1F4C <= 0 then F34.V4(I);
  end;
  if F34.dep_0079AF6C >= 1 then
  begin
    F90 := dep_008FC308^;
    F9C := dep_008FC308^;
    Sum := dep_008FC308^;
    F0 := F34.dep_0079B1A0(4);
    Cnt := 0;
    for I := 0 to F34.dep_0079AF6C - 1 do
    begin
      It := F34.dep_0079AF38(I);
      if (not F0) or (It.F14.F1C = 4) then
      begin
        It.dep_00791DE8;
        It.FE4 := It.F14.F10;
        It.dep_007B3C28;
        if F58 then Tmp := dep_007A1170(It)
        else Tmp := It.dep_007B4F58(F34.F14);
        dep_004A23F8(F90, Tmp);
        dep_004A23F8(F9C, It.dep_007B4FE8(F34.F14));
        dep_004A23F8(Sum, It.F48);
        Inc(Cnt);
      end;
    end;
    if dep_004A31FC(F9C) > 1E-6 then dep_004A328C(F9C)
    else F9C := dep_008FC834^;
    if Cnt > 1 then
    begin
      dep_004A35D4(F90, 1 / Cnt);
      dep_004A35D4(Sum, 1 / Cnt);
    end;
    if F59 then Tmp := Sum else Tmp := F90;
    if dep_004A31FC(F10) <= F48 then
    begin
      if dep_005103E0(Tmp, F28) < F5C then
      begin
        F54 := -2;
        Exit;
      end;
      F10 := dep_004A2504(F28, Tmp);
    end;
    if dep_004A31FC(F10) < F6C then
    begin
      T := dep_00510BBC(F10, F60);
      T := dep_004A6A5C(T / F70) * F70;
      F10 := dep_004A3C30(F60, dep_004A64E4(T));
      F60 := F10;
    end;
    FA8 := F10;
    FA8.Y := 0;
    if dep_004A31FC(FA8) < 1E-6 then
    begin
      F10 := dep_008FC834^;
      Exit;
    end;
    dep_004A328C(FA8);
    if not F75 and not F76 then
    begin
      F75 := True;
      F76 := True;
    end;
    R := F75;
    if R and F76 then
    begin
      L := F34;
      F1 := False;
      F2 := False;
      if F88 >= 0 then
        for I := L.dep_0079AF6C - 1 downto 0 do
          for J := I - 1 downto 0 do
          begin
            T := dep_004A6520(dep_004A67B8(dep_004A3528(L.dep_0079AF38(I).F70, L.dep_0079AF38(J).F70)));
            if T > F88 then F2 := True;
          end;
      if not F2 then
      begin
        F1 := False;
        for I := L.dep_0079AF6C - 1 downto 0 do
          for J := 0 to I - 1 do
            if dep_004A3910(L.dep_0079AF38(I).F64, L.dep_0079AF38(J).F64) < F80 then F1 := True;
        if not F1 then
        begin
          F3 := False;
          for I := L.dep_0079AF6C - 1 downto 0 do
            if L.dep_0079AF38(I).F14.F1C = 4 then
              if not F3 then
              begin
                L.dep_0079AF38(I).FDC := 1;
                F3 := True;
              end
              else L.dep_0079AF38(I).FDC := 0;
          while F3 do
          begin
            F3 := False;
            for I := L.dep_0079AF6C - 1 downto 0 do
              if (L.dep_0079AF38(I).F14.F1C = 4) and (L.dep_0079AF38(I).FDC = 0) then
              begin
                PA := L.dep_0079AF38(I).F64;
                for J := L.dep_0079AF6C - 1 downto 0 do
                  if L.dep_0079AF38(J).FDC = 1 then
                  begin
                    PB := L.dep_0079AF38(J).F64;
                    D := dep_005103E0(PA, PB);
                    if D < F84 then
                    begin
                      L.dep_0079AF38(I).FDC := 1;
                      F3 := True;
                      Break;
                    end;
                  end;
              end;
          end;
          F1 := False;
          for I := L.dep_0079AF6C - 1 downto 0 do
            if (L.dep_0079AF38(I).F14.F1C = 4) and (L.dep_0079AF38(I).FDC = 0) then
            begin
              F1 := True;
              Break;
            end;
        end;
      end;
      if (Byte(F1) <> 0) or (Byte(F2) <> 0) then R := False else R := True;
    end;
    if R then dep_007A13A0(B) else dep_007A182C(B);
  end;
end;
end.
