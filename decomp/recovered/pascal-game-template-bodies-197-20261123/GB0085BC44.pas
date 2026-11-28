unit GB0085BC44;
interface
type
  PNode = ^TNode;
  TNode = record
    X, Y: SmallInt;
    Cost: Integer;
  end;
  TX = class(TObject)
    function sub_0085BC44(A, B: PNode; GX, GY: Integer): Boolean;
  end;
implementation
function TX.sub_0085BC44(A, B: PNode; GX, GY: Integer): Boolean;
var H1, H2, X2, Y1, Y2, DY1, DY2: Integer;
  G, X1, S1, S2: Integer;
begin
  A := A; A := A; A := A;
  G := GX;
  X1 := A.X;
  X1 := X1;
  X2 := B.X;
  Y1 := A.Y;
  Y2 := B.Y;
  X1 := Abs(X1 - G);
  DY1 := Abs(Y1 - GY);
  if X1 > DY1 then H1 := X1 else H1 := DY1;
  G := Abs(X2 - G);
  DY2 := Abs(Y2 - GY);
  if G > DY2 then H2 := G else H2 := DY2;
  S1 := A.Cost + H1;
  S2 := B.Cost + H2;
  if S1 < S2 then begin Result := True; Exit; end;
  if S1 = S2 then
    if H1 < H2 then begin Result := True; Exit; end
    else if (H1 = H2) and (X1 + DY1 < G + DY2) then begin Result := True; Exit; end;
  Result := False;
end;
end.
