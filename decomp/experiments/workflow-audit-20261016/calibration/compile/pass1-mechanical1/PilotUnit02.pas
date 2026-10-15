unit PilotUnit02;
interface
type PChild=^TChild; TChild=packed record Pad:array[0..8] of Byte; Value:Byte; end; POuter=^TOuter; TOuter=packed record Pad:array[0..23] of Byte; Child:PChild; end;

procedure sub_0078E450(Self: POuter; Value: Byte);
implementation

procedure sub_0078E450(Self: POuter; Value: Byte);
begin Self^.Child^.Value := Value; end;
end.
