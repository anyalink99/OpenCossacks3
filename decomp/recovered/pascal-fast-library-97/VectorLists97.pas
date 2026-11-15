unit VectorLists97;
interface
type
 TAffine97=array[0..2]of Single;
 TMatrix97=array[0..3,0..3]of Single;
 TQuaternion97=record ImagPart:TAffine97;RealPart:Single;end;
 TIntArray97=array[0..$FFFFFF]of Integer;PIntArray97=^TIntArray97;
 TByteArray97=array[0..$FFFFFF]of Byte;PByteArray97=^TByteArray97;
 TAffineArray97=array[0..$FFFFF]of TAffine97;PAffineArray97=^TAffineArray97;
 TMatrixArray97=array[0..$FFFFF]of TMatrix97;PMatrixArray97=^TMatrixArray97;
 TTexPoint97=record S,T:Single;end;
 TTexArray97=array[0..$FFFFF]of TTexPoint97;PTexArray97=^TTexArray97;
 TQuaternionArray97=array[0..$FFFFF]of TQuaternion97;PQuaternionArray97=^TQuaternionArray97;
 TPairedObjects97=class
 private Pad004:Integer;
 public List:PIntArray97;
 end;
 TListBase97=class
 private Pad004:Integer;
 public Count,Capacity,GrowthDelta:Integer;
 private Pad014:array[0..7]of Byte;
 public BaseList:PByteArray97;ItemSize:Integer;
  procedure V00;virtual;procedure V04;virtual;procedure V08;virtual;procedure V0C;virtual;
  procedure V10;virtual;procedure V14;virtual;procedure V18;virtual;procedure V1C;virtual;
  procedure V20;virtual;procedure V24;virtual;procedure V28;virtual;procedure V2C;virtual;
  procedure V30;virtual;procedure V34;virtual;procedure V38;virtual;procedure V3C;virtual;
  procedure SetCapacityNative(Value:Integer);virtual;
 end;
 TListView97=class(TListBase97)
 public List:PIntArray97;
  function BufferItemNative:Pointer;
  procedure DeleteRange(Index:Integer;N:Cardinal);
  procedure Exchange(Index1,Index2:Integer);
  procedure Transform(const Matrix:TMatrix97);
 end;
procedure FastSortA(StartIndex,EndIndex:Integer;RefList:TListView97;ObjList:TPairedObjects97);
procedure FastSortB(StartIndex,EndIndex:Integer;RefList:TListView97;ObjList:TPairedObjects97);
function TransformNative(const V:TAffine97;const M:TMatrix97):TAffine97;
implementation
procedure FastSortA(StartIndex,EndIndex:Integer;RefList:TListView97;ObjList:TPairedObjects97);
var I,J,P,Temp:Integer;RefInts,PPL:PIntArray97;
begin
 RefInts:=PIntArray97(@RefList.List[0]);
 if EndIndex>StartIndex+1 then begin
  repeat
   I:=StartIndex;J:=EndIndex;P:=PInteger(@RefList.List[(I+J)shr 1])^;
   repeat
    PPL:=RefInts;
    while PPL[I]<P do Inc(I);while PPL[J]>P do Dec(J);
    if I<=J then begin
     Temp:=PPL[I];PPL[I]:=PPL[J];PPL[J]:=Temp;
     PPL:=PIntArray97(ObjList.List);Temp:=PPL[I];PPL[I]:=PPL[J];PPL[J]:=Temp;
     Inc(I);Dec(J);
    end;
   until I>J;
   if StartIndex<J then FastSortA(StartIndex,J,RefList,ObjList);
   StartIndex:=I;
  until I>=EndIndex;
 end else if EndIndex>StartIndex then begin
  PPL:=RefInts;
  if PPL[EndIndex]<PPL[StartIndex]then begin
   I:=EndIndex;J:=StartIndex;Temp:=PPL[I];PPL[I]:=PPL[J];PPL[J]:=Temp;
   PPL:=PIntArray97(ObjList.List);Temp:=PPL[I];PPL[I]:=PPL[J];PPL[J]:=Temp;
  end;
 end;
