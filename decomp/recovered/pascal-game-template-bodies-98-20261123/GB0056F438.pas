unit GB0056F438;
interface
var dep_008F6F60: Cardinal;
procedure dep_004081EC(P: Cardinal); stdcall;
procedure sub_0056F438;
implementation
procedure dep_004081EC(P: Cardinal); stdcall; begin end;
procedure sub_0056F438;
begin
  try
    if dep_008F6F60 <> 0 then begin
      dep_004081EC(dep_008F6F60);
      dep_008F6F60 := 0;
    end;
  except
  end;
end;
end.
