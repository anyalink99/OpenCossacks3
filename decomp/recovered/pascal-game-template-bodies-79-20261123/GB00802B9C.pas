unit GB00802B9C;
{$G+}
interface
uses GC00802B9C;
type
TVec4 = record X, Y, Z, W: Single; end;
TVec2 = packed record X, Y: Single; end;
TQ1C = class(TObject)
  Pad0: array[0..$14-1] of Byte;
  F18: TVec4;
end;
TQ18 = class(TObject)
  Pad0: array[0..$18-1] of Byte;
  F1C: TQ1C;
end;
TQ18b = class(TObject)
  Pad0: array[0..$14-1] of Byte;
  F18: TQ18;
end;
TQ44 = class(TObject)
  Pad0: array[0..$14-1] of Byte;
  F18: TQ18b;
end;
TA0 = class(TObject)
  Pad0: array[0..$14-1] of Byte;
  F18: TQ18;
  Pad1: array[0..$28-1] of Byte;
  F44: TQ44;
end;
TA8 = class(TObject)
  procedure dep_004F2D90;
  procedure dep_004F2D18(const A, B: TVec3; const C: TVec4; const D: TVec2);
end;
TX = class(TObject)
  Pad0: array[0..$9C-1] of Byte;
  FA0: TA0;
  Pad1: array[0..$4-1] of Byte;
  FA8: TA8;
  Pad2: array[0..$14-1] of Byte;
  FC0: Integer;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  FD0: Boolean;
  Pad3: array[0..$3-1] of Byte;
  FD4: Single;
  FD8: array[1..2000] of TVec3;
  F5E98: array[1..2000] of TVec2;
  F9D18: array[1..2000] of Double;
  FDB98: Integer;
  FDB9C: Integer;
  FDBA0: Integer;
  Pad4: array[0..$30-1] of Byte;
  FDBD4: Single;
  FDBD8: TVec3;
  FDBE4: TVec3;
  Pad5: array[0..$F-1] of Byte;
  FDBFF: Boolean;
  Pad6: array[0..$1-1] of Byte;
  FDC01: Boolean;
  Pad7: array[0..$2-1] of Byte;
  FDC04: TVec4;
  Pad8: array[0..$14-1] of Byte;
  FDC28: Single;
  function sub_00802B9C(A, B: TVec3; T: Double): Boolean;
end;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
procedure TA8.dep_004F2D90; begin end;
procedure TA8.dep_004F2D18(const A, B: TVec3; const C: TVec4; const D: TVec2); begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function TX.sub_00802B9C(A, B: TVec3; T: Double): Boolean;
var P1, P2: TVec2; L18, L1C, L20: Single; I, J, D: Integer;
  L4C: TVec4; L58, L64, L70: TVec3;
begin
  L64 := A;
  L70 := B;
  L1C := (dep_004A3910(FDBD8, A) + dep_004A3910(FDBE4, B)) * 0.5;
  if L1C = 0 then begin
    L64 := FDBD8;
    L70 := FDBE4;
  end;
  L20 := L1C / FD4;
  P2.X := 0 + FDBD4 + L20;
  P2.Y := 0;
  P1.X := 0 + FDBD4 + L20;
  P1.Y := 1;
  if (FDB9C >= 1999) or (FDB9C < 0) then FDB9C := 0;
  FD8[FDB9C + 1] := L70;
  FD8[FDB9C + 2] := L64;
  F5E98[FDB9C + 1] := P2;
  F5E98[FDB9C + 2] := P1;
  F9D18[FDB9C + 1] := T;
  F9D18[FDB9C + 2] := T;
  Result := False;
  if L1C >= FC8 then begin
    Inc(FDBA0, 2);
    Inc(FDB9C, 2);
    FDBD4 := FDBD4 + L20;
    FDBD8 := A;
    FDBE4 := B;
    Result := True;
  end;
  if FDBA0 > FC0 then begin
    D := FDBA0 - FC0;
    Inc(FDB98, D);
    Dec(FDBA0, D);
    Result := True;
  end;
  for I := 0 to FDBA0 - 1 do begin
    if FDB98 + I > 2000 then J := FDB98 + I - 2000 else J := FDB98 + I;
    J := dep_004A6E54(J, 1, 2000);
    if (FC4 > 0) and (T - F9D18[J] > FC4) then begin
      Inc(FDB98);
      Dec(FDBA0);
      Result := True;
    end;
  end;
  D := FDB98;
  if D > 2000 then begin
    FDB98 := D - 2000;
    Result := True;
  end;
  if (FDBA0 > 0) and (FDBA0 mod 2 <> 0) then begin
    Inc(FDB98);
    Dec(FDBA0);
    Result := True;
  end;
  if Result then begin
    L18 := FCC / FDBA0;
    if FDC01 then L4C := FDC04
    else if FA0.F44 <> nil then L4C := FA0.F44.F18.F18.F1C.F18
    else L4C := FA0.F18.F1C.F18;
    FA8.dep_004F2D90;
    for I := 0 to FDBA0 - 1 do begin
      if FDB98 + I > 2000 then J := FDB98 + I - 2000 else J := FDB98 + I;
      J := dep_004A6E54(J, 1, 2000);
      if FD0 then L4C.W := I * L18 else L4C.W := FCC;
      if (I < 2) or (I > FDBA0 - 3) then L4C.W := 0;
      L4C.W := L4C.W * FDC28;
      L58.X := I * 2.66E-5;
      L58.Y := I * 2.66E-5;
      L58.Z := I * 2.66E-5;
      L58 := dep_004A2338(FD8[J], L58);
      if not FDBFF then
        if FDBA0 > 2 then F5E98[J].X := (I div 2) / ((FDBA0 - 1) div 2)
        else F5E98[J].X := 0;
      FA8.dep_004F2D18(L58, dep_008F4A98, L4C, F5E98[J]);
    end;
  end;
end;
end.
