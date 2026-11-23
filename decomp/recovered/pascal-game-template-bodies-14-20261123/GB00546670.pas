unit GB00546670;
interface
type
TV00546670 = class;
TW00546670_1 = class;
TV00546670 = class(TObject) F4: Integer; F8: Integer; FC: Integer; F10: Byte; F11: Byte; Pad0: array[0..1] of Byte; F14: Integer; F18: Integer; F1C: Integer; F20: Integer; F24: Integer; F28: Integer; F2C: Integer; F30: Integer; procedure sub_00546670(A: TW00546670_1); end;
TW00546670_1 = class(TObject) F4: Integer; F8: Integer; FC: Integer; F10: Byte; F11: Byte; Pad0: array[0..1] of Byte; F14: Integer; F18: Integer; F1C: Integer; F20: Integer; F24: Integer; F28: Integer; F2C: Integer; F30: Integer;  end;
implementation
procedure TV00546670.sub_00546670(A: TW00546670_1);
begin F4 := A.F4; F8 := A.F8; FC := A.FC; F10 := A.F10; F11 := A.F11; F14 := A.F14; F18 := A.F18; F1C := A.F1C; F20 := A.F20; F24 := A.F24; F28 := A.F28; F2C := A.F2C; F30 := A.F30; end;
end.
