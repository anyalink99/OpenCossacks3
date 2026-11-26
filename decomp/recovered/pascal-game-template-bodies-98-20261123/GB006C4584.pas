unit GB006C4584;
interface
procedure dep_00402EAC(P: Pointer);
procedure sub_006C4584(P: Pointer); stdcall;
implementation
procedure dep_00402EAC(P: Pointer); begin end;
procedure sub_006C4584(P: Pointer); stdcall;
var O: Pointer;
begin
  O := P;
  try
    if O <> nil then dep_00402EAC(O);
  except
  end;
end;
end.
