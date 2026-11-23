unit GB005BC874;
interface
type
TV005BC874 = class;
TW005BC874_1 = class;
TV005BC874 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW005BC874_1;
  Pad1: array[0..3] of Byte;
  F50: Single;
  function dep_005BC858: Boolean;
  procedure dep_005BC700;
  procedure sub_005BC874;
end;
TW005BC874_1 = class(TObject)
  procedure dep_004C0F5C;
  procedure dep_004C0FB8(const P0: AnsiString; P1: Integer);
  procedure dep_004C0F90(const P0: AnsiString; P1: Single);
end;
implementation
function TV005BC874.dep_005BC858: Boolean;
begin Result := False; end;
procedure TV005BC874.dep_005BC700;
begin end;
procedure TW005BC874_1.dep_004C0F5C;
begin end;
procedure TW005BC874_1.dep_004C0FB8(const P0: AnsiString; P1: Integer);
begin end;
procedure TW005BC874_1.dep_004C0F90(const P0: AnsiString; P1: Single);
begin end;
procedure TV005BC874.sub_005BC874;
begin
  if not dep_005BC858 then Exit;
  if Pointer(F48) = nil then begin
dep_005BC700;
end;
  F48.dep_004C0F5C;
  F48.dep_004C0FB8('texUnit0', 0);
  F48.dep_004C0F90('offset', F50);
end;
end.
