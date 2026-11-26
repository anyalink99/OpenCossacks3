unit GB008CB844;
{$G+}
interface
uses GC008CB844;
type
TC = class(TObject)
  procedure dep_00470518(B: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TC;
  Pad1: array[0..3] of Byte;
  F304: Integer;
  F308: TC;
  F30C: TC;
  F310: TC;
  Pad2: array[0..$360-$314-1] of Byte;
  F360: TC;
  F364: Integer;
  F368: TC;
  F36C: TC;
  F370: TC;
  procedure sub_008CB844(B: Boolean);
end;
implementation
procedure TC.dep_00470518(B: Boolean); begin end;
procedure TX.sub_008CB844(B: Boolean);
begin
  dep_00900034.F44.V25(not B);
  F2FC.dep_00470518(B);
  F360.dep_00470518(B);
  F30C.dep_00470518(B);
  F308.dep_00470518(B);
  F36C.dep_00470518(B);
  F368.dep_00470518(B);
  F310.dep_00470518(B);
  F370.dep_00470518(B);
end;
end.
