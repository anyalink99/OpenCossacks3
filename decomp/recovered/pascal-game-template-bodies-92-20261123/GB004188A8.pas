//4188A8 43 @Outer
unit GB004188A8;
interface
function Outer: Pointer;
implementation
function dep_004082BC(H: Cardinal; P: PChar): Pointer; stdcall; begin Result := nil; end;
function Outer: Pointer;
var H: Cardinal;
  function sub_004188A8(Name: PChar; Def: Pointer): Pointer;
  begin
    Result := Def;
    if H <> 0 then
    begin
      Result := dep_004082BC(H, Name);
      if Result = nil then Result := Def;
    end;
  end;
begin
  H := 0;
  Result := sub_004188A8(nil, nil);
end;
end.
