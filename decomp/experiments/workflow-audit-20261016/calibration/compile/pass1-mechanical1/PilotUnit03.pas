unit PilotUnit03;
interface
type PByte=^Byte;

function sub_005E9480(Frame: Pointer): Boolean; cdecl;
implementation

function sub_005E9480(Frame: Pointer): Boolean; cdecl;
begin Result := (PByte(Integer(Frame)-9)^ and 4) <> 0; end;
end.
