unit PilotUnit16;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;
procedure SetValue(P,V:Integer);
procedure Notify(V,P,Zero:Integer);
procedure sub_0081FA78(P:PInts; V:Integer; Flag:Boolean);
implementation
procedure SetValue(P,V:Integer);
begin  end;
procedure Notify(V,P,Zero:Integer);
begin  end;
procedure sub_0081FA78(P:PInts; V:Integer; Flag:Boolean);

begin
SetValue(P^[2],V); if Flag then Notify(V,Integer(P),0);
end;
end.
