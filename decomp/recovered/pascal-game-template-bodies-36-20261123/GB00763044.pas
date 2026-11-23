unit GB00763044;
interface
type
TW00763044_0 = class;
TV00763044 = class;
TW00763044_0 = class(TObject)

end;
TV00763044 = class(TObject)
  procedure dep_00762F84(P0: TObject);
  procedure dep_004CAB18(P0: TObject);
  procedure sub_00763044(A: TW00763044_0);
end;
TC00761EAC = class(TW00763044_0) end;
implementation
procedure TV00763044.dep_00762F84(P0: TObject);
begin end;
procedure TV00763044.dep_004CAB18(P0: TObject);
begin end;
procedure TV00763044.sub_00763044(A: TW00763044_0);
begin
  if (A is TC00761EAC) then begin
dep_00762F84(A);
end;
  dep_004CAB18(A);
end;
end.
