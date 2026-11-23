unit GB0078EB28;
interface
type
TV0078EB28 = class;
TW0078EB28 = class;
TV0078EB28 = class(TObject) Pad0: array[0..40] of Byte; FB: Boolean; Pad1: array[0..1] of Byte; FX: TW0078EB28; procedure sub_0078EB28; end;
TW0078EB28 = class(TObject)  procedure dep_007C01A8; end;
implementation
procedure TW0078EB28.dep_007C01A8;
begin end;
procedure TV0078EB28.sub_0078EB28;
begin if FB then FX.dep_007C01A8; end;
end.
