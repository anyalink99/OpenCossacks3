unit GB00808264;
interface
type
TV00808264 = class;
TW00808264_1 = class;
TW00808264_2 = class;
TV00808264 = class(TObject)
  F4: Integer;
  Pad0: array[0..23] of Byte;
  F20: TW00808264_1;
  F24: TW00808264_2;
  procedure sub_00808264(A: Integer);
end;
TW00808264_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TW00808264_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
implementation
procedure TV00808264.sub_00808264(A: Integer);
begin
  if A = F4 then Exit;
  F4 := A;
  F20.F1C := A;
  F24.F1C := A;
end;
end.
