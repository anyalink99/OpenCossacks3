unit GB004A9D4C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVArr = array[0..0] of TVec3;
PVArr = ^TVArr;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  Pad0: array[0..$24-$10-1] of Byte;
  F24: PVArr;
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
  procedure SetCapacity(N: Integer); virtual;
  procedure sub_004A9D4C(B: TX);
end;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.SetCapacity(N: Integer); begin end;
procedure TX.sub_004A9D4C(B: TX);
begin
  if (B <> nil) and (B.F8 > 0) then begin
    if F8 + B.F8 > FC then SetCapacity(F8 + B.F8);
    Move(B.F24^, F24^[F8], B.F8 * SizeOf(TVec3));
    Inc(F8, B.F8);
  end;
end;
end.
