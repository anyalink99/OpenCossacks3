unit GB005F3BF8;
interface
type
TV005F3BF8 = class;
TV005F3BF8 = class(TObject) Pad0: array[0..387] of Byte; F188: Byte; Pad1: array[0..2] of Byte; F18C: Integer; F190: Integer; F194: Integer; F198: Integer; F19C: Integer; F1A0: Integer; F1A4: Byte; Pad2: array[0..2] of Byte; F1A8: Integer; F1AC: Integer; procedure sub_005F3BF8; end;
implementation
procedure TV005F3BF8.sub_005F3BF8;
begin F188 := 1; F1A4 := 1; F190 := 1065353216; F18C := 1092616192; F198 := 1120403456; F19C := 1092616192; F1A0 := 1106247680; F194 := 1065353216; F1AC := 0; F1A8 := 0; end;
end.
