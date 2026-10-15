unit PilotUnit07;
interface
type POuter=^TOuter; TOuter=packed record Pad:array[0..117] of Byte; Value:Byte; end;

procedure sub_004CC3C0(Self:POuter; Value:Byte);
implementation

procedure sub_004CC3C0(Self:POuter; Value:Byte);
begin if Value <> Self^.Value then Self^.Value := Value; end;
end.
