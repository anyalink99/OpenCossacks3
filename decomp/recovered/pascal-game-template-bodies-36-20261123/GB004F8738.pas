unit GB004F8738;
interface
type
TV004F8738 = class;
TW004F8738_1 = class;
TV004F8738 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Integer;
  F68: AnsiString;
  F6C: Integer;
  procedure dep_004F84BC(P0: TObject);
  procedure sub_004F8738(A: TW004F8738_1);
end;
TW004F8738_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
  procedure V3; virtual;
  procedure V4(const P0: AnsiString); virtual;
end;
implementation
procedure TV004F8738.dep_004F84BC(P0: TObject);
begin end;
procedure TW004F8738_1.V0;
begin end;
procedure TW004F8738_1.V1;
begin end;
procedure TW004F8738_1.V2(P0: Integer);
begin end;
procedure TW004F8738_1.V3;
begin end;
procedure TW004F8738_1.V4(const P0: AnsiString);
begin end;
procedure TV004F8738.sub_004F8738(A: TW004F8738_1);
begin
  dep_004F84BC(A);
  A.V2(0);
  A.V4(F68);
  A.V2(F64);
  A.V2(F6C);
end;
end.
