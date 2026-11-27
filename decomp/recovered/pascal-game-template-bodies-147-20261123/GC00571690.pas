unit GC00571690;
{$G+}
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TALGetSourcei = procedure(S: Cardinal; P: Integer; V: Pointer); cdecl;
TALSourcefv = procedure(S: Cardinal; P: Integer; V: Pointer); cdecl;
TALSourcef = procedure(S: Cardinal; P: Integer; V: Single); cdecl;
TALSourcePlay = procedure(S: Cardinal); cdecl;
var
  dep_009034F8: TALGetSourcei;
  dep_009034F4: TALSourcefv;
  dep_009034EC: TALSourcef;
  dep_00903510: TALSourcePlay;
  dep_008F4BD4: Single;
  dep_008F4B34: TVec4;
implementation
end.
