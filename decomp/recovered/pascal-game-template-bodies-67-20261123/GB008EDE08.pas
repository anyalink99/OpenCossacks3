unit GB008EDE08;
interface
type
TV008EDE08 = class;
TW008EDE08_1 = class;
TW008EDE08_2 = class;
TV008EDE08 = class(TObject)
  function dep_0042E9E4: Integer;
  function dep_0042E9B8(P0: Integer): TW008EDE08_1;
  function sub_008EDE08(A: Integer): Integer;
end;
TW008EDE08_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW008EDE08_2;
end;
TW008EDE08_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV008EDE08.dep_0042E9E4: Integer;
begin Result := 0; end;
function TV008EDE08.dep_0042E9B8(P0: Integer): TW008EDE08_1;
begin Result := nil; end;
function TW008EDE08_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV008EDE08.sub_008EDE08(A: Integer): Integer;
var I1: Integer;
begin
  for I1 := (dep_0042E9E4 - 1) downto 0 do begin
if dep_0042E9B8(I1).F8.dep_0040BE30(A) then begin
Result := Integer(dep_0042E9B8(I1));
Exit;
end;
end;
  Result := 0;
end;
end.
