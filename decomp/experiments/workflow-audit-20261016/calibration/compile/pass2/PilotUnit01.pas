unit PilotUnit01;
interface
type PBytes=^TBytes; TBytes=array[0..65535] of Byte;

function sub_005E9480(Frame: Pointer): Boolean; cdecl;
implementation

function sub_005E9480(Frame: Pointer): Boolean; cdecl;
begin Result := (PBytes(Frame)^[-9] and 4) <> 0; end;
end.
