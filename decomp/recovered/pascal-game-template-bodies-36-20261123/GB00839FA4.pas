unit GB00839FA4;
interface
type
TW00839FA4_0 = class;
TV00839FA4 = class;
TW00839FA4_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV00839FA4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  procedure dep_00839488(P0: TObject);
  procedure sub_00839FA4(A: TW00839FA4_0);
end;
implementation
procedure TW00839FA4_0.V0;
begin end;
procedure TW00839FA4_0.V1;
begin end;
procedure TW00839FA4_0.V2;
begin end;
procedure TW00839FA4_0.V3;
begin end;
procedure TW00839FA4_0.V4(var P0; P1: Integer);
begin end;
procedure TV00839FA4.dep_00839488(P0: TObject);
begin end;
procedure TV00839FA4.sub_00839FA4(A: TW00839FA4_0);
begin
  if A = nil then Exit;
  dep_00839488(A);
  A.V4(FC, 1);
  A.V4(F10, 4);
end;
end.
