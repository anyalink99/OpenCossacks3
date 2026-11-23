unit GB00893018;
interface
type
TW00893018_0 = class;
TV00893018 = class;
TW00893018_0 = class(TObject) Pad0: array[0..27] of Byte; F20: Integer;  end;
TV00893018 = class(TObject) Pad0: array[0..23] of Byte; F1C: TW00893018_0; procedure dep_00892A9C(P0: Integer); procedure sub_00893018; end;
implementation
procedure TV00893018.dep_00892A9C(P0: Integer);
begin end;
procedure TV00893018.sub_00893018;
begin dep_00892A9C(F1C.F20); end;
end.
