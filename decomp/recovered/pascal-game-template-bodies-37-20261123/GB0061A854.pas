unit GB0061A854;
interface
type
TV0061A854 = class;
TV0061A854 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
  function dep_004CC5C8: Integer;
  procedure sub_0061A854;
end;
procedure dep_007CA310(P0: Integer; P1: Integer);
implementation
function TV0061A854.dep_004CC5C8: Integer;
begin Result := 0; end;
procedure dep_007CA310(P0: Integer; P1: Integer);
begin end;
procedure TV0061A854.sub_0061A854;
begin
  if F68 = 0 then Exit;
  if dep_004CC5C8 = 0 then Exit;
  dep_007CA310(dep_004CC5C8, F68);
end;
end.
