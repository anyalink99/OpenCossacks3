unit GridAlgorithms91;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptNative80;
type TGridObjectCache91=class(TObject)
Reserved004:array[0..7]of Byte;CachedCell:TSmallCell;
end;
TGridAlgorithms91=class(TGroupGridView)
function Nearest(Row,Col:Integer;RowNearest,ColNearest:Boolean):TGameObjectView;
function GridItem(Row,Col:Integer):TGameObjectView;
function IsInRow(Obj:TGameObjectView;Index:Integer):Boolean;
function IsInCol(Obj:TGameObjectView;Index:Integer):Boolean;
function Cell(Obj:TGameObjectView):TSmallCell;reintroduce;
function NativeFindCell(Obj:TGameObjectView):TSmallCell;
end;
function NativeCellPair(Col,Row:Integer):TSmallCell;
implementation
uses SysUtils;
function NativeCellPair(Col,Row:Integer):TSmallCell;begin raise Exception.Create('Retained native packed cell pair boundary');end;
function TGridAlgorithms91.NativeFindCell(Obj:TGameObjectView):TSmallCell;begin raise Exception.Create('Retained native grid cell search boundary');end;
function TGridAlgorithms91.Nearest(Row,Col:Integer;RowNearest,ColNearest:Boolean):TGameObjectView;
var I,First,Last:Integer;RowCandidate,ColCandidate:TGameObjectView;RowCell,ColCell:TSmallCell;
begin
 Result:=nil;
 if Row>=Rows then begin if not RowNearest then Exit;Row:=Rows-1;end;
 if Col>=Reserved14 then begin if not ColNearest then Exit;Col:=Reserved14-1;end;
 if Row<0 then begin if not RowNearest then Exit;Row:=0;end;
 if Col<0 then begin if not ColNearest then Exit;Col:=0;end;
 Result:=Cells^[Row]^[Col];
 if Result<>nil then Exit;
 if RowNearest then begin
  First:=Row;Last:=Row;
  for I:=Row downto 0 do if Cells^[I]^[Col]<>nil then begin First:=I;Break;end;
  for I:=Row to Rows do if Cells^[I]^[Col]<>nil then begin Last:=I;Break;end;
  if (Cells^[First]^[Col]<>nil)and(Cells^[Last]^[Col]=nil)then RowCandidate:=Cells^[First]^[Col]
  else if(Cells^[First]^[Col]=nil)and(Cells^[Last]^[Col]<>nil)then RowCandidate:=Cells^[Last]^[Col]
  else if(Cells^[First]^[Col]<>nil)and(Cells^[Last]^[Col]<>nil)then begin
   if Row-First>Last-Row then RowCandidate:=Cells^[Last]^[Col] else RowCandidate:=Cells^[First]^[Col];
  end;
 end;
 if ColNearest then begin
  First:=Col;Last:=Col;
  for I:=Col downto 0 do if Cells^[Row]^[I]<>nil then begin First:=I;Break;end;
  for I:=Col to Reserved14 do if Cells^[Row]^[I]<>nil then begin Last:=I;Break;end;
  if(Cells^[Row]^[First]<>nil)and(Cells^[Row]^[Last]=nil)then ColCandidate:=Cells^[Row]^[First]
  else if(Cells^[Row]^[First]=nil)and(Cells^[Row]^[Last]<>nil)then ColCandidate:=Cells^[Row]^[Last]
  else if(Cells^[Row]^[First]<>nil)and(Cells^[Row]^[Last]<>nil)then begin
   if Col-First>Last-Col then ColCandidate:=Cells^[Row]^[Last] else ColCandidate:=Cells^[Row]^[First];
  end;
 end;
 if(ColCandidate<>nil)or(RowCandidate<>nil)then begin
  if(ColCandidate<>nil)and(RowCandidate<>nil)then begin
   ColCell:=Cell(ColCandidate);RowCell:=Cell(RowCandidate);
   if Abs(ColCell.Row-Col)>Abs(RowCell.Col-Row)then Result:=RowCandidate else Result:=ColCandidate;
  end else if ColCandidate<>nil then Result:=ColCandidate else Result:=RowCandidate;
 end;
end;

function TGridAlgorithms91.GridItem(Row,Col:Integer):TGameObjectView;
begin Result:=nil;if(Row<Rows)and(Row>=0)and(Col<Reserved14)and(Col>=0)then Result:=Cells^[Row]^[Col];end;
function TGridAlgorithms91.IsInRow(Obj:TGameObjectView;Index:Integer):Boolean;
var I:Integer;Cached:TSmallCell;
begin
 Result:=False;Cached:=TGridObjectCache91(Obj).CachedCell;
 if(Cached.Col>=0)and(Cached.Col<Reserved14)and(Cached.Row>=0)and(Cached.Row<Rows)and(Cells^[Cached.Row]^[Cached.Col]=Obj)then begin Result:=Index=Cached.Row;Exit;end;
 if(Index>=0)and(Index<Rows)then for I:=Reserved14-1 downto 0 do
 if Cells^[Index]^[I]=Obj then begin TGridObjectCache91(Cells^[Index]^[I]).CachedCell:=NativeCellPair(I,Index);Result:=True;Exit;end;
end;
function TGridAlgorithms91.IsInCol(Obj:TGameObjectView;Index:Integer):Boolean;
var I:Integer;Cached:TSmallCell;
begin
 Result:=False;Cached:=TGridObjectCache91(Obj).CachedCell;
 if(Cached.Col>=0)and(Cached.Col<Reserved14)and(Cached.Row>=0)and(Cached.Row<Rows)and(Cells^[Cached.Row]^[Cached.Col]=Obj)then begin Result:=Index=Cached.Col;Exit;end;
 if(Index>=0)and(Index<Reserved14)then for I:=Rows-1 downto 0 do
 if Cells^[I]^[Index]=Obj then begin TGridObjectCache91(Cells^[I]^[Index]).CachedCell:=NativeCellPair(Index,I);Result:=True;Exit;end;
end;
function TGridAlgorithms91.Cell(Obj:TGameObjectView):TSmallCell;
begin
 Result:=TGridObjectCache91(Obj).CachedCell;
 if not((Result.Col>=0)and(Result.Col<Reserved14)and(Result.Row>=0)and(Result.Row<Rows)and(Cells^[Result.Row]^[Result.Col]=Obj))then begin Result:=NativeFindCell(Obj);TGridObjectCache91(Obj).CachedCell:=Result;end;
end;
end.
