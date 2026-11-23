unit GB005D0670;
interface
type
TV005D0670 = class;
TV005D0670 = class(TObject) Pad0: array[0..595] of Byte; FB: Boolean; procedure sub_005D0670(V: Boolean); end;
implementation
procedure TV005D0670.sub_005D0670(V: Boolean);
begin if V then FB := True else FB := False; end;
end.
