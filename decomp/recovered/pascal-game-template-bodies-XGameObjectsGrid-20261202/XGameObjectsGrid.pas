unit XGameObjectsGrid;

{ Source revision of GB007C3004 (game-template-bodies-190-20261123): TXGameObjectsGrid.Normalize in the real unit
  XGameObjectsGrid. The unit's first declaration is the cell map TXGridGameObjectMap (TypeInfo 0x7C0358); its inner
  level is the unit's anonymous type `.1` (0x7C032C). The grid class (VMT 0x7C03E0, size 0x64, parent TObject) has the
  field layout of round 257's TXGameObjectsGrid (GB007C0850_G5KLM, Rebuild), the Booleans at 0x38/0x60 and the
  Integers at 0x30/0x34 that Create (0x7C0448) sets, and the names of the accepted view TGridLayout91
  (script-services-91). The owner group (XGroup.TXGroup) and the item list (the OSW fork's TPersistentObjectList) are
  typed as their nearest declarable ancestors TObject and TPersistent (owner decision B2, 2026-12-02); F24 is the
  dword round 257 declares between them (V5). }

{$A4}

interface

uses Classes, XGameObject;

type
  TXGridGameObjectMap = array of array of TXGameObject;

  TDefragFlag = (dfVerticalHole, dfVerticalBalance, dfHorizontalHole, dfHorizontalBalance);
  TDefragFlags = set of TDefragFlag;

  TXGameObjectsGrid = class(TObject)
  private
    FMap: TXGridGameObjectMap;                          { 04 }
    FDirty: Boolean;                                    { 08 }
    FForceUpdate: Boolean;                              { 09 }
    FCount: Integer;                                    { 0C }
    FColumns: Integer;                                  { 10 }
    FColumnBound: Integer;                              { 14 }
    FRows: Integer;                                     { 18 }
    FRequestedMode: Byte;                               { 1C }
    FLayoutMode: Byte;                                  { 1D }
    FOwner: TObject;                                    { 20 }
    F24: Integer;                                       { 24 }
    FOnChange: TNotifyEvent;                            { 28 }
    F30: Integer;                                       { 30 }
    F34: Integer;                                       { 34 }
    F38: Boolean;                                       { 38 }
    FSortByPriority: Boolean;                           { 39 }
    FDefrag: TDefragFlags;                              { 3A }
    FMinColumn: Integer;                                { 3C }
    FMaxColumn: Integer;                                { 40 }
    FMaxRow: Integer;                                   { 44 }
    FMinRow: Integer;                                   { 48 }
    FChangedCol0: Integer;                              { 4C }
    FChangedRow0: Integer;                              { 50 }
    FChangedCol1: Integer;                              { 54 }
    FChangedRow1: Integer;                              { 58 }
    FItems: TPersistent;                                { 5C }
    F60: Boolean;                                       { 60 }
  public
    procedure Normalize;
  end;

{ the packed cell (column, row) of a grid position }
function dep_007C0438(X, Y: SmallInt): Integer;

implementation

{ debug: asserts a condition, logging the message }
procedure dep_008CE250(Cond: Boolean; const Msg: string);
begin
end;

function dep_007C0438(X, Y: SmallInt): Integer;
begin
  Result := 0;
end;

{ moves the occupied cells to the origin (columns and rows from 0) and shrinks the map to them }
procedure TXGameObjectsGrid.Normalize;
var X, Y, NX, NY: Integer;
begin
  if (FMinColumn = 0) and (FMinRow = 0) and (FMaxColumn + 1 = FColumnBound) and (FMaxRow + 1 = FRows) then Exit;
  if (FMinColumn <> 0) or (FMinRow <> 0) then
  begin
    for X := FMinColumn to FMaxColumn do
      for Y := FMinRow to FMaxRow do
        if FMap[Y][X] <> nil then
        begin
          NX := X - FMinColumn;
          NY := Y - FMinRow;
          dep_008CE250(NX >= 0, '');
          dep_008CE250(NY >= 0, '');
          FMap[NY][NX] := FMap[Y][X];
          FMap[Y][X] := nil;
          FMap[NY][NX].Tag := dep_007C0438(NX, NY);
        end;
    FMaxColumn := FMaxColumn - FMinColumn;
    FMinColumn := 0;
    FMaxRow := FMaxRow - FMinRow;
    FMinRow := 0;
  end;
  FRows := FMaxRow + 1;
  FColumnBound := FMaxColumn + 1;
  SetLength(FMap, FRows, FColumnBound);
end;

end.
