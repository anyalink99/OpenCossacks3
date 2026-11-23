unit GB008778C8;
interface
type
TW008778C8_0 = class;
TW008778C8_1 = class;
TV008778C8 = class;
TW008778C8_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TW008778C8_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV008778C8 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW008778C8_1;
  procedure dep_00890DAC(P0: TObject);
  procedure sub_008778C8(A: TW008778C8_0);
end;
TC00874430 = class(TW008778C8_0) end;
implementation
procedure TW008778C8_1.V0;
begin end;
procedure TW008778C8_1.V1;
begin end;
procedure TW008778C8_1.V2(P0: Integer);
begin end;
procedure TV008778C8.dep_00890DAC(P0: TObject);
begin end;
procedure TV008778C8.sub_008778C8(A: TW008778C8_0);
begin
  if (A is TC00874430) then begin
F1C.V2(A.F1C);
end;
  dep_00890DAC(A);
end;
end.
