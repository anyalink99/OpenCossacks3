unit GB008406A0;
interface
type
TV008406A0 = class;
TW008406A0_1 = class;
TV008406A0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  procedure dep_008394B8(P0: TObject);
  procedure sub_008406A0(A: TW008406A0_1);
end;
TW008406A0_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
end;
implementation
procedure TV008406A0.dep_008394B8(P0: TObject);
begin end;
procedure TW008406A0_1.V0;
begin end;
procedure TW008406A0_1.V1;
begin end;
procedure TW008406A0_1.V2;
begin end;
procedure TW008406A0_1.V3(var P0; P1: Integer);
begin end;
procedure TV008406A0.sub_008406A0(A: TW008406A0_1);
begin
  if Pointer(A) = nil then Exit;
  dep_008394B8(A);
  A.V3(F10, 4);
  A.V3(FC, 4);
  A.V3(F14, 4);
  A.V3(F18, 12);
end;
end.
