unit GB004C14D8;
interface
type
TQ = class(TObject)
  procedure dep_004C116C;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Boolean;
  F10: TQ;
  F14: Boolean;
  F15: Boolean;
  procedure sub_004C14D8;
end;
procedure dep_004B0304;
procedure dep_004AFBB4;
implementation
procedure TQ.dep_004C116C; begin end;
procedure dep_004AFBB4; begin end;
procedure dep_004B0304; begin end;
procedure TX.sub_004C14D8;
begin
  dep_004AFBB4;
  if (F10 <> nil) and not F14 then begin
    F10.dep_004C116C;
    F10.Destroy;
  end;
  dep_004B0304;
  F8 := 0;
  F14 := False;
  F10 := nil;
  FC := False;
  F15 := False;
end;
end.