end;
procedure FastSortB(StartIndex,EndIndex:Integer;RefList:TListView97;ObjList:TPairedObjects97);
var I,J,P,Temp:Integer;RefInts,PPL:PIntArray97;
begin
 RefInts:=PIntArray97(@RefList.List[0]);
 if EndIndex>StartIndex+1 then begin
  repeat
   I:=StartIndex;J:=EndIndex;P:=PInteger(@RefList.List[(I+J)shr 1])^;
   repeat
    PPL:=RefInts;
    while PPL[I]<P do Inc(I);while PPL[J]>P do Dec(J);
    if I<=J then begin
     Temp:=PPL[I];PPL[I]:=PPL[J];PPL[J]:=Temp;
     PPL:=PIntArray97(ObjList.List);Temp:=PPL[I];PPL[I]:=PPL[J];PPL[J]:=Temp;
     Inc(I);Dec(J);
    end;
   until I>J;
   if StartIndex<J then FastSortB(StartIndex,J,RefList,ObjList);
   StartIndex:=I;
  until I>=EndIndex;
 end else if EndIndex>StartIndex then begin
  PPL:=RefInts;
  if PPL[EndIndex]<PPL[StartIndex]then begin
   I:=EndIndex;J:=StartIndex;Temp:=PPL[I];PPL[I]:=PPL[J];PPL[J]:=Temp;
   PPL:=PIntArray97(ObjList.List);Temp:=PPL[I];PPL[I]:=PPL[J];PPL[J]:=Temp;
  end;
 end;
end;
procedure TListView97.DeleteRange(Index:Integer;N:Cardinal);
begin
 if N>0 then begin
  if Integer(N)+Index<Count then Move(BaseList[(Integer(N)+Index)*ItemSize],BaseList[Index*ItemSize],(Count-Index-Integer(N))*ItemSize);
  Dec(Count,N);
 end;
end;
procedure TListView97.Exchange(Index1,Index2:Integer);
var Temp:Integer;P:PIntArray97;
begin
 if ItemSize=4 then begin
  P:=PIntArray97(BaseList);Temp:=P[Index1];P[Index1]:=P[Index2];P[Index2]:=Temp;
 end else begin
  Move(BaseList[Index1*ItemSize],BufferItemNative^,ItemSize);
  Move(BaseList[Index2*ItemSize],BaseList[Index1*ItemSize],ItemSize);
  Move(BufferItemNative^,BaseList[Index2*ItemSize],ItemSize);
 end;
end;
procedure TListView97.Transform(const Matrix:TMatrix97);
var I:Integer;
begin for I:=0 to Count-1 do PAffineArray97(List)[I]:=TransformNative(PAffineArray97(List)[I],Matrix);end;
function TransformNative(const V:TAffine97;const M:TMatrix97):TAffine97;begin Result:=V;end;
function TListView97.BufferItemNative:Pointer;begin Result:=nil;end;
procedure TListBase97.SetCapacityNative(Value:Integer);begin end;
procedure TListBase97.V00;begin end;procedure TListBase97.V04;begin end;
procedure TListBase97.V08;begin end;procedure TListBase97.V0C;begin end;
procedure TListBase97.V10;begin end;procedure TListBase97.V14;begin end;
procedure TListBase97.V18;begin end;procedure TListBase97.V1C;begin end;
procedure TListBase97.V20;begin end;procedure TListBase97.V24;begin end;
procedure TListBase97.V28;begin end;procedure TListBase97.V2C;begin end;
procedure TListBase97.V30;begin end;procedure TListBase97.V34;begin end;
procedure TListBase97.V38;begin end;procedure TListBase97.V3C;begin end;
end.
