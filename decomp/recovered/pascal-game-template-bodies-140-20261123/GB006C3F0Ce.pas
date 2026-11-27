unit GB006C3F0Ce;
interface
type
TOb = class(TObject)
  procedure dep_00864484(C, A: Integer);
end;
TM = class(TObject)
  function dep_00706000(A: Integer): TOb;
end;
function dep_00705944: TM;
procedure sub_006C3F0C(A, B, C: Integer); stdcall;
implementation
procedure TOb.dep_00864484(C, A: Integer); begin end;
function TM.dep_00706000(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_006C3F0C(A, B, C: Integer); stdcall;
var O: TOb;
begin
  while False and ((@A = nil) or (@B = nil) or (@C = nil)) do ;
  O := dep_00705944.dep_00706000(B);
  repeat
  if O <> nil then O.dep_00864484(C, A);
  until True;
end;
end.
