unit GB0057DAE4;
interface
type
TV0057DAE4 = class;
TW0057DAE4_1 = class;
TV0057DAE4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  Pad1: array[0..3] of Byte;
  F24: Integer;
  procedure sub_0057DAE4(A: TW0057DAE4_1);
end;
TW0057DAE4_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
  procedure dep_00846A88(P0: Integer);
end;
implementation
procedure TW0057DAE4_1.V0;
begin end;
procedure TW0057DAE4_1.V1;
begin end;
procedure TW0057DAE4_1.V2;
begin end;
procedure TW0057DAE4_1.V3;
begin end;
procedure TW0057DAE4_1.V4(var P0; P1: Integer);
begin end;
procedure TW0057DAE4_1.dep_00846A88(P0: Integer);
begin end;
procedure TV0057DAE4.sub_0057DAE4(A: TW0057DAE4_1);
begin
  if Pointer(A) = nil then Exit;
  A.dep_00846A88(F8);
  A.V4(F24, 16);
  A.V4(FC, 4);
  A.V4(F10, 4);
  A.V4(F18, 4);
  A.V4(F14, 4);
  A.V4(F1C, 4);
end;
end.
