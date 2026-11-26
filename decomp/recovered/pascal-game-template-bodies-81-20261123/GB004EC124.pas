unit GB004EC124;
interface
type
TX = class;
TC004E8A78 = class(TObject)
  procedure dep_004EFCD4(X: TX);
end;
TC004E8328 = class(TObject)
  procedure dep_004EE5F0(X: TX);
end;
TX = class(TObject)
  F4: TObject;
  Pad0: array[0..$23-9] of Byte;
  F23: Boolean;
  procedure sub_004EC124(B: Boolean);
end;
implementation
procedure TC004E8A78.dep_004EFCD4(X: TX); begin end;
procedure TC004E8328.dep_004EE5F0(X: TX); begin end;
procedure TX.sub_004EC124(B: Boolean);
begin
  if B <> F23 then begin
    F23 := B;
    if (Pointer(F4) <> nil) or ((F4 is TC004E8A78) or (F4 is TC004E8328)) then begin
      if F4 is TC004E8A78 then TC004E8A78(F4).dep_004EFCD4(Self);
      if F4 is TC004E8328 then TC004E8328(F4).dep_004EE5F0(Self);
    end;
  end;
end;
end.
