unit PilotUnit06;
interface
type PInts=^TInts; TInts=array[0..65535] of Integer; POuter=^TOuter; TOuter=packed record Pad:array[0..563] of Byte; DefaultValue:Integer; Pad2:array[0..19] of Byte; Count:Integer; Items:PInts; end;

function sub_005EE31C(Self:POuter; Index:Integer):Integer;
implementation

function sub_005EE31C(Self:POuter; Index:Integer):Integer;
begin if (Self^.Items <> nil) and (Index < Self^.Count) then Result := Self^.Items^[Index+1] else Result := Self^.DefaultValue; end;
end.
