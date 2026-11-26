//@TS.sub_0055B884
unit GB0055B884;
interface
type
TD0055B634 = class(TObject)
  constructor dep_0055B634(A: Integer; S: TObject; B: Integer);
end;
TD0055B634C = class of TD0055B634;
TL = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
TS = class(TObject)
  F4: TL;
  function sub_0055B884(A, B: Integer): TD0055B634;
end;
var dep_0055B4BC: TD0055B634C;
implementation
constructor TD0055B634.dep_0055B634(A: Integer; S: TObject; B: Integer); begin end;
procedure TL.dep_0089DD90(P: Pointer); begin end;
function TS.sub_0055B884(A, B: Integer): TD0055B634;
var R: TD0055B634;
begin
  R := dep_0055B4BC.dep_0055B634(A, Self, B);
  F4.dep_0089DD90(R);
  Result := R;
end;
end.
