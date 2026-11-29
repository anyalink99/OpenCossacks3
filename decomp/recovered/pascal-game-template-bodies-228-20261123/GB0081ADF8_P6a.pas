unit GB0081ADF8_P6a;
//VA 0081ADF8
//SYM TXHeightFieldCache.sub_0081ADF8
//NOTE hand-written: XHeightField cell-cache setup (cell sizes and reciprocals, cache grown as Size+3 square of TCacheCellsLine, owner StructureChanged at slot $48); dynamic-array type names from RTTI
interface
uses Classes;
type
TOSWCadenceAbleComponent = class(TComponent)
public
  procedure DoProgress(Sender: TObject); virtual;
end;
TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
public
  procedure NotifyChange(Sender: TObject); virtual;
end;
TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
private
  FFields30: array[$30..$37] of Byte;
  FLocalMatrix: Pointer;
  FFields3C: array[$3C..$43] of Byte;
  FPosition: TPersistent;
  FDirection: TPersistent;
  FUp: TPersistent;
  FScale: TPersistent;
  FFields54: array[$54..$5B] of Byte;
  FScene: TComponent;
  FChildren: TObject;
  FVisible: Boolean;
  FFields65: array[$65..$6B] of Byte;
  FShowAxes: Boolean;
  FRotation: TPersistent;
  FField74: Byte;
  FObjectsSorting: Byte;
  FVisibilityCulling: Byte;
  FOnProgress: TNotifyEvent;
  FOnPicked: TNotifyEvent;
  FOnAddedToParent: TNotifyEvent;
  FGLBehaviours: TPersistent;
  FGLObjectEffects: TPersistent;
  FField98: Integer;
  FTagFloat: Single;
public
  procedure dep_004CC3A4(aValue: Boolean); virtual;  { SetVisible, slot $38 }
  procedure dep_004CC3B0; virtual;
  procedure dep_004C99A8; virtual;
  procedure dep_004CAB0C; virtual;
  procedure dep_004C99EC; virtual;  { StructureChanged, slot $48 }
end;
TCacheCell = record
  Data: array[0..11] of Integer;  { 48 bytes, no managed fields }
end;
TCacheCellsLine = array of TCacheCell;
TXHeightFieldCache = class(TObject)
public
  FCache: array of TCacheCellsLine;
  FSize: Integer;
  FFields0C: array[$0C..$23] of Byte;
  FCellWidth: Single;
  FCellHeight: Single;
  FInvCellWidth: Single;
  FInvCellHeight: Single;
  FField34: Integer;
  FOwner: TOSWBaseSceneObject;
  procedure sub_0081ADF8(Size: Integer; CellWidth, CellHeight: Single);
end;
implementation
procedure TOSWCadenceAbleComponent.DoProgress(Sender: TObject); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4(aValue: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TXHeightFieldCache.sub_0081ADF8(Size: Integer; CellWidth, CellHeight: Single);
var
  i: Integer;
begin
  FCellWidth := CellWidth;
  FCellHeight := CellHeight;
  FInvCellWidth := 1 / CellWidth;
  FInvCellHeight := 1 / CellHeight;
  FSize := Size;
  FSize := Size + 3;
  if Length(FCache) < FSize then begin
    for i := 0 to Length(FCache) - 1 do
      FCache[i] := nil;
    SetLength(FCache, FSize, FSize);
  end;
  FOwner.dep_004C99EC;
end;
end.
