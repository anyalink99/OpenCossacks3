unit GB0071D8B0;
interface
type
TV0071D8B0 = class;
TW0071D8B0_1 = class;
TW0071D8B0_2 = class;
TV0071D8B0 = class(TObject) Pad0: array[0..11] of Byte; F10: Integer; Pad1: array[0..59] of Byte; F50: TW0071D8B0_1; Pad2: array[0..7] of Byte; F5C: TW0071D8B0_2; procedure sub_0071D8B0(A: Integer); end;
TW0071D8B0_1 = class(TObject) Pad0: array[0..23] of Byte; F1C: Integer;  end;
TW0071D8B0_2 = class(TObject) F4: Integer;  end;
implementation
procedure TV0071D8B0.sub_0071D8B0(A: Integer);
begin F10 := A; F50.F1C := A; F5C.F4 := A; end;
end.
