unit BrushQueries92;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,TerrainQueries92;
type
TBrushCells92=class(TObject)
 Width,Height:Integer;
 function CenteredBounds(X,Y:Integer):Boolean;
 function Cell(X,Y:Integer):TTerrainTile92;
 procedure SetCell(X,Y:Integer;Value:TTerrainTile92);
 procedure RaiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
 procedure LowerTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
 procedure PlateauTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Reproduce:Boolean);
 procedure SmoothTerrain(X,Y:Integer;Round:Boolean;Radius:Byte);
 procedure NoiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
end;
TBrushOverlay92=class(TObject)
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
 procedure Slot48;virtual;abstract;
 procedure Slot4C;virtual;abstract;
 procedure Slot50;virtual;abstract;
 procedure Slot54;virtual;abstract;
 procedure Slot58;virtual;abstract;
 procedure Slot5C;virtual;abstract;
 procedure Slot60;virtual;abstract;
 procedure Slot64;virtual;abstract;
 procedure Slot68;virtual;abstract;
 procedure Slot6C;virtual;abstract;
 procedure Slot70;virtual;abstract;
 procedure Slot74;virtual;abstract;
 procedure Slot78;virtual;abstract;
 procedure Slot7C;virtual;abstract;
 procedure Slot80;virtual;abstract;
 procedure Slot84;virtual;abstract;
 procedure Slot88;virtual;abstract;
 procedure Slot8C;virtual;abstract;
 procedure Slot90;virtual;abstract;
 procedure Slot94;virtual;abstract;
 procedure Slot98;virtual;abstract;
 procedure Slot9C;virtual;abstract;
 procedure Changed;virtual;abstract;
end;
TBrushScene92=class(TObject)
 procedure RaiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
 procedure LowerTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
 procedure PlateauTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Reproduce:Boolean);
 procedure SmoothTerrain(X,Y:Integer;Round:Boolean;Radius:Byte);
 procedure NoiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
end;
TBrushQueries92=class(TObject)
 Gap004:array[0..$C3]of Byte;Cells:TBrushCells92;Overlay:TBrushOverlay92;Gap0D0:array[0..$17]of Byte;Scene:TBrushScene92;
 procedure RefreshBlock(X,Y:Integer);
 procedure RaiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
 procedure LowerTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
 procedure PlateauTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Reproduce:Boolean);
 procedure SmoothTerrain(X,Y:Integer;Round:Boolean;Radius:Byte);
 procedure NoiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
end;
implementation
function TBrushCells92.CenteredBounds(X,Y:Integer):Boolean;begin raise Exception.Create('Native centered bounds');end;
function TBrushCells92.Cell(X,Y:Integer):TTerrainTile92;begin raise Exception.Create('Native tile result');end;
procedure TBrushCells92.SetCell(X,Y:Integer;Value:TTerrainTile92);begin raise Exception.Create('Native tile write');end;
procedure TBrushQueries92.RefreshBlock(X,Y:Integer);begin raise Exception.Create('Native affected terrain block');end;
procedure TBrushCells92.RaiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);begin raise Exception.Create('Native brush TBrushCells92.RaiseTerrain');end;
procedure TBrushScene92.RaiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);begin raise Exception.Create('Native brush TBrushScene92.RaiseTerrain');end;
procedure TBrushQueries92.RaiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
var I,J,NX,NY:Integer;Tile:TTerrainTile92;
begin
 if(Cells<>nil)and(Overlay<>nil)then begin
  Cells.RaiseTerrain(X,Y,Round,Radius,Delta);
  for I:=X-(Radius+1)to X+(Radius+1)do
   for J:=Y-(Radius+1)to Y+(Radius+1)do
    with Cells do
     if CenteredBounds(I,J)then begin
      NX:=Width div 2+I;NY:=-J+Height div 2;
      Tile:=Cell(NX,NY);Tile.Reserved[4]:=1;
      SetCell(NX,NY,Tile);RefreshBlock(NX,NY);
     end;
  Overlay.Changed;
  Scene.RaiseTerrain(X,Y,Round,Radius,Delta);
 end;
