unit GB0084C63C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TIntArr = array of Integer;
TE = record A: Integer; B: Byte; C: TIntArr; end;
TEArr = array of TE;
TW = class(TObject)
  F4, F8: Integer;
  Pad0: array[0..91] of Byte;
  F68: TEArr;
end;
TP0084C63C = class(TObject)
  F4: TW;
  Pad0: array[0..11] of Byte;
  F14: Integer;
  Pad1: array[0..15] of Byte;
  F28: Byte;
  function dep_0084A7D8(X, Y: Integer): Boolean;
end;
function dep_004A6AD4(S: Single): Integer;
function dep_004A6A5C(S: Single): Integer;
function M(Obj: TP0084C63C; P1: Integer; P2, P3: TVec3; P4: Boolean; var P5, P6: TVec3): Boolean;
implementation
function dep_004A6AD4(S: Single): Integer; begin end;
function dep_004A6A5C(S: Single): Integer; begin end;
function TP0084C63C.dep_0084A7D8(X, Y: Integer): Boolean; begin end;
function M(Obj: TP0084C63C; P1: Integer; P2, P3: TVec3; P4: Boolean; var P5, P6: TVec3): Boolean;
var
  L4: TW;
  X0, X1, Y0, Y1: Single;
  IX1, IY1: Integer;
  L44, L48, L4C: Integer;
  DX, DY: Single;
  CX, CY: Single;
  F60, F64, F68, F6C: Single;
  IX, IY: record V: Integer; end;
  SaveF14: Integer;
  SaveF28: Byte;
  B7A, B7B, B7C, B7D: Boolean;
  L84, L88: Integer;
  IX0, IY0, Level, I, X2, Y2: Integer;
  Hit, T: Boolean;

  function dep_0084C254(A, B, E: Single): TVec3;
  begin
    L4 := nil; Result := P2; Result := P3; Obj := nil; P1 := 0;
  end;
  function dep_0084C514(L, X, Y: Integer): Boolean;
  begin
    Result := Obj.F14 = P1;
  end;
  function dep_0084C5A4(L, X, Y: Integer): Boolean;
  begin
    Result := Obj.F14 = P1;
  end;

