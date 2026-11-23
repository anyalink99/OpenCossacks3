unit GB0085208C;
interface
type
TW0085208C_0 = class;
TV0085208C = class;
TW0085208C_0 = class(TObject) Pad0: array[0..11] of Byte; F10: Integer;  end;
TV0085208C = class(TObject) Pad0: array[0..3] of Byte; F8: TW0085208C_0; Pad1: array[0..15] of Byte; F1C: Integer; procedure dep_00851C5C(P0: Integer); procedure sub_0085208C; end;
implementation
procedure TV0085208C.dep_00851C5C(P0: Integer);
begin end;
procedure TV0085208C.sub_0085208C;
begin dep_00851C5C(F8.F10); F1C := -1; end;
end.
