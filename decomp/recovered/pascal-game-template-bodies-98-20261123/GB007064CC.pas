unit GB007064CC;
interface
type TX = class(TObject)
  function sub_007064CC(P: Pointer): Integer;
end;
function dep_004095CC(P: Pointer): Integer;

implementation
function dep_004095CC(P: Pointer): Integer; begin Result := 0; end;
function TX.sub_007064CC(P: Pointer): Integer;
begin
  try
    Result := dep_004095CC(P);
  except
    Result := 0;
  end;
end;
end.
