unit GB006102DC;
interface
procedure dep_008469A8(P: Pointer);
procedure sub_006102DC(P: Pointer); stdcall;
implementation
procedure dep_008469A8(P: Pointer); begin end;
procedure sub_006102DC(P: Pointer); stdcall;
var O: Pointer;
begin
  O := P;
  try
    if O <> nil then dep_008469A8(O);
  except
  end;
end;
end.
