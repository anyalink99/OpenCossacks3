unit GB008628F4;
interface
type
TV008628F4 = class;
TV008628F4 = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; FC: Integer; F10: Integer; procedure dep_008639FC; procedure dep_00863BAC; procedure sub_008628F4; end;
implementation
procedure TV008628F4.dep_008639FC;
begin end;
procedure TV008628F4.dep_00863BAC;
begin end;
procedure TV008628F4.sub_008628F4;
begin dep_008639FC; dep_00863BAC; F8 := 0; FC := -1; F10 := 0; end;
end.
