unit GB0085B8CC;
interface
type
TW1 = class(TObject)
  Pad0: array[0..119] of Byte;
  F7C: Single;
  F80: Single;
  F84: Single;
  F88: Single;
  F8C: Single;
  F90: Single;
end;
TV0085B8CC = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TW1;
  procedure sub_0085B8CC(A: Integer; B, C, D, E, F: Byte);
end;
implementation
procedure TV0085B8CC.sub_0085B8CC(A: Integer; B, C, D, E, F: Byte);
begin
  if Byte(A) = 0 then begin
    FC0.F7C := 0;
    FC0.F80 := 0;
    FC0.F84 := 0;
    FC0.F88 := 0;
    FC0.F8C := 0;
    FC0.F90 := 0;
  end
  else if B = 0 then begin
    FC0.F7C := A and $7F;
    FC0.F80 := B;
    FC0.F84 := C;
    FC0.F88 := D;
    FC0.F8C := 0;
    FC0.F90 := 0;
  end
  else begin
    FC0.F7C := A and $7F;
    FC0.F80 := B;
    FC0.F84 := C;
    FC0.F88 := D;
    FC0.F8C := E;
    FC0.F90 := F;
  end;
end;
end.
