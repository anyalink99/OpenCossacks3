unit GB0064BC24;
interface
type
TE = class(TObject)
  function dep_00706090(A: Integer): Pointer;
end;
function dep_00705944: TE;
procedure sub_0064BC24(A, B, C: Integer); stdcall;
implementation
function TE.dep_00706090(A: Integer): Pointer; begin Result := nil; end;
function dep_00705944: TE; begin Result := nil; end;
procedure sub_0064BC24(A, B, C: Integer); stdcall;
  procedure dep_0064BB60(P: Pointer);
  begin
    if B = 0 then ;
  end;
begin
  dep_0064BB60(dep_00705944.dep_00706090(A));
end;
end.
