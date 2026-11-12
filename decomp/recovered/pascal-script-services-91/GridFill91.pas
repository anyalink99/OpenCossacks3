unit GridFill91;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptNative80,GridLayout91;
type TGridFill91=class(TGridLayout91)
 procedure FillEnds;
 procedure FillRect;
 procedure FillDiamond;
 procedure SetColumns(Value:Integer);
 procedure SetMode(Value:Byte);
 function IsChanged:Boolean;
 end;
implementation
procedure TGridFill91.FillEnds;
var Row,Col,I,Width:Integer;RightSide:Boolean;
begin
 Count:=0;Width:=ColumnBound-1;
 for Row:=0 to Rows-1 do begin
  RightSide:=False;Col:=0;
  for I:=ColumnBound-1 downto 0 do begin
   if RightSide then begin Cells[Row][Col]:=Owner.Item(Count);RightSide:=False;Inc(Col);end
   else begin Cells[Row][Width-Col]:=Owner.Item(Count);RightSide:=True;end;
   Inc(Count);if Owner.Count=Count then Exit;
  end;
 end;
end;
procedure TGridFill91.FillRect;begin FillEnds;end;
procedure TGridFill91.FillDiamond;
var Row,Col,Middle,Radius,Left,Right:Integer;
begin
 Count:=0;Radius:=0;Middle:=ColumnBound div 2;
 for Row:=0 to Rows-2 do begin
  Left:=Middle-Radius;if Left<0 then Left:=0;
  Right:=Middle+Radius;if Right>=ColumnBound then Right:=ColumnBound-1;
  for Col:=Left to Right do begin Cells[Row][Col]:=Owner.Item(Count);Inc(Count);if Count=Owner.Count then Exit;end;
  Inc(Radius);
 end;
 for Col:=0 to ColumnBound div 2 do begin
  Cells[Rows-1][Col]:=Owner.Item(Count);Inc(Count);if Count=Owner.Count then Exit;
  Cells[Rows-1][ColumnBound-1-Col]:=Owner.Item(Count);Inc(Count);if Count=Owner.Count then Exit;
 end;
end;
procedure TGridFill91.SetColumns(Value:Integer);
begin if Value<1 then Value:=1;if Value<>Columns then begin Dirty:=True;Columns:=Value;end;end;
procedure TGridFill91.SetMode(Value:Byte);
begin if Value<>RequestedMode then begin Dirty:=True;RequestedMode:=Value;end;end;
function TGridFill91.IsChanged:Boolean;
begin Result:=Dirty or(Owner.Count<>Count);end;
end.
