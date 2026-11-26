unit GB005476B8;
//SYM TX.sub_005476B8
interface
type
TC = class(TObject) F4: Pointer; end;
TB = class(TObject) Pad0: array[0..$C-5] of Byte; FC: TC; end;
TBA = array[0..1000] of TB;
TA8 = class(TObject) F4: Integer; F8: ^TBA; end;
TA4b = class(TObject) Pad0: array[0..$C-5] of Byte; FC: Integer; end;
TA4 = class(TObject) F4: TA4b; end;
TX = class(TObject)
  F4: TA4;
  F8: TA8;
  function sub_005476B8(P: Pointer): Integer;
end;
procedure dep_0089DD90(O: Pointer; P: Pointer);
implementation
procedure dep_0089DD90(O: Pointer; P: Pointer); begin end;
function TX.sub_005476B8(P: Pointer): Integer;
var I: Integer;
begin
  I := F4.F4.FC - 1;
  dep_0089DD90(F8.F8^[I].FC.F4, P);
  Result := I;
end;
end.
