unit C3TopologyGrid;
interface
uses SysUtils,Math;
{ Borrowed native views: never allocate/copy/finalize native objects through these
  stand-in classes. Native VMTs, inheritance and lifetime stay in the engine.
  Only the explicit CPU fixtures own instances/arrays declared here. }
type
 TVector=record X,Y,Z:Single;end;TGridPoint=record X,Y:Integer;end;
 TCell=class
 Gap004:array[0..7]of Byte;Count:Integer;Gap010:array[0..11]of Byte;Height:Integer;
 procedure Add(Item:Pointer);procedure Delete(Index:Integer);
 end;
 TCellRow=array of TCell;TWorldCells=array of TCellRow;
 TPathCell=record Value,Cost:Integer;Closed:Boolean;Direction:Byte;Padding:Word;end;
 TPathRow=array of TPathCell;TPathCells=array of TPathRow;
 TDirtyCell=record Changed:Boolean;Other:Byte;end;TDirtyRow=array of TDirtyCell;TDirtyCells=array of TDirtyRow;
 TIntRow=array of Integer;TIntGrid=array of TIntRow;TLevels=array of TIntGrid;
 TProfile=record Limit:Integer;Mode:Boolean;Padding:array[0..2]of Byte;Levels:TLevels;end;
 TProfiles=array of TProfile;
 TContext=class
 Gap004:array[0..15]of Byte;Limit:Integer;Gap018:array[0..15]of Byte;Mode:Boolean;
 function Passable(X,Y:Integer):Boolean;
 end;
 TWorld=class
 Width,Height:Integer;Cells:TWorldCells;Paths:TPathCells;Scale:Word;Gap016:array[0..5]of Byte;TileSize:Integer;Dirty:TDirtyCells;
 Gap024:array[0..47]of Byte;Context:TContext;Gap058:array[0..11]of Byte;NeedsUpdate:Boolean;Gap065:array[0..2]of Byte;Profiles:TProfiles;
 procedure WorldToGrid(const Point:TVector;var Grid:TGridPoint);
 procedure CellToWorld(Y,X:Integer;var Point:TVector);
 procedure GridToWorld(const Grid:TGridPoint;var Point:TVector);
 function GridWidth:Integer;function GridHeight:Integer;
 procedure ResetDirty;procedure ResetRect(First,Last,Top,Bottom:Integer);
 procedure HeightDelta(X,Y,NewHeight:Integer);
 procedure ObjectDelta(X,Y:Integer;Item:Pointer;Adding:Boolean);
 procedure Accumulate(Profile,X,Y,Delta:Integer);
 procedure Rebuild(Profile:Integer);procedure RebuildAll;
 end;
type TGridOperation=(goPassable,goAdd,goDelete);
 TGridHook=function(Operation:TGridOperation;Instance:Pointer;A,B:Integer):Boolean;
var GridModels:Boolean=False;GridHook:TGridHook;GridModelCalls:Integer;
function GridRound(Value:Single):Integer;
function FloatInRange(Value,Low,High:Single):Boolean;
implementation
procedure Gate;begin if not GridModels then raise Exception.Create('Retained native grid boundary');Inc(GridModelCalls);end;
function Model(Operation:TGridOperation;Instance:Pointer;A,B:Integer):Boolean;
begin Gate;if not Assigned(GridHook)then raise Exception.Create('Missing grid model');Result:=GridHook(Operation,Instance,A,B);end;
function GridRound(Value:Single):Integer;begin Gate;Result:=Floor(Value);end;
function FloatInRange(Value,Low,High:Single):Boolean;begin Gate;Result:=(Value>=Low)and(Value<=High);end;
function TContext.Passable(X,Y:Integer):Boolean;begin Result:=Model(goPassable,Self,X,Y);end;
procedure TCell.Add(Item:Pointer);begin Model(goAdd,Self,Integer(Item),0);end;
procedure TCell.Delete(Index:Integer);begin Model(goDelete,Self,Index,0);end;
procedure TWorld.WorldToGrid(const Point:TVector;var Grid:TGridPoint);
begin Grid.X:=GridRound(2*Point.X)+Width div 2;Grid.Y:=GridRound(2*Point.Z)+Height div 2;end;
procedure TWorld.CellToWorld(Y,X:Integer;var Point:TVector);
begin Point.X:=X*0.5-Width div 4+0.25;Point.Y:=0;Point.Z:=Y*0.5-Height div 4+0.25;end;
procedure TWorld.GridToWorld(const Grid:TGridPoint;var Point:TVector);
begin Point.X:=Grid.X*0.5-Width div 4+0.25;Point.Y:=0;Point.Z:=Grid.Y*0.5-Height div 4+0.25;end;
function TWorld.GridWidth:Integer;begin Result:=Width div Scale;end;
function TWorld.GridHeight:Integer;begin Gate;Result:=Height div Scale;end;
procedure TWorld.ResetDirty;
var I,J,X,Y,BaseY,BaseX,N:Integer;
begin N:=GridWidth div TileSize;
for I:=GridHeight div TileSize-1 downto 0 do
 for J:=N-1 downto 0 do if Dirty[I,J].Changed then begin
 BaseY:=TileSize*I;BaseX:=TileSize*J;
 for Y:=TileSize-1 downto 0 do for X:=TileSize-1 downto 0 do with Paths[BaseY+Y,BaseX+X]do
 if Cost<>-2 then begin Cost:=$7FFF;Closed:=False;Direction:=8;end;
 Dirty[I,J].Changed:=False;end;
