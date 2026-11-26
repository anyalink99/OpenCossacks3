unit GB004A9C50;
//M TL.sub_004A9C50
interface
type
TVec3 = record X, Y, Z: Single; end;
TVA = array[0..0] of TVec3;
PVA = ^TVA;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..$24-$14-1] of Byte;
  F24: PVA;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16(N: Integer); virtual;
  procedure sub_004A9C50(const A, B, C: TVec3);
end;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16(N: Integer); begin end;
procedure TL.sub_004A9C50(const A, B, C: TVec3);
begin
  Inc(F8, 3);
  while FC < F8 do V16(FC + F10);
  F24^[F8 - 3] := A;
  F24^[F8 - 2] := B;
  F24^[F8 - 1] := C;
end;
end.
