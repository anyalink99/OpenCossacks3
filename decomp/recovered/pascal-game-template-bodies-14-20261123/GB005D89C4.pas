unit GB005D89C4;
interface
type
TV005D89C4 = class;
TW005D89C4_1 = class;
TV005D89C4 = class(TObject) Pad0: array[0..7] of Byte; FC: TW005D89C4_1; Pad1: array[0..3] of Byte; F14: Integer; F18: Integer; F1C: Integer; F20: Integer; F24: Integer; F28: Byte; procedure sub_005D89C4; end;
TW005D89C4_1 = class(TObject) Pad0: array[0..195] of Byte; FC8: Integer; Pad1: array[0..23] of Byte; FE4: Integer; FE8: Integer; FEC: Integer; FF0: Integer; FF4: Byte;  end;
implementation
procedure TV005D89C4.sub_005D89C4;
begin F14 := FC.FC8; F18 := FC.FE4; F1C := FC.FE8; F20 := FC.FEC; F24 := FC.FF0; F28 := FC.FF4; end;
end.
