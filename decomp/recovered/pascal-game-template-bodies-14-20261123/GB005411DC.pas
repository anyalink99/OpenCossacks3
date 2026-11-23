unit GB005411DC;
interface
type
TV005411DC = class;
TV005411DC = class(TObject) Pad0: array[0..228] of Byte; FE9: Byte; Pad1: array[0..1] of Byte; FEC: Integer; procedure sub_005411DC; end;
implementation
procedure TV005411DC.sub_005411DC;
begin FEC := 0; FE9 := 1; end;
end.
