unit GB0086D510;
//sym TX.Destroy
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Pointer;
  destructor Destroy; override;
end;
var dep_00867038: Pointer;
procedure dep_00406E7C(var A: Pointer; T: Pointer);
implementation
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
destructor TX.Destroy;
begin
  dep_00406E7C(FC, dep_00867038);
  inherited Destroy;
end;
end.
