unit GB008890D8;
interface
type
TW008890D8_0 = class;
TV008890D8 = class;
TW008890D8_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV008890D8 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: TW008890D8_0;
  procedure sub_008890D8(A: Integer);
end;
implementation
procedure TW008890D8_0.V0;
begin end;
procedure TW008890D8_0.V1;
begin end;
procedure TW008890D8_0.V2(P0: Integer);
begin end;
procedure TV008890D8.sub_008890D8(A: Integer);
begin
  F3C.V2(A);
end;
end.
