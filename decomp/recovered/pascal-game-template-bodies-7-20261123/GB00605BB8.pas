unit GB00605BB8;
interface
type
TV00605BB8 = class;
TV00605BB8 = class(TObject) Pad0: array[0..15] of Byte; FX: Pointer; procedure dep_00605BC4(P: Pointer); procedure sub_00605BB8; end;
implementation
procedure TV00605BB8.dep_00605BC4(P: Pointer);
begin end;
procedure TV00605BB8.sub_00605BB8;
begin dep_00605BC4(FX); end;
end.
