unit GB004D1310;
interface
type TS = class(TObject)
  procedure dep_004C0464;
  procedure dep_004C04C8;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TS;
  Pad1: array[0..$108-$24-1] of Byte;
  F108: Integer;
  F10C: Integer;
  procedure sub_004D1310(W, H: Integer);
end;
procedure dep_004AFC5C(A, B, C, D: Integer); stdcall;

implementation
procedure TS.dep_004C0464; begin end;
procedure TS.dep_004C04C8; begin end;
procedure dep_004AFC5C(A, B, C, D: Integer); stdcall; begin end;
procedure TX.sub_004D1310(W, H: Integer);
var SA: Pointer absolute Self;
begin
  if W < 1 then W := 1;
  if H < 1 then H := 1;
  F108 := W;
  F10C := H;
  if F20 <> nil then
  begin
    F20.dep_004C0464;
    try
      dep_004AFC5C(0, 0, F108, F10C);
    finally
      F20.dep_004C04C8;
    end;
  end;
end;
end.
