unit XVectorListMisc;

interface

uses OSWGeometry, OSWVectorLists;

function GetAffineVectorListLengthX(Points: TAffineVectorList): Single; // @unbound
procedure GetConnexHull(Points: TAffineVectorList; const Direction: TAffineVector; Output: TAffineVectorList); // @addr $596FE0
function GetAVLSegmentVertexes(Points: TAffineVectorList; X: Single; var FirstPoint, SecondPoint: TAffineVector): Boolean; // @addr $5970C4
function GetBrokenLinesDistance(First, Second: TAffineVectorList; X: Single; var FirstPoint, SecondPoint: TAffineVector): Single; // @addr $597308
procedure GetBrokenLinesPoints(First, Second: TAffineVectorList; Output: TSingleList); // @addr $5974E8
procedure GetRotatedAffineVectorList(Source: TAffineVectorList; Angle: Single; Output: TAffineVectorList); // @addr $597658

procedure AffineVectorListTrim(Points: TAffineVectorList); // @unbound
procedure RotateAffineVectorListAroundY(Points: TAffineVectorList; Angle: Single); // @unbound
procedure DelIntersectionLines(Points: TAffineVectorList); // @unbound
procedure DelTooth(Points: TAffineVectorList); // @unbound

implementation

uses XMath;

function GetAffineVectorListLengthX(Points: TAffineVectorList): Single;
begin
  Result := 0;
  if Assigned(Points) then
    Result := Points[Points.Count - 1][0] - Points[0][0];
end;

{ @routine $596FE0 GetConnexHull }
procedure GetConnexHull(Points: TAffineVectorList; const Direction: TAffineVector; Output: TAffineVectorList);
var
  I, J: Integer;
  Data: PAffineVectorArray;
  Cosine, BestCosine: Single;
  NextPoint: Integer;
begin
  if Assigned(Points) and Assigned(Output) and (Points.Count > 0) then
  begin
    Data := Points.Data;
    Output.Clear;
    Output.Add(Data^[0]);
    I := 0;
    while I <= Points.Count - 2 do
    begin
      BestCosine := -1;
      NextPoint := I + 1;
      for J := I + 1 to Points.Count - 1 do
      begin
        Cosine := VectorAngleCosine(Direction, VectorSubtract(Data^[J], Data^[I]));
        if Cosine >= BestCosine then
        begin
          BestCosine := Cosine;
          NextPoint := J;
        end;
      end;
      Output.Add(Data^[NextPoint]);
      I := NextPoint;
    end;
  end;
end;
{ @end $596FE0 }

{ @routine $5970C4 GetAVLSegmentVertexes }
function GetAVLSegmentVertexes(Points: TAffineVectorList; X: Single; var FirstPoint, SecondPoint: TAffineVector): Boolean;
var
  I: Integer;
  Vertices: PAffineVectorArray;
begin
  Result := False;
  FirstPoint := NullVector;
  SecondPoint := NullVector;
  if Assigned(Points) then
    with Points do
      if Count > 0 then
      begin
        Vertices := Points.Data;
        if X < Vertices^[0][0] then
        begin
          Result := False;
          FirstPoint := Vertices^[0];
          SecondPoint := Vertices^[0];
        end
        else if X > Vertices^[Count - 1][0] then
        begin
          Result := False;
          FirstPoint := Vertices^[Count - 1];
          SecondPoint := Vertices^[Count - 1];
        end
        else if X = Vertices^[Count - 1][0] then
        begin
          Result := False;
          FirstPoint := Vertices^[Count - 1];
          SecondPoint := Vertices^[Count - 1];
        end
        else if X = Vertices^[0][0] then
        begin
          Result := False;
          FirstPoint := Vertices^[0];
          SecondPoint := Vertices^[0];
        end
        else if Count > 1 then
        begin
          I := 1;
          while (I < Count - 1) and (X >= Vertices^[I][0]) do Inc(I);
          if I = Count - 1 then
          begin
            Result := True;
            FirstPoint := Vertices^[Count - 2];
            SecondPoint := Vertices^[Count - 1];
          end
          else if I = 0 then
          begin
            Result := True;
            FirstPoint := Vertices^[0];
            SecondPoint := Vertices^[1];
          end
          else
          begin
            Result := True;
            FirstPoint := Vertices^[I - 1];
            SecondPoint := Vertices^[I];
          end;
        end;
      end;
