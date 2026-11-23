unit GB0061A87C;
interface
type
TV0061A87C = class;
TV0061A87C = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: Integer;
  function dep_004CC5C8: Integer;
  procedure sub_0061A87C(A: Integer; B: Integer; S0: Integer);
end;
procedure dep_007CA310(P0: Integer; P1: Integer);
implementation
function TV0061A87C.dep_004CC5C8: Integer;
begin Result := 0; end;
procedure dep_007CA310(P0: Integer; P1: Integer);
begin end;
procedure TV0061A87C.sub_0061A87C(A: Integer; B: Integer; S0: Integer);
begin
  if F6C = 0 then Exit;
  if dep_004CC5C8 = 0 then Exit;
  dep_007CA310(dep_004CC5C8, F6C);
end;
end.
