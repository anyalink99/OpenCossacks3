unit GB004CEA30;
interface
type
TX = class(TObject)
  Pad0: array[0..$D0-5] of Byte;
  FD0: Single;
  procedure SetSceneScaleY(Value: Single);
end;
implementation
procedure TX.SetSceneScaleY(Value: Single);
begin
  if Value = 0 then Value := 1;
  if FD0 <> Value then FD0 := Value;
end;
end.
