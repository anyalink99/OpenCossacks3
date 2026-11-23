unit GB0085AF44;
interface
type
TV0085AF44 = class;
TV0085AF44 = class(TObject)
  function dep_0085AF28(P0: Byte): Integer;
  function sub_0085AF44(A: Integer): Boolean;
end;
function dep_0085A864(P0: Integer): Integer;
implementation
function TV0085AF44.dep_0085AF28(P0: Byte): Integer;
begin Result := 0; end;
function dep_0085A864(P0: Integer): Integer;
begin Result := 0; end;
function TV0085AF44.sub_0085AF44(A: Integer): Boolean;
begin
  if (A < 0) or (A >= dep_0085A864(dep_0085AF28(2))) then begin
if (A < -7) or (A >= 0) then begin
Result := False;
Exit;
end;
end;
  Result := True;
end;
end.
