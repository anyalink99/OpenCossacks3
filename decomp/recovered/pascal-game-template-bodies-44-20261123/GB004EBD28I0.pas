unit GB004EBD28I0;
interface
type
TV004EBD28 = class;
TW004EBD28_1 = class;
TV004EBD28 = class(TObject)
  F4: TW004EBD28_1;
  procedure sub_004EBD28(A: Integer);
end;
TW004EBD28_1 = class(TObject)

end;
TC004E8328 = class(TW004EBD28_1) end;
procedure dep_004EE470(P0: TObject; P1: Integer);
implementation
procedure dep_004EE470(P0: TObject; P1: Integer);
begin end;
procedure TV004EBD28.sub_004EBD28(A: Integer);
begin
  if (F4) = nil then Exit;
  if not ((F4) is TC004E8328) then Exit;
  dep_004EE470((F4), A);
end;
end.
