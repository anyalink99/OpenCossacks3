unit GridPlacement91;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptNative80,GridLayout91;
type TGridTagObject91=class(TObject)
 Reserved004:array[0..7]of Byte;GridTag:Integer;
 function NativeGridPriority:Integer;
 end;
 TGridPlacementFrame91=class(TGridLayout91)
 procedure CarrierFrame(Obj:TGridTagObject91);
 end;
var InvalidGridTag91:Integer=-1;VisitedGridTag91:Integer=-65538;
procedure NativeGridAssert91(Condition:Boolean;Message:AnsiString);
implementation
uses SysUtils;
procedure NativeGridAssert91(Condition:Boolean;Message:AnsiString);begin raise Exception.Create('Retained native engine assertion boundary');end;
function TGridTagObject91.NativeGridPriority:Integer;begin raise Exception.Create('Retained native grid priority boundary');end;
procedure TGridPlacementFrame91.CarrierFrame(Obj:TGridTagObject91);
var Row:Integer;
 procedure Place(var Row:Integer;Obj:TGridTagObject91;BothSides:Boolean);
 var Col:Integer;Other:TGridTagObject91;Priority:Integer;Saved:TSmallCell;
 begin
  NativeGridAssert91(True,'');
  if Obj.GridTag<>VisitedGridTag91 then begin
   Priority:=Obj.NativeGridPriority;Obj.GridTag:=VisitedGridTag91;Saved:=FindCell(TGameObjectView(Obj));
   while True do begin
    if(Row<0)or(Row>=Rows)then Exit;
    if(Row=0)or BothSides then begin
     for Col:=ColumnBound div 2 downto 0 do begin
      Other:=TGridTagObject91(Cells[Row][Col]);
      if Other=Obj then Exit;
      if Other<>nil then begin
       if Other.NativeGridPriority<Priority then begin
        Cells[Saved.Row][Saved.Col]:=TGameObjectView(Other);Other.GridTag:=InvalidGridTag91;
        Cells[Row][Col]:=TGameObjectView(Obj);Exit;
       end;
       if Other.NativeGridPriority=Priority then Other.GridTag:=VisitedGridTag91;
      end;
      Other:=TGridTagObject91(Cells[Row][ColumnBound-1-Col]);
      if Other=Obj then Exit;
      if Other<>nil then begin
       if Other.NativeGridPriority<Priority then begin
        Cells[Saved.Row][Saved.Col]:=TGameObjectView(Other);Other.GridTag:=InvalidGridTag91;
        Cells[Row][ColumnBound-1-Col]:=TGameObjectView(Obj);Exit;
       end;
       if Other.NativeGridPriority=Priority then Other.GridTag:=VisitedGridTag91;
      end;
     end;
    end else begin
     for Col:=0 to ColumnBound div 2 do begin
      Other:=TGridTagObject91(Cells[Row][Col]);
      if Other=Obj then Exit;
      if Other<>nil then begin
       if Other.NativeGridPriority<Priority then begin
        Cells[Saved.Row][Saved.Col]:=TGameObjectView(Other);Other.GridTag:=InvalidGridTag91;
        Cells[Row][Col]:=TGameObjectView(Obj);Exit;
       end;
       if Other.NativeGridPriority=Priority then Other.GridTag:=VisitedGridTag91;
      end;
      Other:=TGridTagObject91(Cells[Row][ColumnBound-1-Col]);
      if Other=Obj then Exit;
      if Other<>nil then begin
       if Other.NativeGridPriority<Priority then begin
        Cells[Saved.Row][Saved.Col]:=TGameObjectView(Other);Other.GridTag:=InvalidGridTag91;
        Cells[Row][ColumnBound-1-Col]:=TGameObjectView(Obj);Exit;
       end;
       if Other.NativeGridPriority=Priority then Other.GridTag:=VisitedGridTag91;
      end;
     end;
    end;
    Inc(Row);
   end;
  end;
 end;
begin
 Row:=0;Place(Row,Obj,True);
 raise Exception.Create('ABI donor only: native grid rebuild parent retains ownership; do not invoke this carrier');
end;
end.
