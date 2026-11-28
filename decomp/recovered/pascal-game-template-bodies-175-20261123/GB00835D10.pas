unit GB00835D10;
interface
type
  TS = class(TObject)
    procedure dep_00516C54(V: Boolean);
  end;
  TX = class(TObject)
    F4: Integer;
    F8: Integer;
    FC: TS;
    F10: Byte;
    F11: Boolean;
    procedure sub_00835D10(V: Boolean);
  end;
implementation
procedure TS.dep_00516C54(V: Boolean); begin end;
procedure TX.sub_00835D10(V: Boolean);
begin
  F11 := V;
  if FC <> nil then FC.dep_00516C54(F11);
end;
end.
