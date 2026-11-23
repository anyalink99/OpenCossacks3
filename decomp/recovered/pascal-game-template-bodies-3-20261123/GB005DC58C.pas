unit GB005DC58C;
interface
type
TV005DC58C = class;
TW005DC58C = class;
TV005DC58C = class(TObject) Pad0: array[0..191] of Byte; FX: TW005DC58C; Pad1: array[0..10] of Byte; FB: Boolean; procedure sub_005DC58C(V: Boolean); end;
TW005DC58C = class(TObject) Pad0: array[0..155] of Byte; FY: Boolean;  end;
implementation
procedure TV005DC58C.sub_005DC58C(V: Boolean);
begin FB := V; if not V then FX.FY := False; end;
end.
