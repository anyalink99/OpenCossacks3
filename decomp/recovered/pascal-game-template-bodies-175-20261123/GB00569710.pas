unit GB00569710;
{$G+}
interface
uses GC00569710;
type
TX = class(TObject)
  procedure dep_00569740(const G1, G2: TVec4; A, B: Integer; C, D: Single; E, F: Integer);
  procedure sub_00569710(A, B: Integer; C, D: Single; E, F: Integer);
end;
implementation
procedure TX.dep_00569740(const G1, G2: TVec4; A, B: Integer; C, D: Single; E, F: Integer); begin end;
procedure TX.sub_00569710(A, B: Integer; C, D: Single; E, F: Integer);
begin
  dep_00569740(dep_008F4B44, dep_008F4B44, A, B, C, D, E, F);
end;
end.
