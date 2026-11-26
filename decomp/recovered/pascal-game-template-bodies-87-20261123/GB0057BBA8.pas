unit GB0057BBA8;
interface
type
TM = class(TObject)
  procedure dep_0048BAEC(P: Pointer);
end;
TOSWFullScreenViewer = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TM;
  Pad1: array[0..$EC-$60-1] of Byte;
  FEC: Pointer;
  procedure SetPopupMenu(Value: Pointer);
end;
implementation
procedure TM.dep_0048BAEC(P: Pointer); begin end;
procedure TOSWFullScreenViewer.SetPopupMenu(Value: Pointer);
begin
  if FEC <> Value then begin
    FEC := Value;
    if F5C <> nil then F5C.dep_0048BAEC(Value);
  end;
end;
end.