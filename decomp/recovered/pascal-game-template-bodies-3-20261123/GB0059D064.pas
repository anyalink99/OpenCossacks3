unit GB0059D064;
interface
type
TV0059D064 = class;
TW0059D064 = class;
TV0059D064 = class(TObject) Pad0: array[0..163] of Byte; FX: TW0059D064; Pad1: array[0..83] of Byte; FV: Integer; procedure sub_0059D064(V: Integer); end;
TW0059D064 = class(TObject) Pad0: array[0..55] of Byte; FY: Integer;  end;
implementation
procedure TV0059D064.sub_0059D064(V: Integer);
begin FV := V; FX.FY := V; end;
end.
