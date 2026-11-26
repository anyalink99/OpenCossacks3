unit GB0057091C;
//va=57091C
//size=62
//sym=sub_0057091C
//keep=@sub_0057091C
interface
function dep_00427C64(P: Pointer): Integer;
function sub_0057091C(var P: Pointer): Integer; cdecl;
implementation
function dep_00427C64(P: Pointer): Integer; begin Result := 0; end;
function sub_0057091C(var P: Pointer): Integer; cdecl;
begin
  try
    Result := dep_00427C64(P);
  except
    Result := -1;
  end;
end;
end.
