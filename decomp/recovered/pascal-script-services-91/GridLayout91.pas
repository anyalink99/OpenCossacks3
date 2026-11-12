unit GridLayout91;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptNative80,GridAlgorithms91;
type
 TGridRow91=array of TGameObjectView;
 TGridRows91=array of array of TGameObjectView;
 TGridObjectList91=class(TObject)
 Gap004:array[0..7]of Byte;Count:Integer;
 procedure Slot00;virtual;abstract;
 procedure Slot04;virtual;abstract;
 procedure Slot08;virtual;abstract;
 procedure Slot0C;virtual;abstract;
 procedure Slot10;virtual;abstract;
 procedure Slot14;virtual;abstract;
 procedure Slot18;virtual;abstract;
 procedure Slot1C;virtual;abstract;
 procedure Slot20;virtual;abstract;
 procedure Slot24;virtual;abstract;
 procedure Slot28;virtual;abstract;
 procedure Slot2C;virtual;abstract;
 procedure Slot30;virtual;abstract;
 procedure Slot34;virtual;abstract;
 procedure Slot38;virtual;abstract;
 procedure Slot3C;virtual;abstract;
 procedure Slot40;virtual;abstract;
 procedure Slot44;virtual;abstract;
 procedure Clear;virtual;abstract;
 function Add(Obj:TGameObjectView):Integer;
 function AddUnique(Obj:TGameObjectView):Integer;
 function Item(Index:Integer):TGameObjectView;
 procedure Move(Current,NewIndex:Integer);
 end;
 TGridLayout91=class(TObject)
 Cells:TGridRows91;Dirty,ForceUpdate:Boolean;Gap00A:array[0..1]of Byte;
 Count,Columns,ColumnBound,Rows:Integer;RequestedMode,LayoutMode:Byte;Gap01E:array[0..1]of Byte;
 Owner:TGroupView;Gap024:array[0..21]of Byte;Defrag:TDefragFlags;Gap03B:array[0..4]of Byte;
 MaxColumn,MaxRow,Reserved048:Integer;ChangedCol0,ChangedRow0,ChangedCol1,ChangedRow1:Integer;Items:TGridObjectList91;
 function FindCell(Obj:TGameObjectView):TSmallCell;
 procedure FillAlternating;
 procedure ReflectWidth;
 procedure ReflectHeight;
 function NeedsVertical:Boolean;
 function NeedsHorizontal:Boolean;
 procedure Remove(Obj:TGameObjectView);
 procedure EnsureBuilt;
 procedure CompactVertical;
 procedure CompactHorizontal;
 function NativeNeedsRebuild:Boolean;
 procedure NativeRebuild(Kind:Byte;Width:Integer);
 end;
function GridCellPair91(Col,Row:SmallInt):TSmallCell;
implementation
uses SysUtils;
function TGridObjectList91.AddUnique(Obj:TGameObjectView):Integer;begin raise Exception.Create('Retained existing Pascal list AddUnique');end;
procedure TGridObjectList91.Move(Current,NewIndex:Integer);begin raise Exception.Create('Retained existing Pascal native object list Move');end;
function TGridObjectList91.Add(Obj:TGameObjectView):Integer;begin raise Exception.Create('Retained native nonowning object list Add boundary');end;
function TGridObjectList91.Item(Index:Integer):TGameObjectView;begin raise Exception.Create('Retained native nonowning object list Item boundary');end;
function GridCellPair91(Col,Row:SmallInt):TSmallCell;begin Result.Col:=Col;Result.Row:=Row;end;
function TGridLayout91.NativeNeedsRebuild:Boolean;begin raise Exception.Create('Retained native rebuild predicate');end;
procedure TGridLayout91.NativeRebuild(Kind:Byte;Width:Integer);begin raise Exception.Create('Retained native grid allocation/build boundary');end;
procedure TGridLayout91.EnsureBuilt;
begin if ForceUpdate or NativeNeedsRebuild or(Defrag<>[])then NativeRebuild(RequestedMode,Columns);end;
function TGridLayout91.FindCell(Obj:TGameObjectView):TSmallCell;
var Row,Col:Integer;
begin
 for Row:=Rows-1 downto 0 do for Col:=ColumnBound-1 downto 0 do if Cells[Row][Col]=Obj then begin Result:=GridCellPair91(Col,Row);Exit;end;
 Result:=GridCellPair91(-1,-1);
end;
procedure TGridLayout91.FillAlternating;
var Row,Col:Integer;FirstColumn:Boolean;
begin
 Count:=0;FirstColumn:=True;
 for Row:=0 to Rows-1 do begin
  if FirstColumn then Col:=0 else Col:=1;
  while Col<ColumnBound do begin
   Cells[Row][Col]:=Owner.Item(Count);Inc(Col,2);Inc(Count);
   if Owner.Count=Count then Exit;
  end;
  FirstColumn:=not FirstColumn;
 end;
