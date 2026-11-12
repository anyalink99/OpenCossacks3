unit GridSort91;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptNative80,GridLayout91;
type TGridSortObject91=class(TObject)
 Reserved004:array[0..151]of Byte;SortValue:Single;
 function AbsolutePosition:TVector4;
 end;
 TGridSortFrame91=class(TGridLayout91)
 procedure Rebuild(A,B,C,D:Single);
 function NativeRows(Width:Integer):Integer;
 end;
function NativeAffine91(const Value:TVector4):TVector3;
function NativeSubtract91(const A,B:TVector3):TVector3;
function NativeDot91(const A,B:TVector3):Single;
function NativeMake91(X,Y,Z:Single):TVector3;
procedure NativeNormalize91(var Value:TVector3);
function NativeRotateY91(const Value:TVector3;Angle:Single):TVector3;
procedure NativeNegate91(var Value:TVector3);
function NativeGridRound91(Value:Single):Integer;
implementation
uses SysUtils;
function NativeMake91(X,Y,Z:Single):TVector3;begin raise Exception.Create('Retained existing Pascal affine constructor');end;
procedure NativeNormalize91(var Value:TVector3);begin raise Exception.Create('Retained existing Pascal vector normalize');end;
function NativeRotateY91(const Value:TVector3;Angle:Single):TVector3;begin raise Exception.Create('Retained existing Pascal rotateY');end;
procedure NativeNegate91(var Value:TVector3);begin raise Exception.Create('Retained native vector negate');end;
function NativeGridRound91(Value:Single):Integer;begin raise Exception.Create('Retained native Single rounding');end;
function TGridSortFrame91.NativeRows(Width:Integer):Integer;begin raise Exception.Create('Retained native grid row calculation');end;

function TGridSortObject91.AbsolutePosition:TVector4;begin raise Exception.Create('Retained existing Pascal absolute position');end;
function NativeAffine91(const Value:TVector4):TVector3;begin raise Exception.Create('Retained existing Pascal affine conversion');end;
function NativeSubtract91(const A,B:TVector3):TVector3;begin raise Exception.Create('Retained existing Pascal vector subtraction');end;
function NativeDot91(const A,B:TVector3):Single;begin raise Exception.Create('Retained existing Pascal dot product');end;
procedure TGridSortFrame91.Rebuild(A,B,C,D:Single);
var Temp,J,K:Integer;Origin:TVector3;I,Total:Integer;HasDirection:Boolean;Direction,Perpendicular:TVector3;
 procedure SortRange(Left,Right:Integer;Direction:TVector3);
 var I:Integer;Key:Single;Low,High,Middle:Integer;Obj:TGridSortObject91;Projected:TVector3;
 begin
  if Left<0 then Left:=0;
  if Right>=Items.Count then Right:=Items.Count-1;
  for I:=Left to Right do begin
   Obj:=TGridSortObject91(Items.Item(I));
   Projected:=NativeSubtract91(NativeAffine91(Obj.AbsolutePosition),Origin);
   Projected.Y:=0;Obj.SortValue:=NativeDot91(Projected,Direction);
  end;
  for I:=Left+1 to Right do begin
   Low:=Left;High:=I-1;Key:=TGridSortObject91(Items.Item(I)).SortValue;
   while High>Low do begin
    Middle:=Low+(High-Low)div 2;
    if TGridSortObject91(Items.Item(Middle)).SortValue>Key then High:=Middle-1 else Low:=Middle+1;
   end;
   if TGridSortObject91(Items.Item(Low)).SortValue>Key then Items.Move(I,Low)else Items.Move(I,Low+1);
  end;
 end;
begin
 Direction:=NativeMake91(C,0,D);HasDirection:=VectorLength(Direction)>1E-6;
 Total:=Owner.Count;Count:=Total;J:=Columns;ColumnBound:=J;Rows:=NativeRows(J);
 if ColumnBound*Rows<Total then begin ColumnBound:=NativeGridRound91(Total/Rows);Rows:=NativeRows(ColumnBound);end
 else if ColumnBound>Total then begin ColumnBound:=Owner.Count;Rows:=1;end;
 SetLength(Cells,Rows,ColumnBound);Columns:=ColumnBound;
 NativeNormalize91(Direction);Perpendicular:=NativeRotateY91(Direction,-Pi/2);Origin:=NativeMake91(A,0,B);
 Items.Clear;for I:=0 to Total-1 do Items.AddUnique(Owner.Item(I));
 if HasDirection then SortRange(0,Total-1,Perpendicular);
 for I:=0 to Rows-1 do for J:=0 to ColumnBound-1 do Cells[I][J]:=nil;
 K:=0;NativeNegate91(Direction);
 for I:=0 to ColumnBound-1 do begin
  if I>0 then Temp:=Rows else Temp:=Total-Rows*(ColumnBound-1);
  if HasDirection then SortRange(K,K+Temp-1,Direction);
  for J:=Rows-Temp to Rows-1 do begin if K<Total then Cells[J][I]:=Items.Item(K);Inc(K);end;
  if K>=Total then Exit;
 end;
end;
end.
