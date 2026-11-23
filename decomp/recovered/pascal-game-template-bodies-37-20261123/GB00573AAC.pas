unit GB00573AAC;
interface
type
TV00573AAC = class;
TV00573AAC = class(TObject)
  function dep_00573968: Integer;
  function sub_00573AAC: Integer;
end;
function dep_00567AB4(P0: Integer): Integer;
implementation
function TV00573AAC.dep_00573968: Integer;
begin Result := 0; end;
function dep_00567AB4(P0: Integer): Integer;
begin Result := 0; end;
function TV00573AAC.sub_00573AAC: Integer;
begin
  if dep_00573968 <> 0 then begin
Result := dep_00567AB4(dep_00573968);
Exit;
end;
  Result := 0;
end;
end.