end;
procedure TBrushCells92.LowerTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);begin raise Exception.Create('Native brush TBrushCells92.LowerTerrain');end;
procedure TBrushScene92.LowerTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);begin raise Exception.Create('Native brush TBrushScene92.LowerTerrain');end;
procedure TBrushQueries92.LowerTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
var I,J,NX,NY:Integer;Tile:TTerrainTile92;
begin
 if(Cells<>nil)and(Overlay<>nil)then begin
  Cells.LowerTerrain(X,Y,Round,Radius,Delta);
  for I:=X-(Radius+1)to X+(Radius+1)do
   for J:=Y-(Radius+1)to Y+(Radius+1)do
    with Cells do
     if CenteredBounds(I,J)then begin
      NX:=Width div 2+I;NY:=-J+Height div 2;
      Tile:=Cell(NX,NY);Tile.Reserved[4]:=1;
      SetCell(NX,NY,Tile);RefreshBlock(NX,NY);
     end;
  Overlay.Changed;
  Scene.LowerTerrain(X,Y,Round,Radius,Delta);
 end;
end;
procedure TBrushCells92.PlateauTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Reproduce:Boolean);begin raise Exception.Create('Native brush TBrushCells92.PlateauTerrain');end;
procedure TBrushScene92.PlateauTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Reproduce:Boolean);begin raise Exception.Create('Native brush TBrushScene92.PlateauTerrain');end;
procedure TBrushQueries92.PlateauTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Reproduce:Boolean);
var I,J,NX,NY:Integer;Tile:TTerrainTile92;
begin
 if(Cells<>nil)and(Overlay<>nil)then begin
  Cells.PlateauTerrain(X,Y,Round,Radius,Reproduce);
  for I:=X-(Radius+1)to X+(Radius+1)do
   for J:=Y-(Radius+1)to Y+(Radius+1)do
    with Cells do
     if CenteredBounds(I,J)then begin
      NX:=Width div 2+I;NY:=-J+Height div 2;
      Tile:=Cell(NX,NY);Tile.Reserved[4]:=1;
      SetCell(NX,NY,Tile);RefreshBlock(NX,NY);
     end;
  Overlay.Changed;
  Scene.PlateauTerrain(X,Y,Round,Radius,Reproduce);
 end;
end;
procedure TBrushCells92.SmoothTerrain(X,Y:Integer;Round:Boolean;Radius:Byte);begin raise Exception.Create('Native brush TBrushCells92.SmoothTerrain');end;
procedure TBrushScene92.SmoothTerrain(X,Y:Integer;Round:Boolean;Radius:Byte);begin raise Exception.Create('Native brush TBrushScene92.SmoothTerrain');end;
procedure TBrushQueries92.SmoothTerrain(X,Y:Integer;Round:Boolean;Radius:Byte);
var I,J,NX,NY:Integer;Tile:TTerrainTile92;
begin
 if(Cells<>nil)and(Overlay<>nil)then begin
  Cells.SmoothTerrain(X,Y,Round,Radius);
  for I:=X-(Radius+1)to X+(Radius+1)do
   for J:=Y-(Radius+1)to Y+(Radius+1)do
    with Cells do
     if CenteredBounds(I,J)then begin
      NX:=Width div 2+I;NY:=-J+Height div 2;
      Tile:=Cell(NX,NY);Tile.Reserved[4]:=1;
      SetCell(NX,NY,Tile);RefreshBlock(NX,NY);
     end;
  Overlay.Changed;
  Scene.SmoothTerrain(X,Y,Round,Radius);
 end;
end;
procedure TBrushCells92.NoiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);begin raise Exception.Create('Native brush TBrushCells92.NoiseTerrain');end;
procedure TBrushScene92.NoiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);begin raise Exception.Create('Native brush TBrushScene92.NoiseTerrain');end;
procedure TBrushQueries92.NoiseTerrain(X,Y:Integer;Round:Boolean;Radius:Byte;Delta:Single);
var I,J,NX,NY:Integer;Tile:TTerrainTile92;
begin
 if(Cells<>nil)and(Overlay<>nil)then begin
  Cells.NoiseTerrain(X,Y,Round,Radius,Delta);
  for I:=X-(Radius+1)to X+(Radius+1)do
   for J:=Y-(Radius+1)to Y+(Radius+1)do
    with Cells do
     if CenteredBounds(I,J)then begin
      NX:=Width div 2+I;NY:=-J+Height div 2;
      Tile:=Cell(NX,NY);Tile.Reserved[4]:=1;
      SetCell(NX,NY,Tile);RefreshBlock(NX,NY);
     end;
  Overlay.Changed;
  Scene.NoiseTerrain(X,Y,Round,Radius,Delta);
 end;
end;
end.
