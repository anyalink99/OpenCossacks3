unit GB00835D9C;
interface
type
  TS = class(TObject)
    procedure dep_00516C78(V: Boolean);
  end;
  TX = class(TObject)
    F4: Integer;
    F8: Integer;
    FC: TS;
    F10: Byte;
    F11: Boolean;
    F12: Boolean;
    procedure sub_00835D9C(V: Boolean);
  end;
implementation
procedure TS.dep_00516C78(V: Boolean); begin end;
procedure TX.sub_00835D9C(V: Boolean);
begin
  F12 := V;
  if FC <> nil then FC.dep_00516C78(F12);
end;
end.
