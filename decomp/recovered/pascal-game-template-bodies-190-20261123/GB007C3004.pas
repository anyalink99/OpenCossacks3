unit GB007C3004;
interface
uses Classes;
type
TOSWCadenceAbleComponent = class(TComponent) end;
TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent) end;
TOSWBaseSceneObject = class(TOSWUpdateAbleComponent) end;
TXGameObject = class(TOSWBaseSceneObject) end;
TXGridGameObjectMap = array of array of TXGameObject;
TXGameObjectsGrid = class(TObject)
  FMap: TXGridGameObjectMap;
  Pad8: array[$8..$13] of Byte;
  FWidth: Integer;
  FHeight: Integer;
  Pad1C: array[$1C..$3B] of Byte;
  FMinX: Integer;
  FMaxX: Integer;
  FMaxY: Integer;
  FMinY: Integer;
  procedure Normalize;
end;
procedure dep_008CE250(Cond: Boolean; const Msg: string);
function dep_007C0438(X, Y: SmallInt): Integer;
implementation
procedure dep_008CE250(Cond: Boolean; const Msg: string); begin end;
function dep_007C0438(X, Y: SmallInt): Integer; begin Result := 0; end;
procedure TXGameObjectsGrid.Normalize;
var X, Y, NX, NY: Integer;
begin
  if (FMinX = 0) and (FMinY = 0) and (FMaxX + 1 = FWidth) and (FMaxY + 1 = FHeight) then Exit;
  if (FMinX <> 0) or (FMinY <> 0) then
  begin
    for X := FMinX to FMaxX do
      for Y := FMinY to FMaxY do
        if FMap[Y][X] <> nil then
        begin
          NX := X - FMinX;
          NY := Y - FMinY;
          dep_008CE250(NX >= 0, '');
          dep_008CE250(NY >= 0, '');
          FMap[NY][NX] := FMap[Y][X];
          FMap[Y][X] := nil;
          FMap[NY][NX].Tag := dep_007C0438(NX, NY);
        end;
    FMaxX := FMaxX - FMinX;
    FMinX := 0;
    FMaxY := FMaxY - FMinY;
    FMinY := 0;
  end;
  FHeight := FMaxY + 1;
  FWidth := FMaxX + 1;
  SetLength(FMap, FHeight, FWidth);
end;
end.
