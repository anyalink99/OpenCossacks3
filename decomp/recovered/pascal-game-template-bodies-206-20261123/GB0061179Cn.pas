unit GB0061179Cn;
interface
procedure dep_004081EC(P: Pointer); stdcall;
function sub_0061179C(P: Pointer): Boolean; stdcall;
implementation
procedure dep_004081EC(P: Pointer); stdcall; begin end;
function sub_0061179C(P: Pointer): Boolean; stdcall;
begin
  try
    if P <> nil then dep_004081EC(P);
    Result := True;
  except
    Result := False;
  end;
end;
end.
