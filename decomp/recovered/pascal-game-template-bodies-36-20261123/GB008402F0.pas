unit GB008402F0;
interface
type
TW008402F0_0 = class;
TV008402F0 = class;
TW008402F0_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV008402F0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  procedure dep_00839488(P0: TObject);
  procedure sub_008402F0(A: TW008402F0_0);
end;
implementation
procedure TW008402F0_0.V0;
begin end;
procedure TW008402F0_0.V1;
begin end;
procedure TW008402F0_0.V2;
begin end;
procedure TW008402F0_0.V3;
begin end;
procedure TW008402F0_0.V4(var P0; P1: Integer);
begin end;
procedure TV008402F0.dep_00839488(P0: TObject);
begin end;
procedure TV008402F0.sub_008402F0(A: TW008402F0_0);
begin
  if A = nil then Exit;
  dep_00839488(A);
  A.V4(FC, 4);
  A.V4(F10, 4);
  A.V4(F14, 4);
  A.V4(F18, 12);
end;
end.
