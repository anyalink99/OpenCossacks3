unit GB008420C4;
interface
type
TV008420C4 = class;
TW008420C4_1 = class;
TV008420C4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..7] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  procedure dep_008394B8(P0: TObject);
  procedure sub_008420C4(A: TW008420C4_1);
end;
TW008420C4_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
end;
implementation
procedure TV008420C4.dep_008394B8(P0: TObject);
begin end;
procedure TW008420C4_1.V0;
begin end;
procedure TW008420C4_1.V1;
begin end;
procedure TW008420C4_1.V2;
begin end;
procedure TW008420C4_1.V3(var P0; P1: Integer);
begin end;
procedure TV008420C4.sub_008420C4(A: TW008420C4_1);
begin
  if Pointer(A) = nil then Exit;
  dep_008394B8(A);
  A.V3(FC, 12);
  A.V3(F18, 1);
  A.V3(F1C, 4);
  A.V3(F20, 4);
  A.V3(F24, 4);
end;
end.
