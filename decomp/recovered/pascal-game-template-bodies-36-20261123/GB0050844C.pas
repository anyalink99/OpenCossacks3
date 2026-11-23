unit GB0050844C;
interface
type
TV0050844C = class;
TW0050844C_1 = class;
TW0050844C_2 = class;
TV0050844C = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW0050844C_2;
  procedure dep_00506394(P0: TObject);
  procedure sub_0050844C(A: TW0050844C_1);
end;
TW0050844C_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW0050844C_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: TObject); virtual;
end;
implementation
procedure TV0050844C.dep_00506394(P0: TObject);
begin end;
procedure TW0050844C_1.V0;
begin end;
procedure TW0050844C_1.V1;
begin end;
procedure TW0050844C_1.V2(P0: Integer);
begin end;
procedure TW0050844C_2.V0;
begin end;
procedure TW0050844C_2.V1;
begin end;
procedure TW0050844C_2.V2;
begin end;
procedure TW0050844C_2.V3;
begin end;
procedure TW0050844C_2.V4;
begin end;
procedure TW0050844C_2.V5;
begin end;
procedure TW0050844C_2.V6;
begin end;
procedure TW0050844C_2.V7;
begin end;
procedure TW0050844C_2.V8(P0: TObject);
begin end;
procedure TV0050844C.sub_0050844C(A: TW0050844C_1);
begin
  dep_00506394(A);
  A.V2(0);
  F24.V8(A);
end;
end.
