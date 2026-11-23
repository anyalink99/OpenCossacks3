unit GB005F3178;
interface
type
TV005F3178 = class;
TV005F3178 = class(TObject) Pad0: array[0..396] of Byte; F191: Byte; Pad1: array[0..1] of Byte; F194: Integer; F198: Integer; F19C: Integer; F1A0: Integer; F1A4: Integer; F1A8: Integer; F1AC: Byte; Pad2: array[0..2] of Byte; F1B0: Integer; F1B4: Integer; F1B8: Byte; procedure sub_005F3178; end;
implementation
procedure TV005F3178.sub_005F3178;
begin F191 := 1; F1AC := 1; F198 := 1065353216; F194 := 1092616192; F1A0 := 1120403456; F1A4 := 1092616192; F1A8 := 1106247680; F19C := 1065353216; F1B4 := 1065353216; F1B0 := 1065353216; F1B8 := 1; end;
end.
