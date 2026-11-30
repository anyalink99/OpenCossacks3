unit GB00562470_R2a;
interface
type
TVector = array[0..3] of Single;
TPointerObjectList = array[0..MaxInt shr 4] of TObject;
PPointerObjectList = ^TPointerObjectList;
TXLODItem = class(TObject)
  function dep_00560C3C: TVector;
end;
TPersistentObjectList = class(TObject)
  FIntf: Pointer;
  FList: PPointerObjectList;
  FCount: Integer;
  property List: PPointerObjectList read FList;
  property Count: Integer read FCount;
end;
TX = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: TPersistentObjectList;
  function sub_00562470: TVector;
end;
function dep_004A225C(const X, Y, Z: Single; W: Single): TVector;
implementation
function TXLODItem.dep_00560C3C: TVector; begin end;
function dep_004A225C(const X, Y, Z: Single; W: Single): TVector; begin end;
function TX.sub_00562470: TVector;
begin
  if FC.Count > 0 then
    Result := TXLODItem(FC.List^[0]).dep_00560C3C
  else
    Result := dep_004A225C(0.5, 0.5, 0.5, 0);
end;
end.