end;
{ @end $5970C4 }

{ @routine $597308 GetBrokenLinesDistance }
function GetBrokenLinesDistance(First, Second: TAffineVectorList; X: Single; var FirstPoint, SecondPoint: TAffineVector): Single;
var
  FirstSegment, SecondSegment: Boolean;
  FirstA, FirstB, SecondA, SecondB: TAffineVector;
  ZFirst, ZSecond: Single;
begin
  Result := 0;
  FirstPoint := NullVector;
  SecondPoint := NullVector;
  if Assigned(First) and Assigned(Second) then
  begin
    FirstSegment := GetAVLSegmentVertexes(First, X, FirstA, FirstB);
    SecondSegment := GetAVLSegmentVertexes(Second, X, SecondA, SecondB);
    if FirstSegment and SecondSegment then
    begin
      ZFirst := (FirstB[2] - FirstA[2]) * (X - FirstA[0]) / (FirstB[0] - FirstA[0]) + FirstA[2];
      ZSecond := (SecondB[2] - SecondA[2]) * (X - SecondA[0]) / (SecondB[0] - SecondA[0]) + SecondA[2];
      MakeVector(FirstPoint, X, 0, ZFirst);
      MakeVector(SecondPoint, X, 0, ZSecond);
      Result := ZFirst - ZSecond;
    end
    else if FirstSegment and not SecondSegment then
    begin
      ZFirst := (FirstB[2] - FirstA[2]) * (X - FirstA[0]) / (FirstB[0] - FirstA[0]) + FirstA[2];
      ZSecond := SecondA[2];
      MakeVector(FirstPoint, X, 0, ZFirst);
      MakeVector(SecondPoint, X, 0, ZSecond);
      Result := ZFirst - ZSecond;
    end
    else if not FirstSegment and SecondSegment then
    begin
      ZFirst := FirstA[2];
      ZSecond := (SecondB[2] - SecondA[2]) * (X - SecondA[0]) / (SecondB[0] - SecondA[0]) + SecondA[2];
      MakeVector(FirstPoint, X, 0, ZFirst);
      MakeVector(SecondPoint, X, 0, ZSecond);
      Result := ZFirst - ZSecond;
    end
    else if not FirstSegment and not SecondSegment then
    begin
      ZFirst := FirstA[2];
      ZSecond := SecondA[2];
      MakeVector(FirstPoint, X, 0, ZFirst);
      MakeVector(SecondPoint, X, 0, ZSecond);
      Result := ZFirst - ZSecond;
    end;
  end;
end;
{ @end $597308 }

{ @routine $5974E8 GetBrokenLinesPoints }
procedure GetBrokenLinesPoints(First, Second: TAffineVectorList; Output: TSingleList);
var
  I, J, K, Index: Integer;
  FirstData, SecondData: PAffineVectorArray;
