unit GB0086BF48;
interface
type
TV0086BF48 = class;
TV0086BF48 = class(TObject) Pad0: array[0..443] of Byte; F1C0: AnsiString; Pad1: array[0..3] of Byte; F1C8: Byte; procedure sub_0086BF48(const A: AnsiString); end;
implementation
procedure TV0086BF48.sub_0086BF48(const A: AnsiString);
begin F1C0 := A; F1C8 := 0; end;
end.