end;
procedure TGridLayout91.ReflectWidth;
var Row,Col,MaxCol:Integer;Temp:TGameObjectView;
begin
 MaxCol:=ColumnBound-1;
 for Col:=MaxCol div 2 downto 0 do for Row:=Rows-1 downto 0 do begin
  Temp:=Cells[Row][Col];Cells[Row][Col]:=Cells[Row][MaxCol-Col];Cells[Row][MaxCol-Col]:=Temp;
  if Cells[Row][Col]<>nil then TGridObjectCache91(Cells[Row][Col]).CachedCell:=GridCellPair91(Col,Row);
  if Cells[Row][MaxCol-Col]<>nil then TGridObjectCache91(Cells[Row][MaxCol-Col]).CachedCell:=GridCellPair91(MaxCol-Col,Row);
 end;
end;
procedure TGridLayout91.ReflectHeight;
var Row,Col,MaxRow:Integer;Temp:TGameObjectView;
begin
 MaxRow:=Rows-1;
 for Col:=ColumnBound-1 downto 0 do for Row:=MaxRow div 2 downto 0 do begin
  Temp:=Cells[Row][Col];Cells[Row][Col]:=Cells[MaxRow-Row][Col];Cells[MaxRow-Row][Col]:=Temp;
  if Cells[Row][Col]<>nil then TGridObjectCache91(Cells[Row][Col]).CachedCell:=GridCellPair91(Col,Row);
  if Cells[MaxRow-Row][Col]<>nil then TGridObjectCache91(Cells[MaxRow-Row][Col]).CachedCell:=GridCellPair91(Col,MaxRow-Row);
 end;
 if LayoutMode<>1 then CompactVertical;
end;
function TGridLayout91.NeedsVertical:Boolean;
var Col,Row:Integer;
begin
 Result:=False;
 if(LayoutMode=0)or(LayoutMode=2)then begin
  if Rows>1 then for Col:=0 to ColumnBound-1 do if(Cells[0][Col]=nil)and(Cells[1][Col]<>nil)then begin Result:=True;Exit;end;
 end else if LayoutMode=3 then begin
  if Rows>2 then for Col:=0 to ColumnBound-1 do if(Cells[0][Col]=nil)and(Cells[2][Col]<>nil)then begin Result:=True;Exit;end;
 end else if LayoutMode=1 then begin
  for Col:=0 to ColumnBound-1 do begin Row:=Abs(ColumnBound div 2-Col);
   if(Row<Rows)and(Cells[Row][Col]=nil)and(Cells[Row+1][Col]<>nil)then begin Result:=True;Exit;end;
  end;
 end else if LayoutMode=4 then begin end;
end;
function TGridLayout91.NeedsHorizontal:Boolean;
var Row,Col,Middle,LastRow,LastCol:Integer;
begin
 Result:=False;LastRow:=MaxRow;LastCol:=MaxColumn;Middle:=LastCol div 2;
 if Middle>=0 then begin
  if(LayoutMode=0)or(LayoutMode=2)then begin
   for Row:=0 to LastRow do for Col:=Middle downto 1 do if(Cells[Row][Col]=nil)and(Cells[Row][Col-1]<>nil)then begin Result:=True;Exit;end;
   for Row:=0 to LastRow do for Col:=Middle to LastCol-1 do if(Cells[Row][Col]=nil)and(Cells[Row][Col+1]<>nil)then begin Result:=True;Exit;end;
  end else if LayoutMode=3 then begin
   for Row:=0 to LastRow do for Col:=Middle downto 2 do if(Cells[Row][Col]=nil)and(Cells[Row][Col-1]<>nil)then begin Result:=True;Exit;end;
   for Row:=0 to LastRow do for Col:=Middle to LastCol-2 do if(Cells[Row][Col]=nil)and(Cells[Row][Col+1]<>nil)then begin Result:=True;Exit;end;
  end else if LayoutMode=1 then begin
   for Row:=0 to LastRow do for Col:=Middle downto 1 do if(Cells[Row][Col]=nil)and(Cells[Row][Col-1]<>nil)then begin Result:=True;Exit;end;
   for Row:=0 to LastRow do for Col:=Middle to LastCol-1 do if(Cells[Row][Col]=nil)and(Cells[Row][Col+1]<>nil)then begin Result:=True;Exit;end;
  end else if LayoutMode=4 then begin end;
 end;
end;
procedure TGridLayout91.Remove(Obj:TGameObjectView);
var Cached:TSmallCell;Row,Col:Integer;
begin
 Cached:=TGridObjectCache91(Obj).CachedCell;
 if(Cached.Col>=0)and(Cached.Col<ColumnBound)and(Cached.Row>=0)and(Cached.Row<Rows)and(Cells[Cached.Row][Cached.Col]=Obj)then begin
  Cells[Cached.Row][Cached.Col]:=nil;Dec(Count);Dirty:=True;ChangedCol0:=-1;ChangedRow0:=-1;ChangedCol1:=-1;ChangedRow1:=-1;
 end else begin
  for Col:=ColumnBound-1 downto 0 do for Row:=Rows-1 downto 0 do if Cells[Row][Col]=Obj then begin
   Cells[Row][Col]:=nil;Dec(Count);Dirty:=True;ChangedCol0:=-1;ChangedRow0:=-1;ChangedCol1:=-1;ChangedRow1:=-1;Exit;
  end;
 end;
