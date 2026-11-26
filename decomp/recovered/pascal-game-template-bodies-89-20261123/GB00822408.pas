unit GB00822408;
interface
type
TD0081F3EC = class(TObject)
  constructor dep_0081F3EC(AOwner: TObject; B: Pointer);
end;
TD0081F3ECC = class of TD0081F3EC;
TL = class(TObject)
  procedure dep_0089DF80(A: Integer; O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: TL;
  function sub_00822408(A: Integer; B: Pointer): TD0081F3EC;
end;
var dep_0081EC58: TD0081F3ECC;
implementation
constructor TD0081F3EC.dep_0081F3EC(AOwner: TObject; B: Pointer); begin end;
procedure TL.dep_0089DF80(A: Integer; O: TObject); begin end;
function TX.sub_00822408(A: Integer; B: Pointer): TD0081F3EC;
begin
  if B <> nil then begin
    Result := dep_0081EC58.dep_0081F3EC(Self, B);
    FC0.dep_0089DF80(A, Result);
  end;
end;
end.
