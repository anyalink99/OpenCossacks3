unit GB007B59F8;
interface
type
TVec = record X, Y, Z: Single; end;
TCell = record X, Y: Integer; end;
TF4 = class(TObject)
  procedure dep_007D9374(const V: TVec; var C: TCell);
end;
TF10C = class(TObject)
  F4: TF4;
  function dep_0084A7D8(X, Y: Integer): Boolean;
end;
TXGroup = class(TObject)
  Pad0: array[4..$10B] of Byte;
  F10C: TF10C;
  function sub_007B59F8(const A, B: TVec; var Out: TVec; R: Single): Boolean;
end;
function dep_0050FD4C(const A, B: TVec): Boolean;
function dep_0051058C(const A, B: TVec): TVec;
function dep_004A368C(const V: TVec; S: Single): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_005103E0(const A, B: TVec): Single;
function dep_004A6A5C(S: Single): Integer;
function dep_004A2C00(const A, B: TVec; T: Single): TVec;
implementation
procedure TF4.dep_007D9374(const V: TVec; var C: TCell); begin end;
function TF10C.dep_0084A7D8(X, Y: Integer): Boolean; begin Result := False; end;
function dep_0050FD4C(const A, B: TVec): Boolean; begin Result := False; end;
function dep_0051058C(const A, B: TVec): TVec; begin Result := A; end;
function dep_004A368C(const V: TVec; S: Single): TVec; begin Result := V; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result := A; end;
function dep_005103E0(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A2C00(const A, B: TVec; T: Single): TVec; begin Result := A; end;
function TXGroup.sub_007B59F8(const A, B: TVec; var Out: TVec; R: Single): Boolean;
var I, K, N: Integer; Cell, Last: TCell; P1, P2: TVec;
begin
  Result := True;
  if dep_0050FD4C(B, A) then
  begin
    F10C.F4.dep_007D9374(A, Cell);
    Result := F10C.dep_0084A7D8(Cell.X, Cell.Y);
    Out := B;
    Exit;
  end;
  P1 := dep_004A2338(A, dep_004A368C(dep_0051058C(B, A), R / 10));
  P2 := dep_004A2338(B, dep_004A368C(dep_0051058C(A, B), R / 10));
  N := dep_004A6A5C(dep_005103E0(P1, P2) / R);
  if N <> 0 then
  begin
    Last.X := -1;
    Last.Y := -1;
    K := 0;
    for I := 0 to N do
    begin
      Out := dep_004A2C00(P1, P2, I / N);
      F10C.F4.dep_007D9374(Out, Cell);
      if (Cell.X <> Last.X) or (Last.Y <> Cell.Y) then
      begin
        if not F10C.dep_0084A7D8(Cell.X, Cell.Y) then
        begin
          Result := False;
          Break;
        end;
        Last := Cell;
      end;
      Inc(K);
    end;
    Last.X := -1;
    Last.Y := -1;
    for I := K to N do
    begin
      Out := dep_004A2C00(P1, P2, I / N);
      F10C.F4.dep_007D9374(Out, Cell);
      if (Cell.X <> Last.X) or (Last.Y <> Cell.Y) then
      begin
        if F10C.dep_0084A7D8(Cell.X, Cell.Y) then
        begin
          Result := True;
          Exit;
        end;
        Last := Cell;
      end;
    end;
  end
  else
  begin
    F10C.F4.dep_007D9374(dep_004A2C00(P1, P2, 0.5), Cell);
    if not F10C.dep_0084A7D8(Cell.X, Cell.Y) then
    begin
      Result := False;
      Out := dep_004A2C00(P1, P2, 0.5);
    end;
  end;
end;

end.
