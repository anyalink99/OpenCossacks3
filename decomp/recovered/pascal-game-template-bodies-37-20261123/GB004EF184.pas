unit GB004EF184;
interface
type
TV004EF184 = class;
TW004EF184_1 = class;
TV004EF184 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Integer;
  F30: Integer;
  function dep_004EF158: TW004EF184_1;
  procedure sub_004EF184(A: Integer);
end;
TW004EF184_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
procedure dep_0089151C(var P0);
implementation
function TV004EF184.dep_004EF158: TW004EF184_1;
begin Result := nil; end;
procedure TW004EF184_1.V0;
begin end;
procedure TW004EF184_1.V1;
begin end;
procedure TW004EF184_1.V2(P0: Integer);
begin end;
procedure dep_0089151C(var P0);
begin end;
procedure TV004EF184.sub_004EF184(A: Integer);
begin
  if F2C <> 0 then Exit;
  if A <> 0 then begin
dep_004EF158.V2(A);
end else begin
dep_0089151C(F30);
end;
end;
end.
