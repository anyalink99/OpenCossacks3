unit PilotUnit04;
interface
type PInts=^TInts; TInts=array[0..65535] of Integer; PCount=^TCount; TCount=packed record Pad:array[0..7] of Byte; Count:Integer; end; PItems=^TItems; TItems=packed record Pad:array[0..35] of Byte; Data:PInts; end; POuter=^TOuter; TOuter=packed record Pad:array[0..635] of Byte; CountObject:PCount; Items:PItems; end;

function sub_00704738(Self:POuter; Index:Integer):Integer;
implementation

function sub_00704738(Self:POuter; Index:Integer):Integer;
begin if (Index >= 0) and (Index < Self^.CountObject^.Count) then Result := Self^.Items^.Data^[Index] else Result := 0; end;
end.
