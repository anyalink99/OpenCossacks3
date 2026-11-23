unit GB005411EC;
interface
type
TW005411EC_0 = class;
TV005411EC = class;
TW005411EC_0 = class(TObject)

end;
TV005411EC = class(TObject)
  procedure dep_005411DC;
  procedure dep_004CC248(P0: TObject);
  procedure sub_005411EC(A: TW005411EC_0);
end;
TC0053EBAC = class(TW005411EC_0) end;
implementation
procedure TV005411EC.dep_005411DC;
begin end;
procedure TV005411EC.dep_004CC248(P0: TObject);
begin end;
procedure TV005411EC.sub_005411EC(A: TW005411EC_0);
begin
  if (A is TC0053EBAC) then begin
dep_005411DC;
Exit;
end;
  dep_004CC248(A);
end;
end.
