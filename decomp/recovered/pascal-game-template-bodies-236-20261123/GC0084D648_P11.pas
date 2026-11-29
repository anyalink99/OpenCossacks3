unit GC0084D648_P11;
{ XWorld types used by the stamp routines: the world cell grid and its change mask. }
interface
uses Classes;
type
  TPersistentObject = class(TPersistent)
  end;
  TPersistentObjectList = class(TPersistentObject)
  public
    F4: Integer;
    FList: Pointer;
    FCount: Integer;
    procedure dep_0089DD90(Item: TObject);                  { Add }
    procedure dep_0089DE54(Index: Integer);                 { Delete }
    function dep_0089DF38(Item: TObject): Integer;          { IndexOf }
  end;
  TXCell = class(TPersistentObjectList)
  public
    F10: array[$10..$1B] of Byte;
    FValue: Integer;
  end;
  TXWorldCells = array of array of TXCell;
  TXMaskCell = packed record
    F0: Byte;
    FDirty: Boolean;
  end;
  TXMask = array of array of TXMaskCell;
  PXMask = ^TXMask;
  TXWorld = class(TObject)
  public
    FSizeX: Integer;
    FSizeY: Integer;
    FCells: TXWorldCells;
    F10: array[$10..$1B] of Byte;
    FMaskCellSize: Integer;
    F20: array[$20..$64] of Byte;
    FTrackChanges: Boolean;
    function dep_007D94A4: PXMask;                          { change mask }
    procedure dep_007D9694(I, J, Value: Integer);           { records a value change }
    procedure dep_007D97C8(I, J: Integer; Item: TObject; Added: Boolean);  { records an item change }
    procedure dep_007D7C30(MinY, MaxY, MinX, MaxX: Integer);  { updates a region }
  end;
implementation
procedure TPersistentObjectList.dep_0089DD90(Item: TObject); begin end;
procedure TPersistentObjectList.dep_0089DE54(Index: Integer); begin end;
function TPersistentObjectList.dep_0089DF38(Item: TObject): Integer; begin Result := -1; end;
function TXWorld.dep_007D94A4: PXMask; begin Result := nil; end;
procedure TXWorld.dep_007D9694(I, J, Value: Integer); begin end;
procedure TXWorld.dep_007D97C8(I, J: Integer; Item: TObject; Added: Boolean); begin end;
procedure TXWorld.dep_007D7C30(MinY, MaxY, MinX, MaxX: Integer); begin end;
end.
