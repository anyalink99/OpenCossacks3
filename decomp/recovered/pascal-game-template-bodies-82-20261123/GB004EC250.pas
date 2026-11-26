unit GB004EC250;
interface
type
TX = class;
TC004E8A78 = class(TObject)
  procedure dep_004EFCD4(X: TX);
end;
TX = class(TObject)
  F4: TObject;
  Pad: array[0..$34-9] of Byte;
  F34: Byte;
  procedure sub_004EC250(Value: Byte);
end;
implementation
procedure TC004E8A78.dep_004EFCD4(X: TX); begin end;
procedure TX.sub_004EC250(Value: Byte);
var B: Boolean; O: TObject;
begin
  if Value <> F34 then begin
    B := ((Value = 0) and (F34 <> 0)) or ((Value = 0) and (F34 <> 0));
    F34 := Value;
    if B then begin
      O := F4;
      if (O <> nil) and (O is TC004E8A78) then TC004E8A78(O).dep_004EFCD4(Self);
    end;
  end;
end;
end.
