unit GB0083A2CCW0;
interface
type
TV0083A2CC = class;
TW0083A2CC_1 = class;
TW0083A2CC_2 = class;
TV0083A2CC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: TW0083A2CC_2;
  procedure dep_00839454(P0: TObject);
  procedure sub_0083A2CC(A: TW0083A2CC_1);
end;
TW0083A2CC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Integer;
end;
TW0083A2CC_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00837038 = class(TW0083A2CC_1) end;
implementation
procedure TV0083A2CC.dep_00839454(P0: TObject);
begin end;
procedure TW0083A2CC_2.V0;
begin end;
procedure TW0083A2CC_2.V1;
begin end;
procedure TW0083A2CC_2.V2(P0: Integer);
begin end;
procedure TV0083A2CC.sub_0083A2CC(A: TW0083A2CC_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00837038) then Exit;
with TW0083A2CC_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14.V2(F14);
end;
end;
end.
