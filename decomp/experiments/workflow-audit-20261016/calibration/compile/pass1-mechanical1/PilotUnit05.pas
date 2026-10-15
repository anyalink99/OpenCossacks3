unit PilotUnit05;
interface
type TItem=packed record Pad:array[0..27] of Byte; Value:Integer; Tail:Integer; end; PItems=^TItems; TItems=array[0..65535] of TItem; POuter=^TOuter; TOuter=packed record Pad:array[0..63] of Byte; Items:PItems; Count:Integer; end;

procedure sub_0053C32C(Self:POuter; Index,Value:Integer);
implementation

procedure sub_0053C32C(Self:POuter; Index,Value:Integer);
begin if (Index >= 0) and (Index < Self^.Count) then Self^.Items^[Index].Value := Value; end;
end.
