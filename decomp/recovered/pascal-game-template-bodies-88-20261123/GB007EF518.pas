unit GB007EF518;
interface
type
TP = class(TObject)
  procedure Notification(A: TObject; Op: Byte);
end;
TOSWAnimatedSprite = class(TP)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TObject;
  procedure Notification(A: TObject; Op: Byte);
end;
implementation
procedure TP.Notification(A: TObject; Op: Byte); begin end;
procedure TOSWAnimatedSprite.Notification(A: TObject; Op: Byte);
begin
  if (Op = 1) and (A = FA4) then
    FA4 := nil;
  inherited Notification(A, Op);
end;
end.
