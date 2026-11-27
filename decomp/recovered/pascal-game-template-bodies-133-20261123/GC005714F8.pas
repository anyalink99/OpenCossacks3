unit GC005714F8;
interface
type
TGen = procedure(N: Integer; P: Pointer); cdecl;
TSrci = procedure(S: Cardinal; P: Integer; V: Integer); cdecl;
TPlay = procedure(S: Cardinal); cdecl;
var dep_009034D4: TGen; dep_009034E0: TSrci; dep_009034EC: TSrci; dep_00903510: TPlay;
implementation
end.