begin
  if (Obj.F4 <> nil) and (P1 >= 0) and (High(Obj.F4.F68) >= P1) then begin
    L4 := Obj.F4;
    SaveF14 := Obj.F14;
    SaveF28 := Obj.F28;
    Obj.F14 := L4.F68[P1].A;
    Obj.F28 := L4.F68[P1].B;
    P5 := P2;
    P6 := P3;
    X0 := 2 * P2.X + L4.F4 / 2;
    Y0 := 2 * P2.Z + L4.F8 / 2;
    X1 := 2 * P3.X + L4.F4 / 2;
    Y1 := 2 * P3.Z + L4.F8 / 2;
    IX0 := dep_004A6AD4(X0);
    IY0 := dep_004A6AD4(Y0);
    IX1 := dep_004A6AD4(X1);
    IY1 := dep_004A6AD4(Y1);
    if (Abs(X0 - dep_004A6A5C(X0)) < 1e-5) and (X1 < X0) then Dec(IX0);
    if (Abs(X1 - dep_004A6A5C(X1)) < 1e-5) and (X0 < X1) then Dec(IX1);
    if (Abs(Y0 - dep_004A6A5C(Y0)) < 1e-5) and (Y1 < Y0) then Dec(IY0);
    if (Abs(Y1 - dep_004A6A5C(Y1)) < 1e-5) and (Y0 < Y1) then Dec(IY1);
    if (IX0 = IX1) and (IY0 = IY1) then
      Result := Obj.dep_0084A7D8(IX0, IY0)
    else if not P4 and (not Obj.dep_0084A7D8(IX0, IY0) or not Obj.dep_0084A7D8(IX1, IY1)) then
      Result := False
    else begin
      Result := True;
      B7C := False;
      B7D := False;
      IX1 := dep_004A6AD4(X1);
      IY1 := dep_004A6AD4(Y1);
      L84 := High(L4.F68[P1].C) + 2;
      B7A := Abs(Y1 - Y0) > 1e-6;
      B7B := Abs(X1 - X0) > 1e-6;
      if B7A then DX := (X1 - X0) / Abs(Y1 - Y0);
      if B7B then DY := (Y1 - Y0) / Abs(X1 - X0);
      CX := X0;
      CY := Y0;
      IX.V := dep_004A6AD4(CX);
      IY.V := dep_004A6AD4(CY);
      if (CX - IX.V = 0) and (X1 < X0) then Dec(IX.V);
      if (CY - IY.V = 0) and (Y1 < Y0) then Dec(IY.V);
      while (not P4 and Result) or (P4 and (not B7C or not B7D)) do begin
        Level := -2;
        L88 := 0;
        if P4 and B7C and not B7D then begin
          for I := 0 to L84 - 1 do
            if not dep_0084C5A4(I, IX.V shr I, IY.V shr I) then begin
              Level := I - 1;
              Break;
            end;
          if Level < 0 then Level := 0;
          L88 := 1 shl Level;
        end else
          for I := 0 to L84 - 1 do
            if dep_0084C514(I, IX.V shr I, IY.V shr I) then begin
              Level := I - 1;
              if I > 0 then L88 := 1 shl Level;
              Break;
            end;
        if Level < 0 then begin
          Result := Level = -2;
          if Result then Break;
          if P4 and not B7C then begin
            P5 := dep_0084C254(CX, CY, -0.001);
            B7C := True;
          end;
          Continue;
        end;
        X2 := IX.V shr Level;
        Y2 := IY.V shr Level;
        if ((X2 = IX1 shr Level) or ((X2 + 1) shl Level = X1)) and ((Y2 = IY1 shr Level) or ((Y2 + 1) shl Level = Y1)) then begin
          if P4 and B7C and not B7D and not dep_0084C514(Level, IX.V shr Level, IY.V shr Level) then
            P6 := dep_0084C254(CX, CY, 0.001);
          Break;
        end;
        IX.V := X2 shl Level;
        IY.V := Y2 shl Level;
        Hit := False;
        if B7B and not Hit then begin
          if X1 > X0 then begin
            F68 := IX.V + L88;
            F64 := (F68 - X0) * DY + Y0;
          end else begin
            F68 := IX.V;
            F64 := (X0 - F68) * DY + Y0;
          end;
          T := (IY.V <= F64) and (IY.V + L88 >= F64);
          if not B7A and not T then begin
            F64 := dep_004A6A5C(F64);
            T := (IY.V <= F64) and (IY.V + L88 >= F64);
          end;
          if T then begin
            Hit := True;
            if P4 and B7C and not B7D and Obj.dep_0084A7D8(IX.V, IY.V) then begin
              P6 := dep_0084C254(CX, CY, 0.001);
              Break;
            end;
            CX := F68;
            CY := F64;
            IY.V := dep_004A6A5C(CY);
            if IY.V > CY then Dec(IY.V);
            if IY.V + 1e-5 > CY then begin
              CY := IY.V;
              if (Y1 < Y0) and (IY.V > Y1) then Dec(IY.V);
            end else if (IY.V + 1) - 1e-5 < CY then begin
              CY := IY.V + 1;
              if (Y1 > Y0) and (IY.V + 1 < Y1) then Inc(IY.V);
            end;
            if X1 > X0 then Inc(IX.V, L88) else Dec(IX.V);
            if (CX = X1) and (CY = Y1) then Break;
          end;
        end;
        if B7A and not Hit then begin
          if Y1 > Y0 then begin
            F6C := IY.V + L88;
            F60 := (F6C - Y0) * DX + X0;
          end else begin
            F6C := IY.V;
            F60 := (Y0 - F6C) * DX + X0;
          end;
          T := (IX.V <= F60) and (IX.V + L88 >= F60);
          if not T then begin
            F60 := dep_004A6A5C(F60);
            T := (IX.V <= F60) and (IX.V + L88 >= F60);
          end;
          if T then begin
            if P4 and B7C and not B7D and Obj.dep_0084A7D8(IX.V, IY.V) then begin
              P6 := dep_0084C254(CX, CY, 0.001);
              Break;
            end;
            CX := F60;
            CY := F6C;
            IX.V := dep_004A6A5C(CX);
            if IX.V > CX then Dec(IX.V);
            if IX.V + 1e-5 > CX then begin
              CX := IX.V;
              if (X1 < X0) and (IX.V > X1) then Dec(IX.V);
            end else if (IX.V + 1) - 1e-5 < CX then begin
              CX := IX.V + 1;
              if (X1 > X0) and (IX.V + 1 < X1) then Inc(IX.V);
            end;
            if Y1 > Y0 then Inc(IY.V, L88) else Dec(IY.V);
            if (CX = X1) and (CY = Y1) then Break;
          end;
        end;
      end;
    end;
    Obj.F14 := SaveF14;
    Obj.F28 := SaveF28;
  end else
    Result := False;
end;

end.
