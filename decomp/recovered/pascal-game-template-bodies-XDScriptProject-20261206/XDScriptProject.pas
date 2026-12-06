unit XDScriptProject;
{ XDScriptProject (real unit, source revision): two of the unit's script functions in native order.
  sub_006A9744 (round 117's GB006A9744 text unchanged) places up to four '@EvadePortal' nodes at the corners of the
  map where a tile of the type found at the map's middle lies; GetMapMostFrequentTile (script-map-81's text, the tile
  counters declared as the anonymous `array of Integer`) returns the name of the most frequent tile in a radius.
  The unit declares no class (no class TypeInfo names the unit), so the implementation section takes the anonymous
  number .1; sub_006A9744's `array of array of Byte` is .2 (element Byte) and .3 (element .2), the tile counters .4:
  the native records 0x6A9310, 0x6A9338 and 0x6AFECC (unit XDScriptProject). The names of the routines between and
  around them are not evidenced; their bodies stay with their layers. }
interface
uses GB006A9744, ScriptMapNative81;
function sub_006A9744(const S: AnsiString): Integer; stdcall;
function GetMapMostFrequentTile(X,Y:Integer;Radius:Single):AnsiString;stdcall;
implementation
function sub_006A9744(const S: AnsiString): Integer; stdcall;
var
  L4: Pointer;
  L8, LC: Integer;
  DA: array of array of Byte;
  L18: TMap;
  L1C, L20, L24, L28: Integer;
  V34: TVec3;
  B: Boolean;
  I, J: Integer;
  N: TN;
  procedure dep_006A94E0;
  begin
    if L4 = nil then
    begin
      L8 := 0;
      LC := 0;
      DA := nil;
    end;
  end;
  function dep_006A9644: Integer;
  begin
    Result := L8 + LC;
  end;
  function dep_006A96BC(X: Integer): Byte;
  begin
    Result := X + L8;
  end;
  function dep_006A9360(const V: TVec3): Integer;
  begin
    Result := L8 + Trunc(V.X);
  end;
