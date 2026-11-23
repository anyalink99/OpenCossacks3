unit GB00614430;
interface
type
TV00614430 = class;
TW00614430_1 = class;
TV00614430 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  Pad0: array[0..11] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  procedure sub_00614430(A: TW00614430_1);
end;
TW00614430_1 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  Pad0: array[0..11] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
implementation
procedure TV00614430.sub_00614430(A: TW00614430_1);
begin
  if Pointer(A) = nil then Exit;
  F4 := A.F4;
  F8 := A.F8;
  FC := A.FC;
  F1C := A.F1C;
  F20 := A.F20;
  F24 := A.F24;
end;
end.
