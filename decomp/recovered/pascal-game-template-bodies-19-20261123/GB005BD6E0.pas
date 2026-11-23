unit GB005BD6E0;
interface
type
TV005BD6E0 = class;
TW005BD6E0_1 = class;
TV005BD6E0 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW005BD6E0_1;
  Pad1: array[0..3] of Byte;
  F50: Integer;
  Pad2: array[0..11] of Byte;
  F60: Single;
  F64: Single;
  F68: Single;
  F6C: Single;
  function dep_005BD6C4: Boolean;
  procedure dep_005BD56C;
  procedure sub_005BD6E0;
end;
TW005BD6E0_1 = class(TObject)
  procedure dep_004C0F5C;
  procedure dep_004C0FB8(const P0: AnsiString; P1: Integer);
  procedure dep_004C102C(const P0: AnsiString; var P1);
  procedure dep_004C0F90(const P0: AnsiString; P1: Single);
end;
implementation
function TV005BD6E0.dep_005BD6C4: Boolean;
begin Result := False; end;
procedure TV005BD6E0.dep_005BD56C;
begin end;
procedure TW005BD6E0_1.dep_004C0F5C;
begin end;
procedure TW005BD6E0_1.dep_004C0FB8(const P0: AnsiString; P1: Integer);
begin end;
procedure TW005BD6E0_1.dep_004C102C(const P0: AnsiString; var P1);
begin end;
procedure TW005BD6E0_1.dep_004C0F90(const P0: AnsiString; P1: Single);
begin end;
procedure TV005BD6E0.sub_005BD6E0;
begin
  if not dep_005BD6C4 then Exit;
  if Pointer(F48) = nil then begin
dep_005BD56C;
end;
  F48.dep_004C0F5C;
  F48.dep_004C0FB8('texUnit0', 0);
  F48.dep_004C102C('filterColor', F50);
  F48.dep_004C0F90('filterStart', F60);
  F48.dep_004C0F90('filterEnd', F64);
  F48.dep_004C0F90('smoothStart', F68);
  F48.dep_004C0F90('smoothEnd', F6C);
end;
end.
