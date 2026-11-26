unit GB006103C4;
interface
procedure dep_00404574(P: Pointer);
procedure sub_006103C4(P: Pointer); stdcall;
implementation
procedure dep_00404574(P: Pointer); begin end;
procedure sub_006103C4(P: Pointer); stdcall;
var O: Pointer;
begin
  O := P;
  try
    if O <> nil then dep_00404574(O);
  except
  end;
end;
end.