begin
  if Assigned(First) and Assigned(Second) and Assigned(Output) then
  begin
    Output.Clear;
    FirstData := First.Data;
    SecondData := Second.Data;
    if (First.Count > 0) and (Second.Count > 0) then
    begin
      I := 0;
      J := 0;
      K := 0;
      while (I < First.Count) and (J < Second.Count) do
      begin
        if (I < First.Count) and (J < Second.Count) then
          if FirstData^[I][0] < SecondData^[J][0] then
          begin
            Output.Add(FirstData^[I][0]);
            Inc(I);
          end;
        if (J < Second.Count) and (I < First.Count) then
          if FirstData^[I][0] > SecondData^[J][0] then
          begin
            Output.Add(SecondData^[J][0]);
            Inc(J);
          end;
        if (J < Second.Count) and (I < First.Count) then
          if FirstData^[I][0] = SecondData^[J][0] then
          begin
            Output.Add(SecondData^[J][0]);
            Inc(I);
            Inc(J);
          end;
      end;
    end
    else if (First.Count > 0) and (Second.Count = 0) then
    begin
      { The native routine also reads the empty second list in this branch. }
      for Index := 0 to Second.Count - 1 do Output.Add(SecondData^[Index][0]);
    end
    else if (First.Count = 0) and (Second.Count > 0) then
      for Index := 0 to Second.Count - 1 do Output.Add(SecondData^[Index][0]);
  end;
end;
{ @end $5974E8 }

{ @routine $597658 GetRotatedAffineVectorList }
procedure GetRotatedAffineVectorList(Source: TAffineVectorList; Angle: Single; Output: TAffineVectorList);
var
  I: Integer;
  SourceData, OutputData: PAffineVectorArray;
begin
  if Assigned(Source) and Assigned(Output) then
  begin
    Output.SetCount(Source.Count);
    SourceData := Source.Data;
    OutputData := Output.Data;
    for I := 0 to Source.Count - 1 do
      OutputData^[I] := VectorRotateAroundY(SourceData^[I], Angle);
  end;
end;
{ @end $597658 }

procedure AffineVectorListTrim(Points: TAffineVectorList);
begin
  if Assigned(Points) and (Points.Count > 0) then
    Points.Translate(VectorNegate(Points[0]));
end;

procedure RotateAffineVectorListAroundY(Points: TAffineVectorList; Angle: Single);
var
  I: Integer;
begin
  if Assigned(Points) then
    for I := 0 to Points.Count - 1 do
      Points[I] := VectorRotateAroundY(Points[I], Angle);
end;

procedure DelIntersectionLines(Points: TAffineVectorList);
var
  I, J, K: Integer;
  X1, Z1, X2, Z2, X3, Z3, X4, Z4, X, Z: Single;
  UnusedCoordinates: array[0..1] of Single;
  Intersection: TAffineVector;
begin
  if Assigned(Points) and (Points.Count > 3) then
  begin
    I := 0;
    J := 0;
    while I < Points.Count - 2 do
    begin
      X1 := Points[I][0];
      Z1 := Points[I][2];
      X2 := Points[I + 1][0];
      Z2 := Points[I + 1][2];
      J := I + 2;
      while J <= Points.Count - 2 do
      begin
        X3 := Points[J][0];
        Z3 := Points[J][2];
        X4 := Points[J + 1][0];
        Z4 := Points[J + 1][2];
        if LineIntersection(X1, Z1, X2, Z2, X3, Z3, X4, Z4, X, Z) then
        begin
          for K := I + 2 to J do Points.Delete(I + 2);
          SetVector(Intersection, X, 0, Z);
          Points[I + 1] := Intersection;
          Dec(I);
          Dec(J);
          Break;
        end;
        Inc(J);
      end;
      Inc(I);
    end;
  end;
end;

procedure DelTooth(Points: TAffineVectorList);
var
  I: Integer;
  Previous, Next: TAffineVector;
begin
  if Assigned(Points) and (Points.Count > 2) then
  begin
    I := 1;
    while I < Points.Count - 1 do
    begin
      Previous := VectorSubtract(Points[I], Points[I - 1]);
      Next := VectorSubtract(Points[I], Points[I + 1]);
      if VectorAngleCosine(Previous, Next) > 0.3 then
      begin
        Points.Delete(I);
        Dec(I);
      end;
      Inc(I);
    end;
  end;
end;

// @unit-initialization $5976F8
// @unit-finalization $5976C8
initialization
finalization
end.
