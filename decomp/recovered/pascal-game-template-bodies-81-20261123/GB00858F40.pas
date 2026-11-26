unit GB00858F40;
interface
type
TI = class(TObject)
  F4: Integer;
end;
TX = class(TObject)
  function dep_00859110: Integer;
  function dep_008590E0(I: Integer): TI;
  function sub_00858F40(P: TX): Boolean;
end;
implementation
function TX.dep_00859110: Integer; begin Result := 0; end;
function TX.dep_008590E0(I: Integer): TI; begin Result := nil; end;
function TX.sub_00858F40(P: TX): Boolean;
var I: Integer;
begin
  Result := (P <> nil) and (P.dep_00859110 = dep_00859110);
  if Result then
    for I := 0 to dep_00859110 - 1 do
      if dep_008590E0(I).F4 <> P.dep_008590E0(I).F4 then begin
        Result := False;
        Break;
      end;
end;
end.
