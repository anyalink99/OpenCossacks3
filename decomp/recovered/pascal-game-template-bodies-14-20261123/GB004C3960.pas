unit GB004C3960;
interface
type
TV004C3960 = class;
TW004C3960_1 = class;
TW004C3960_2 = class;
TV004C3960 = class(TObject) Pad0: array[0..43] of Byte; F30: TW004C3960_1; F34: TW004C3960_2; Pad1: array[0..3] of Byte; F3C: Integer; procedure dep_004C3C90(P0: Integer; P1: Integer); procedure sub_004C3960; end;
TW004C3960_1 = class(TObject)  procedure dep_008933C0; end;
TW004C3960_2 = class(TObject)  procedure dep_008933C0; end;
implementation
procedure TV004C3960.dep_004C3C90(P0: Integer; P1: Integer);
begin end;
procedure TW004C3960_1.dep_008933C0;
begin end;
procedure TW004C3960_2.dep_008933C0;
begin end;
procedure TV004C3960.sub_004C3960;
begin dep_004C3C90(F3C, 0); F30.dep_008933C0; F34.dep_008933C0; end;
end.