end;

procedure TGridLayout91.CompactVertical;
var Col,Parity,Row,Bottom,LastRow,Aux,NonEmpty:Integer;
begin
 if(LayoutMode=2)or(LayoutMode=3)then begin
  ChangedCol0:=-1;ChangedRow0:=-1;ChangedCol1:=-1;ChangedRow1:=-1;
  LastRow:=MaxRow;Aux:=MaxColumn;Items.Clear;Parity:=0;
  if LayoutMode=3 then begin
   for Col:=0 to Aux do begin
    NonEmpty:=0;for Row:=0 to LastRow do if Cells[Row][Col]<>nil then Inc(NonEmpty);
    if NonEmpty=(Rows+1)div 2 then begin if Col mod 2=0 then Parity:=0 else Parity:=1;Break;end;
   end;
  end;
  for Col:=0 to Aux do begin
   if LayoutMode=2 then begin
    Row:=0;Bottom:=LastRow;
    repeat
     if Cells[Row][Col]<>nil then Inc(Row) else begin
      for Aux:=Row to LastRow-1 do begin
       Cells[Aux][Col]:=Cells[Aux+1][Col];
       if Cells[Aux][Col]<>nil then TGridObjectCache91(Cells[Aux][Col]).CachedCell:=GridCellPair91(Col,Aux);
      end;
      Cells[Bottom][Col]:=nil;Dec(Bottom);
     end;
    until Row>Bottom;
   end else if LayoutMode=3 then begin
    Items.Clear;
    for Row:=0 to LastRow do if Cells[Row][Col]<>nil then begin Items.Add(Cells[Row][Col]);Cells[Row][Col]:=nil;end;
    if Col mod 2=0 then Aux:=Parity else Aux:=1-Parity;
    for Row:=0 to Items.Count-1 do begin
     Cells[Row*2+Aux][Col]:=Items.Item(Row);
     TGridObjectCache91(Cells[Row*2+Aux][Col]).CachedCell:=GridCellPair91(Col,SmallInt(Row)*2+Aux);
    end;
   end;
  end;
 end;
end;

procedure TGridLayout91.CompactHorizontal;
var Aux,Row,Index,Top,Bottom,LastCol,LastRow:Integer;
begin
 if(LayoutMode=2)or(LayoutMode=3)then begin
  ChangedCol0:=-1;ChangedRow0:=-1;ChangedCol1:=-1;ChangedRow1:=-1;Items.Clear;
  LastRow:=MaxRow;LastCol:=MaxColumn;
  if LastCol>=0 then for Row:=0 to LastRow do begin
   if LayoutMode=2 then begin
    Index:=LastCol div 2;Top:=0;
    repeat
     if Cells[Row][Index]<>nil then Dec(Index) else begin
      for Aux:=Index downto 1 do begin
       Cells[Row][Aux]:=Cells[Row][Aux-1];
       if Cells[Row][Aux]<>nil then TGridObjectCache91(Cells[Row][Aux]).CachedCell:=GridCellPair91(Aux,Row);
      end;
      Cells[Row][Top]:=nil;Inc(Top);
     end;
    until Top>Index;
    Index:=LastCol div 2;Bottom:=LastCol;
    repeat
     if Cells[Row][Index]<>nil then Inc(Index) else begin
      for Aux:=Index to LastCol-1 do begin
       Cells[Row][Aux]:=Cells[Row][Aux+1];
       if Cells[Row][Aux]<>nil then TGridObjectCache91(Cells[Row][Aux]).CachedCell:=GridCellPair91(Aux,Row);
      end;
      Cells[Row][Bottom]:=nil;Dec(Bottom);
     end;
    until Index>Bottom;
   end;
   if LayoutMode=3 then begin
    for Index:=LastCol div 2 downto 0 do if Cells[Row][Index]<>nil then begin Items.Add(Cells[Row][Index]);Cells[Row][Index]:=nil;end;
    Aux:=LastCol div 2;if(Aux mod 2+Row)mod 2<>0 then Dec(Aux);
    for Index:=0 to Items.Count-1 do begin
     Cells[Row][Aux-Index*2]:=Items.Item(Index);
     TGridObjectCache91(Cells[Row][Aux-Index*2]).CachedCell:=GridCellPair91(Aux-Index*2,Row);
    end;
    Items.Clear;
    for Index:=LastCol div 2 to LastCol do if Cells[Row][Index]<>nil then begin Items.Add(Cells[Row][Index]);Cells[Row][Index]:=nil;end;
    Aux:=LastCol div 2;if(Aux mod 2+Row)mod 2<>0 then Inc(Aux);
    for Index:=0 to Items.Count-1 do begin
     Cells[Row][Index*2+Aux]:=Items.Item(Index);
     TGridObjectCache91(Cells[Row][Index*2+Aux]).CachedCell:=GridCellPair91(Index*2+Aux,Row);
    end;
    Items.Clear;
   end;
  end;
 end;
end;
end.
