unit GB004F31F0W0;
interface
type
TW004F31F0_0 = class;
TW004F31F0_1 = class;
TV004F31F0 = class;
TW004F31F0_0 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  FAC: Byte;
  FAD: Byte;
end;
TW004F31F0_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV004F31F0 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TW004F31F0_1;
  FAC: Byte;
  FAD: Byte;
  procedure dep_004CD084(P0: TObject);
  procedure sub_004F31F0(A: TW004F31F0_0);
end;
TC004F2A00 = class(TW004F31F0_0) end;
implementation
procedure TW004F31F0_1.V0;
begin end;
procedure TW004F31F0_1.V1;
begin end;
procedure TW004F31F0_1.V2(P0: Integer);
begin end;
procedure TV004F31F0.dep_004CD084(P0: TObject);
begin end;
procedure TV004F31F0.sub_004F31F0(A: TW004F31F0_0);
begin
  if (A is TC004F2A00) then begin
with TW004F31F0_0(A) do begin
Self.FA8.V2(FA8);
Self.FAC := FAC;
Self.FAD := FAD;
end;
end else begin
dep_004CD084(A);
end;
end;
end.
