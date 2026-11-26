unit GB0060FF78;
interface
type TV = class(TObject)
  procedure dep_00846A88(A: Integer);
end;
procedure sub_0060FF78(P: TV; A: Integer); stdcall;
implementation
procedure TV.dep_00846A88(A: Integer); begin end;
procedure sub_0060FF78(P: TV; A: Integer); stdcall;
begin
  try
    if P <> nil then P.dep_00846A88(A);
  except
  end;
end;
end.
