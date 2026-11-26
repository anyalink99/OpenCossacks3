unit GB0084409C;
interface
type
TC0083894C = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  FA: Word;
  FC: Integer;
  F10: Byte;
  procedure dep_008441E0(V: Integer);
  function sub_0084409C(Src: TObject): Boolean;
end;
implementation
procedure TC0083894C.dep_008441E0(V: Integer); begin end;
function TC0083894C.sub_0084409C(Src: TObject): Boolean;
begin
  if not F9 and (Src <> Self) and (Src is TC0083894C) then begin
    dep_008441E0(TC0083894C(Src).FC);
    F10 := TC0083894C(Src).F10;
    Result := True;
  end else
    Result := False;
end;
end.
