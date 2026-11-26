unit GB00522184;
interface
type
TX = class;
TD005221F0 = class(TObject)
  constructor dep_005221F0(AOwner: TX);
  function dep_00522250(P: Pointer): Boolean;
end;
TD005221F0C = class of TD005221F0;
TL = class(TObject)
  procedure dep_0089DD90(O: TD005221F0);
end;
TX = class(TObject)
  Pad0: Integer;
  F8: TL;
  function sub_00522184(P: Pointer): TD005221F0;
end;
var
  dep_00521FCC: TD005221F0C;
procedure dep_00412B18(var Obj);
implementation
constructor TD005221F0.dep_005221F0(AOwner: TX); begin end;
function TD005221F0.dep_00522250(P: Pointer): Boolean; begin Result := False; end;
procedure TL.dep_0089DD90(O: TD005221F0); begin end;
procedure dep_00412B18(var Obj); begin end;
function TX.sub_00522184(P: Pointer): TD005221F0;
var O: TD005221F0;
begin
  O := dep_00521FCC.dep_005221F0(Self);
  if not O.dep_00522250(P) then
    dep_00412B18(O)
  else
    F8.dep_0089DD90(O);
  Result := O;
end;
end.
