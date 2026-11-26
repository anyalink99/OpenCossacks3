unit GB00570F50;
interface
type
TD00410DD4 = class(TObject)
  constructor dep_00410DD4(const Msg: string);
end;
TD00410DD4C = class of TD00410DD4;
var dep_0040AF14: TD00410DD4C;
procedure sub_00570F50(A: Integer);
implementation
constructor TD00410DD4.dep_00410DD4(const Msg: string); begin end;
procedure sub_00570F50(A: Integer);
begin
  if A < 0 then
  case A of
    -128: dep_0040AF14.dep_00410DD4('Read from Media.');
    -132: dep_0040AF14.dep_00410DD4('Not Vorbis data.');
    -134: dep_0040AF14.dep_00410DD4('Vorbis version mismatch.');
    -133: dep_0040AF14.dep_00410DD4('Invalid Vorbis header.');
    -129: dep_0040AF14.dep_00410DD4('Internal logic fault (bug or heap/stack corruption.');
  else
    dep_0040AF14.dep_00410DD4('Unknown Ogg error.');
  end;
end;
end.