begin
  Result := 0;
  if S <> '' then
  begin
    L18 := dep_00705944.F4C.F5C.F4;
    L4 := dep_00705944.F4C.F5C.F4.F54;
    LC := L18.F8 div 2;
    L8 := L18.F4 div 2;
    SetLength(DA, L8, LC);
    dep_006A94E0;
    L1C := dep_006A96BC(dep_006A9644);
    if L1C > 0 then
    begin
      if L18.F8 <= L18.F4 then
        L20 := L18.F8 div 4
      else
        L20 := L18.F4 div 4;
      B := False;
      I := 0;
      while (I < L20) and not B do
      begin
        J := I;
        while (J < L20) and not B do
        begin
          if DA[I][J] = L1C then
          begin
            B := True;
            L24 := I;
            L28 := J;
          end
          else if DA[J][I] = L1C then
          begin
            B := True;
            L24 := J;
            L28 := I;
          end;
          Inc(J);
        end;
        Inc(I);
      end;
      L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
      if B and (dep_006A9360(V34) = 0) then
      begin
        Inc(Result);
        N := dep_00705944.dep_00705DE0.F34.dep_00768DEC;
        N.FC := '@EvadePortal.Left.Top';
        N.F60 := S;
        N.dep_00767EA4(V34.X - 6, V34.Z - 6, V34.X + 6, V34.Z + 6);
        N.F44 := False;
        N.F6D := True;
        N.F10 := True;
      end;
      B := False;
      I := 0;
      while (I < L20) and not B do
      begin
        J := I;
        while (J < L20) and not B do
        begin
          if DA[I][LC - 1 - J] = L1C then
          begin
            B := True;
            L24 := I;
            L28 := LC - 1 - J;
          end
          else if DA[J][LC - 1 - I] = L1C then
          begin
            B := True;
            L24 := J;
            L28 := LC - 1 - I;
          end;
          Inc(J);
        end;
        Inc(I);
      end;
      L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
      if B and (dep_006A9360(V34) = 0) then
      begin
        Inc(Result);
        N := dep_00705944.dep_00705DE0.F34.dep_00768DEC;
        N.FC := '@EvadePortal.Right.Top';
        N.F60 := S;
        N.dep_00767EA4(V34.X - 6, V34.Z - 6, V34.X + 6, V34.Z + 6);
        N.F44 := False;
        N.F6D := True;
        N.F10 := True;
      end;
      B := False;
      I := 0;
      while (I < L20) and not B do
      begin
        J := I;
        while (J < L20) and not B do
        begin
          if DA[L8 - 1 - I][J] = L1C then
          begin
            B := True;
            L24 := L8 - 1 - I;
            L28 := J;
          end
          else if DA[L8 - 1 - J][I] = L1C then
          begin
            B := True;
            L24 := L8 - 1 - J;
            L28 := I;
          end;
          Inc(J);
        end;
        Inc(I);
      end;
      L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
      if B and (dep_006A9360(V34) = 0) then
      begin
        Inc(Result);
        N := dep_00705944.dep_00705DE0.F34.dep_00768DEC;
        N.FC := '@EvadePortal.Left.Bottom';
        N.F60 := S;
        N.dep_00767EA4(V34.X - 6, V34.Z - 6, V34.X + 6, V34.Z + 6);
        N.F44 := False;
        N.F6D := True;
        N.F10 := True;
      end;
      B := False;
      I := 0;
      while (I < L20) and not B do
      begin
        J := I;
        while (J < L20) and not B do
        begin
          if DA[L8 - 1 - I][LC - 1 - J] = L1C then
          begin
            B := True;
            L24 := L18.F8 div 2 - I;
            L28 := L18.F4 div 2 - J;
          end
          else if DA[L8 - 1 - J][LC - 1 - I] = L1C then
          begin
            B := True;
            L24 := L8 - 1 - J;
            L28 := LC - 1 - I;
          end;
          Inc(J);
        end;
        Inc(I);
      end;
      L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
      if B and (dep_006A9360(V34) = 0) then
      begin
        Inc(Result);
        L18.dep_007D93CC(L24 * 2, L28 * 2, V34);
        N := dep_00705944.dep_00705DE0.F34.dep_00768DEC;
        N.FC := '@EvadePortal.Right.Bottom';
        N.F60 := S;
        N.dep_00767EA4(V34.X - 6, V34.Z - 6, V34.X + 6, V34.Z + 6);
        N.F44 := False;
        N.F6D := True;
        N.F10 := True;
      end;
    end;
    DA := nil;
  end;
end;

function GetMapMostFrequentTile(X,Y:Integer;
Radius:Single):AnsiString;
stdcall;
var TileIndex,CX,CY:Integer;
Counts:array of Integer;
I,J,Best:Integer;
Terrain:TMapTerrainView;
begin if MapContext.World<>nil then begin if not(MapFloatInRange(X,-MapContext.World.Grid.Width div 2,MapContext.World.Grid.Width div 2)and MapFloatInRange(Y,-MapContext.World.Grid.Height div 2,MapContext.World.Grid.Height div 2))then begin Result:='';
Exit end;
SetLength(Counts,MapContext.World.Grid.TileLibrary.Tiles.Count);
for I:=0 to MapContext.World.Grid.TileLibrary.Tiles.Count-1 do Counts[I]:=0;
CX:=X+MapContext.World.Grid.Width div 2;
CY:=-Y+MapContext.World.Grid.Height div 2;
Terrain:=MapContext.World.Grid.Terrain;
for I:=-MapCeil(Radius)to MapCeil(Radius)do for J:=-MapCeil(Radius)to MapCeil(Radius)do if(Sqr(I)+Sqr(J)<=Sqr(Radius))and MapFloatInRange(CX+I,0,Terrain.Width-1)and MapFloatInRange(CY+J,0,Terrain.Height-1)then begin TileIndex:=Terrain.Heights.Cell(CX+I,CY+J).TileIndex;
if TileIndex<Length(Counts)then Inc(Counts[TileIndex]);
end;
Best:=0;
TileIndex:=-1;
for I:=0 to MapContext.World.Grid.TileLibrary.Tiles.Count-1 do if Counts[I]>Best then begin Best:=Counts[I];
TileIndex:=I;
end;
Result:=MapContext.World.Grid.TileLibrary.Tiles.Item(TileIndex).Name;
Counts:=nil;
end else Result:='';
end;
end.
