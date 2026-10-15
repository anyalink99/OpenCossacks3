unit PilotUnit10;
interface
type PPChar=^PChar; PByte=^Byte; PPointer=^Pointer; PConfig=^TConfig; TConfig=packed record Pad:array[0..771] of Byte; Limit:Integer; end;

function sub_008BB030(Frame:Pointer):Integer; cdecl;
implementation

function sub_008BB030(Frame:Pointer):Integer; cdecl;
var P:PChar; begin Result:=0; P:=PPChar(Integer(Frame)-4)^; if P^=#9 then begin Result:=1; PByte(Integer(Frame)-5)^:=1; Exit; end; while (P^=' ') and (Result<PConfig(PPointer(Integer(Frame)-12)^)^.Limit) do begin Inc(Result); Inc(P); PByte(Integer(Frame)-5)^:=1; end; if (P^=#9) and (Result<PConfig(PPointer(Integer(Frame)-12)^)^.Limit) then Inc(Result); end;
end.
