unit GB0058D048;
interface
type
TV2 = record Y, Z: Single; end;
TR4 = record L, T, R, B: Integer; end;
TO4C = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Single;
  PadA4: array[0..$CC-$A4-1] of Byte;
  FCC: TV2;
  procedure dep_004CD798(const R: TR4; W, H, F: Integer; X, Y, Z: Single);
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TO4C;
end;
TPR = record
  F0: TOb;
  Pad4: array[0..$3C-5] of Byte;
  F3C: Integer;
  F40: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$E0-5] of Byte;
  FE0: Single;
  FE4: TV2;
  procedure sub_0058D048(const P: TPR);
end;
implementation
procedure TO4C.dep_004CD798(const R: TR4; W, H, F: Integer; X, Y, Z: Single); begin end;
procedure TX.sub_0058D048(const P: TPR);
var V: record X: Single; YZ: TV2; end; R: TR4;
begin
  if FE0 <> 0 then V.X := FE0 else V.X := P.F0.F4C.FA0;
  if (FE4.Y <> 0) and (FE4.Z <> 0) then begin
    V.YZ.Y := FE4.Y;
    V.YZ.Z := FE4.Z;
  end else
    with P.F0.F4C do begin
      V.YZ.Y := FCC.Y;
      V.YZ.Z := FCC.Z;
    end;
  R.L := 0;
  R.T := 0;
  R.R := P.F3C;
  R.B := P.F40;
  P.F0.F4C.dep_004CD798(R, R.R, R.B, $60, V.X, V.YZ.Y, V.YZ.Z);
end;
end.
