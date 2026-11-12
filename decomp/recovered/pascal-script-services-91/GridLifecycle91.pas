unit GridLifecycle91;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptNative80,GridLayout91;
type TGridLifecycle91=class(TGridLayout91)
 procedure Clear;
 procedure Initialize(RowCount,ColumnCount:Integer);
 function NativeRows(Width:Integer):Integer;
 end;
function NativeRound91(Value:Single):Integer;
implementation
uses SysUtils;
function NativeRound91(Value:Single):Integer;begin raise Exception.Create('Retained native Single rounding');end;
function TGridLifecycle91.NativeRows(Width:Integer):Integer;begin raise Exception.Create('Retained native grid row calculation');end;
procedure TGridLifecycle91.Clear;
begin Items.Clear;ChangedCol0:=-1;ChangedRow0:=-1;ChangedCol1:=-1;ChangedRow1:=-1;Cells:=nil;ColumnBound:=0;Rows:=0;Count:=0;Dirty:=True;ForceUpdate:=False;end;
procedure TGridLifecycle91.Initialize(RowCount,ColumnCount:Integer);
var Total:Integer;
begin
 Clear;Total:=Owner.Count;Count:=Total;ColumnBound:=ColumnCount;Rows:=RowCount;
 if Total>ColumnBound*Rows then begin ColumnBound:=NativeRound91(Total/Rows);Rows:=NativeRows(ColumnBound);end;
 SetLength(Cells,Rows,ColumnBound);Columns:=ColumnBound;LayoutMode:=RequestedMode;
end;
end.
