unit GB008462AC;
interface
type
TW008462AC_0 = class;
TV008462AC = class;
TW008462AC_0 = class(TObject)
  F4: Integer;
end;
TV008462AC = class(TObject)
  procedure dep_00845E38(P0: Integer);
  procedure sub_008462AC(A: TW008462AC_0);
end;
implementation
procedure TV008462AC.dep_00845E38(P0: Integer);
begin end;
procedure TV008462AC.sub_008462AC(A: TW008462AC_0);
begin
  if Pointer(A) = nil then Exit;
  dep_00845E38(A.F4);
end;
end.
