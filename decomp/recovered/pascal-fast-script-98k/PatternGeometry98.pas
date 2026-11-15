unit PatternGeometry98;
interface
uses FowPattern98;
type
 TVector98=record X,Y,Z:Single;end;
 TPoint98=record Col,Row:Integer;end;
 TPatternGeometry98=class(TPatternGrid98)
 Corner1,Corner2:TVector98;
 procedure VectorToGrid(const V:TVector98;out P:TPoint98);
 procedure WorldToGrid(X,Z:Single;out P:TPoint98);
 procedure GridToVector(Row,Col:Integer;var V:TVector98);
 end;
function TruncNative(Value:Single):Integer;
implementation
function TruncNative(Value:Single):Integer;begin Result:=0;end;
procedure TPatternGeometry98.VectorToGrid(const V:TVector98;out P:TPoint98);
begin P.Col:=TruncNative(V.X)+ColCount div 2;P.Row:=TruncNative(V.Z)+RowCount div 2;end;
procedure TPatternGeometry98.WorldToGrid(X,Z:Single;out P:TPoint98);
begin P.Col:=TruncNative(X)+ColCount div 2;P.Row:=TruncNative(Z)+RowCount div 2;end;
procedure TPatternGeometry98.GridToVector(Row,Col:Integer;var V:TVector98);
begin V.X:=Col-ColCount div 2;V.Z:=Row-RowCount div 2;end;
end.
