unit GB0085BF50;
interface
type
TPt = packed record X, Y: Integer; end;
TPts = array[0..0] of TPt;
PPts = ^TPts;
TMap = class(TObject)
  function dep_0084A958(X, Y: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: TMap;
  Pad1: array[0..$20-$C-1] of Byte;
  F20: PPts;
  function sub_0085BF50(var N: Integer): Boolean;
end;
implementation
function TMap.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
function TX.sub_0085BF50(var N: Integer): Boolean;
var
  I, J, U1, U2, U3, U4: Integer;
  Pt, D1, D2: TPt;
  Flag: Boolean;
  A1, A2, B1, B2: TPt;
  QX, QY: Integer;
  K, M, T, DX, DY: Integer;
begin
  if False then
  begin
    U1 := 0;
    U2 := 0;
    U3 := 0;
    U4 := 0;
  end;
  Result := False;
  for I := 0 to N - 2 do
  begin
    A1 := F20^[I];
    A2 := F20^[I + 1];
    D1.X := A2.X - A1.X;
    D1.Y := A2.Y - A1.Y;
    D2.X := 2;
    D2.Y := 2;
    if I > 0 then
    begin
      A2 := F20^[I - 1];
      D2.X := A1.X - A2.X;
      D2.Y := A1.Y - A2.Y;
    end;
    if (D1.X = D2.X) and (D1.Y = D2.Y) then Continue;
    for K := I to N - 2 do
    begin
      B1 := F20^[K];
      B2 := F20^[K + 1];
      if (B2.X - B1.X <> D1.X) or (B2.Y - B1.Y <> D1.Y) then Break;
    end;
    if K >= N - 2 then Exit;
    B1 := F20^[K];
    B2 := F20^[K + 1];
    D2.X := B2.X - B1.X;
    D2.Y := B2.Y - B1.Y;
    for J := K to N - 2 do
    begin
      B1 := F20^[J];
      B2 := F20^[J + 1];
      if (B2.X - B1.X <> D2.X) or (B2.Y - B1.Y <> D2.Y) then Break;
    end;
    if N - 2 <= J then Exit;
    B1 := F20^[J];
    B2 := F20^[J + 1];
    DX := B2.X - B1.X;
    DY := B2.Y - B1.Y;
    Flag := False;
    if (DX = D1.X) and (DY = D1.Y) then
    begin
      for M := J + 1 to N - 2 do
      begin
        B1 := F20^[M];
        B2 := F20^[M + 1];
        if (B2.X - B1.X <> D1.X) or (B2.Y - B1.Y <> D1.Y) then Break;
      end;
      if M >= N - 2 then Exit;
      Flag := True;
      Pt := A1;
      for T := 1 to J - K do
      begin
      QX := T * D2.X + Pt.X;
      QY := T * D2.Y + Pt.Y;
      if (QX < 0) or (QY < 0) or not F8.dep_0084A958(QX, QY) then
      begin
        Flag := False;
        Break;
      end;
      end;
      Pt.X := Pt.X + (J - K) * D2.X;
      Pt.Y := Pt.Y + (J - K) * D2.Y;
      for T := 1 to K - I do
      begin
      QX := T * D1.X + Pt.X;
      QY := T * D1.Y + Pt.Y;
      if (QX < 0) or (QY < 0) or not F8.dep_0084A958(QX, QY) then
      begin
        Flag := False;
        Break;
      end;
      end;
    end;
    if Flag then
    begin
      Result := True;
      Pt := A1;
      for T := 1 to J - K do
        with F20^[I + T] do
        begin
          X := T * D2.X + Pt.X;
          Y := T * D2.Y + Pt.Y;
        end;
      Pt.X := Pt.X + (J - K) * D2.X;
      Pt.Y := Pt.Y + (J - K) * D2.Y;
      for T := 1 to K - I do
        with F20^[J - K + I + T] do
        begin
          X := T * D1.X + Pt.X;
          Y := T * D1.Y + Pt.Y;
        end;
    end;
  end;
end;
end.
