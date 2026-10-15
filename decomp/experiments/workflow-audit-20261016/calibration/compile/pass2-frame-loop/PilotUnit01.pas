unit PilotUnit01;
interface
type PPtrs=^TPtrs; TPtrs=array[0..65535] of Pointer; PBytes=^TBytes; TBytes=array[0..65535] of Byte; PConfig=^TConfig; TConfig=packed record Pad:array[0..771] of Byte; Limit:Integer; end;

function sub_008BB030(Frame:Pointer):Integer; cdecl;
implementation

function sub_008BB030(Frame:Pointer):Integer; cdecl;
var P:PChar; begin Result:=0; P:=PChar(PPtrs(Frame)^[-1]); if P^=#9 then begin Result:=1; PBytes(Frame)^[-5]:=1; Exit; end; while (P^=' ') and (Result<PConfig(PPtrs(Frame)^[-3])^.Limit) do begin Inc(Result); Inc(P); PBytes(Frame)^[-5]:=1; end; if (P^=#9) and (Result<PConfig(PPtrs(Frame)^[-3])^.Limit) then Inc(Result); end;
end.
