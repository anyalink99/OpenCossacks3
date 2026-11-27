unit GB0085C398;
interface
type
TPt = packed record X, Y: Integer; end;
TP = record X, Y: Integer; end;
TPts = array[0..0] of TPt; PPts = ^TPts;
TF8 = class(TObject) function dep_0084A958(X, Y: Integer): Boolean; end;
TX = class(TObject)
  F4: Integer; F8: TF8; Pad: array[0..$20-$C-1] of Byte; F20: PPts;
  procedure dep_0085BF0C(A, B, C: Integer);
  function sub_0085C398(var N: Integer): Boolean;
end;
function dep_004A6D10(A, B: Integer): Integer;
function dep_004A6D18(A, B: Integer): Integer;
function dep_004A6AF8(S: Single): Integer;
implementation
function TF8.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
procedure TX.dep_0085BF0C(A, B, C: Integer); begin end;
function dep_004A6D10(A, B: Integer): Integer; begin Result := 0; end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function dep_004A6AF8(S: Single): Integer; begin Result := 0; end;
function TX.sub_0085C398(var N: Integer): Boolean;
label L1;
var D3: TP; SX, SY: Integer; D1, D2: TP; I, K: Integer; Z: TP; Pt: TP; M: Integer; Ok: Boolean;
  PA, PB, PC, PD: TPt; Q: TP; J, L, T: Integer;
begin
  Result := False;
  Self := Self;
  if False then Z.X := 0; while False and (@K = nil) do ;
  for I := 0 to N - 2 do begin
    Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
    PA := F20^[I];
    PB := F20^[I + 1];
    D1.X := PB.X - PA.X;
    D1.Y := PB.Y - PA.Y;
    D2.X := 2;
    D2.Y := 2;
    if I > 0 then begin
      PB := F20^[I - 1];
      D2.X := PA.X - PB.X;
      D2.Y := PA.Y - PB.Y;
    end;
    if (D1.X = D2.X) and (D1.Y = D2.Y) then Continue;
    for J := I to N - 2 do begin
      PC := F20^[J];
      PD := F20^[J + 1];
      if (PD.X - PC.X <> D1.X) or (PD.Y - PC.Y <> D1.Y) then Break;
    end;
    if J >= N - 2 then Exit;
    PC := F20^[J];
    PD := F20^[J + 1];
    D2.X := PD.X - PC.X;
    D2.Y := PD.Y - PC.Y;
    for L := J to N - 2 do begin
      PC := F20^[L];
      PD := F20^[L + 1];
      if (PD.X - PC.X <> D2.X) or (PD.Y - PC.Y <> D2.Y) then Break;
    end;
    if L >= N - 2 then Exit;
    PC := F20^[L];
    PD := F20^[L + 1];
    D3.X := PD.X - PC.X;
    D3.Y := PD.Y - PC.Y;
    if Abs(D2.X - D1.X) + Abs(D2.Y - D1.Y) <> 2 then Continue;
    K := dep_004A6D10(L - J, J - I);
    Ok := False;
    while not Ok and (K > 0) do begin
      Pt.X := F20^[J - K].X;
      Pt.Y := F20^[J - K].Y;
      SX := (Abs(D2.X + D1.X) + 1) div 2;
      SX := dep_004A6AF8(D2.X + D1.X) * SX;
      SY := (Abs(D2.Y + D1.Y) + 1) div 2;
      SY := dep_004A6AF8(D2.Y + D1.Y) * SY;
      Ok := True;
      M := dep_004A6D18(Abs(Pt.X - F20^[K + J].X), Abs(Pt.Y - F20^[K + J].Y));
      for T := 0 to M do begin
        Q.X := T * SX + Pt.X;
        Q.Y := T * SY + Pt.Y;
        if (Q.X < 0) or (Q.Y < 0) or not F8.dep_0084A958(Q.X, Q.Y) then begin
          Ok := False;
          Break;
        end;
      end;
      Dec(K);
      J := J;
      J := J;
      J := J;
    end;
    if Ok then begin
      Result := True;
      if False then goto L1;
      Inc(K);
      Pt.X := F20^[J - K].X;
      Pt.Y := F20^[PChar(J) - PChar(K)].Y;
    L1:
      M := dep_004A6D18(Abs(Pt.X - F20^[Integer(Cardinal(K) + Cardinal(J))].X), Abs(Pt.Y - F20^[K + J].Y));
      for T := 0 to M do
        with F20^[J - K + T] do begin
          X := T * SX + Pt.X;
          Y := T * SY + Pt.Y;
        end;
      if K * 2 > M then begin
        dep_0085BF0C(J - K + M + 1, K + J, N);
        Dec(N, K * 2 - M);
      end;
    end;
  end;
end;
end.
