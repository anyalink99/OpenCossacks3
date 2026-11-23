unit GB005A780C;
interface
type
TV005A780C = class;
TW005A780C_1 = class;
TV005A780C = class(TObject)
  Pad0: array[0..627] of Byte;
  F278: Integer;
  F27C: Integer;
  F280: Integer;
  procedure dep_0086C514(P0: TObject);
  procedure sub_005A780C(A: TW005A780C_1);
end;
TW005A780C_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
implementation
procedure TV005A780C.dep_0086C514(P0: TObject);
begin end;
procedure TW005A780C_1.V0;
begin end;
procedure TW005A780C_1.V1;
begin end;
procedure TW005A780C_1.V2;
begin end;
procedure TW005A780C_1.V3;
begin end;
procedure TW005A780C_1.V4(var P0; P1: Integer);
begin end;
procedure TV005A780C.sub_005A780C(A: TW005A780C_1);
begin
  A.V4(F27C, 1);
  A.V4(F278, 4);
  A.V4(F280, 4);
  dep_0086C514(A);
end;
end.
