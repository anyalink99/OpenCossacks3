unit PilotUnit02;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

function sub_0041848C(A,B,C,D:Integer):Longword; stdcall;
implementation

function sub_0041848C(A,B,C,D:Integer):Longword; stdcall;

begin
Result := $80004001;
end;
end.
