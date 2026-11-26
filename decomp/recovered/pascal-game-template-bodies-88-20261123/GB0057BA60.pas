unit GB0057BA60;
interface
type
TEv = procedure(Sender: TObject) of object;
TF = class(TObject)
  Pad0: array[0..$148-5] of Byte;
  F148: TEv;
end;
TOSWFullScreenViewer = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TF;
  Pad1: array[0..$98-$60-1] of Byte;
  F98: TEv;
  procedure SetOnMouseWheelUp(const V: TEv);
end;
implementation
procedure TOSWFullScreenViewer.SetOnMouseWheelUp(const V: TEv);
begin
  if F5C <> nil then F5C.F148 := V;
  F98 := V;
end;
end.