end;
procedure TWorld.ResetRect(First,Last,Top,Bottom:Integer);
var I,J:Integer;
begin for I:=Top to Bottom do for J:=First to Last do
if FloatInRange(I,0,Width-1)and FloatInRange(J,0,Height-1)then
if Cells[I,J].Height>1 then Paths[I,J].Cost:=-2 else Paths[I,J].Cost:=$7FFF;end;
procedure TWorld.HeightDelta(X,Y,NewHeight:Integer);
var I,OldLimit,Delta,OldHeight:Integer;OldMode:Boolean;
begin if High(Profiles)>0 then begin
OldHeight:=Cells[X,Y].Height;OldLimit:=Context.Limit;OldMode:=Context.Mode;
for I:=0 to High(Profiles)do if (NewHeight-Profiles[I].Limit)*(OldHeight-Profiles[I].Limit)<=0 then
with Context do begin Limit:=Profiles[I].Limit;Mode:=Profiles[I].Mode;
if not Passable(Y,X)then Delta:=-1 else Delta:=0;
Cells[X,Y].Height:=NewHeight;if not Passable(Y,X)then Inc(Delta);
if Delta<>0 then Accumulate(I,Y,X,Delta);Cells[X,Y].Height:=OldHeight;end;
Context.Limit:=OldLimit;Context.Mode:=OldMode;end;end;
procedure TWorld.ObjectDelta(X,Y:Integer;Item:Pointer;Adding:Boolean);
var I,OldLimit,Delta:Integer;OldMode:Boolean;
begin if High(Profiles)>0 then begin OldLimit:=Context.Limit;OldMode:=Context.Mode;
for I:=0 to High(Profiles)do with Context do begin Limit:=Profiles[I].Limit;Mode:=Profiles[I].Mode;
if not Passable(Y,X)then begin if Adding then Delta:=-1 else Delta:=1;end else Delta:=0;
Cells[X,Y].Add(Item);
if not Passable(Y,X)then begin if Adding then Inc(Delta)else Dec(Delta);end;
Cells[X,Y].Delete(Cells[X,Y].Count-1);
if Delta<>0 then Accumulate(I,Y,X,Delta);end;
Context.Limit:=OldLimit;Context.Mode:=OldMode;end;end;
procedure TWorld.Accumulate(Profile,X,Y,Delta:Integer);
var I,Factor,GX,GY:Integer;
begin Factor:=1;for I:=0 to High(Profiles[Profile].Levels)do begin
Factor:=Factor*2;GX:=X div Factor;GY:=Y div Factor;Inc(Profiles[Profile].Levels[I,GY,GX],Delta);end;end;
procedure TWorld.Rebuild(Profile:Integer);
var I,J,K,OldLimit:Integer;OldMode:Boolean;
begin if(Profile>=0)and(Profile<=High(Profiles))then with Profiles[Profile]do begin
for I:=0 to High(Levels)do for J:=0 to High(Levels[I])do for K:=0 to High(Levels[I,J])do Levels[I,J,K]:=0;
OldLimit:=Context.Limit;OldMode:=Context.Mode;Context.Limit:=Limit;Context.Mode:=Mode;
for I:=0 to Width-1 do for J:=0 to Height-1 do if not Context.Passable(I,J)then Accumulate(Profile,I,J,1);
Context.Limit:=OldLimit;Context.Mode:=OldMode;end;NeedsUpdate:=False;end;
procedure TWorld.RebuildAll;
var I:Integer;begin for I:=0 to High(Profiles)do Rebuild(I);NeedsUpdate:=False;end;
end.
