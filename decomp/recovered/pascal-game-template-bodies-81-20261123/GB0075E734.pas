unit GB0075E734;
interface
type
TC007C3160 = class(TObject)
  Pad0: array[0..$150-5] of Byte;
  F150: Boolean;
end;
TC007AF5E8 = class(TObject)
  procedure dep_007BE014(P: Pointer);
end;
T68 = class(TObject)
  procedure dep_00741C90;
end;
T4 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: T68;
end;
T8 = class(TObject)
  procedure dep_0089E038(O: TObject);
end;
TX = class(TObject)
  F4: T4;
  F8: T8;
  procedure sub_0075E734(A: TObject);
end;
implementation
procedure TC007AF5E8.dep_007BE014(P: Pointer); begin end;
procedure T68.dep_00741C90; begin end;
procedure T8.dep_0089E038(O: TObject); begin end;
procedure TX.sub_0075E734(A: TObject);
begin
  if A <> nil then begin
    F8.dep_0089E038(A);
    if A is TC007C3160 then
      TC007C3160(A).F150 := False
    else if A is TC007AF5E8 then
      TC007AF5E8(A).dep_007BE014(nil);
    if not (A is TC007C3160) and (F4 <> nil) then
      F4.F68.dep_00741C90;
  end;
end;
end.
