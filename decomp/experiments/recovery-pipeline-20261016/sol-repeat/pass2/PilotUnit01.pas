unit PilotUnit01;
interface
{$R-}{$Q-}{$B-}
type TObj=packed record Pad:array[0..15] of Byte; N:Integer; Pad2:array[0..3] of Byte; V:Byte; end; PObj=^TObj; TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

procedure sub_0062183C(P:PChar; V:Byte);
implementation

procedure sub_0062183C(P:PChar; V:Byte);

begin
PObj(P)^.V := V; PObj(P)^.N := 0;
end;
end.
