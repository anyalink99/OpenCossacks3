unit GB008446E0;
interface
type
TW008446E0_0 = class;
TV008446E0 = class;
TW008446E0_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV008446E0 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW008446E0_0;
  procedure sub_008446E0(A: Integer);
end;
implementation
procedure TW008446E0_0.V0;
begin end;
procedure TW008446E0_0.V1;
begin end;
procedure TW008446E0_0.V2(P0: Integer);
begin end;
procedure TV008446E0.sub_008446E0(A: Integer);
begin
  F20.V2(A);
end;
end.
