unit GB007FF9A8;
interface
type
TP = class(TObject)
  procedure Notification(A: TObject; Op: Byte);
end;
TOSWCustomAtmosphere = class(TP)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TObject;
  FD0: TObject;
  procedure Notification(A: TObject; Op: Byte);
end;
implementation
procedure TP.Notification(A: TObject; Op: Byte); begin end;
procedure TOSWCustomAtmosphere.Notification(A: TObject; Op: Byte);
begin
  inherited Notification(A, Op);
  if Op = 1 then
    if A = FCC then
      FCC := nil
    else if A = FD0 then
      FD0 := nil;
end;
end.
