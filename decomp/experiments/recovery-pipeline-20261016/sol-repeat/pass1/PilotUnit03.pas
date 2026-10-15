unit PilotUnit03;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

procedure sub_0062183C(P:PChar; V:Byte);
implementation

procedure sub_0062183C(P:PChar; V:Byte);

begin
P[$18] := Char(V); PInteger(P+$10)^ := 0;
end;
end.
