unit GB005D6FDC;
interface
type
TV005D6FDC = class;
TV005D6FDC = class(TObject) Pad0: array[0..7] of Byte; FC: Integer; F10: Integer; F14: Byte; Pad1: array[0..2] of Byte; F18: Integer; F1C: Integer; F20: Byte; F21: Byte; Pad2: array[0..1] of Byte; F24: Integer; F28: Integer; F2C: Byte; Pad3: array[0..2] of Byte; F30: Integer; F34: Integer; procedure sub_005D6FDC; end;
implementation
procedure TV005D6FDC.sub_005D6FDC;
begin FC := 0; F10 := -1; F14 := 0; F18 := 3; F1C := 1065353216; F20 := 0; F21 := 0; F24 := 3; F28 := 1065353216; F2C := 0; F30 := 0; F34 := 1065353216; end;
end.
