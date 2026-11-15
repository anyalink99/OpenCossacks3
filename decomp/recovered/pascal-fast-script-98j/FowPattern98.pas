unit FowPattern98;
interface
uses FowGrid98;
type
 TFadeResize98=class(TFadeGrid98)procedure ResizeNative(NewWidth,NewHeight:Integer);end;
 TFowRenderer98=class
 private Pad004:array[0..$9B]of Byte;
 public Time:Int64;Pad0A8:array[0..$1B]of Byte;Initialized:Byte;Pad0C5:array[0..2]of Byte;
 Los:TFowGrid98;Fade:TFadeResize98;
 procedure Resize(NewWidth,NewHeight:Integer);
 end;
 TByteRow98=array[0..$0FFFFFFF]of Byte;PByteRow98=^TByteRow98;
 TByteRows98=array[0..$0FFFFFFF]of PByteRow98;PByteRows98=^TByteRows98;
 TPatternGrid98=class
 private Pad004:array[0..$9B]of Byte;
 public ColCount,RowCount:Integer;Rows:PByteRows98;
 procedure Clear;
 function GetValue(Row,Col:Integer):Byte;
 procedure SetValue(Row,Col:Integer;Value:Byte);
 procedure Flood(Row,Col,MinRow,MinCol,MaxRow,MaxCol:Integer);
 end;
implementation
procedure TFadeResize98.ResizeNative(NewWidth,NewHeight:Integer);begin end;
procedure TFowRenderer98.Resize(NewWidth,NewHeight:Integer);
begin Los.ResizeNative(NewWidth,NewHeight);Fade.ResizeNative(NewWidth,NewHeight);Initialized:=0;end;
procedure TPatternGrid98.Clear;
var Row,Col:Integer;
begin for Row:=0 to RowCount-1 do for Col:=0 to ColCount-1 do Rows^[Row]^[Col]:=0;end;
function TPatternGrid98.GetValue(Row,Col:Integer):Byte;
begin Result:=0;if(Row>=0)and(Row<RowCount)and(Col>=0)and(Col<ColCount)then Result:=Rows^[Row]^[Col];end;
procedure TPatternGrid98.SetValue(Row,Col:Integer;Value:Byte);
begin if(Row>=0)and(Row<RowCount)and(Col>=0)and(Col<ColCount)then Rows^[Row]^[Col]:=Value;end;
procedure TPatternGrid98.Flood(Row,Col,MinRow,MinCol,MaxRow,MaxCol:Integer);
begin Rows^[Row]^[Col]:=1;
if(Row>MinRow)and(Row>0)and(Rows^[Row-1]^[Col]=0)then Flood(Row-1,Col,MinRow,MinCol,MaxRow,MaxCol);
if(Row<MaxRow)and(Row<RowCount-1)and(Rows^[Row+1]^[Col]=0)then Flood(Row+1,Col,MinRow,MinCol,MaxRow,MaxCol);
if(Col>MinCol)and(Col>0)and(Rows^[Row]^[Col-1]=0)then Flood(Row,Col-1,MinRow,MinCol,MaxRow,MaxCol);
if(Col<MaxCol)and(Col<ColCount-1)and(Rows^[Row]^[Col+1]=0)then Flood(Row,Col+1,MinRow,MinCol,MaxRow,MaxCol);
end;
end.
