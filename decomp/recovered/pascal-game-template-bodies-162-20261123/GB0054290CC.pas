unit GB0054290CC;
interface
type
TOpts = set of 0..7;
TP = class(TObject)
  procedure v000; virtual; abstract;
  procedure v004; virtual; abstract;
  procedure v008; virtual; abstract;
  procedure v00C; virtual; abstract;
  procedure v010; virtual; abstract;
  procedure v014; virtual; abstract;
  procedure v018; virtual; abstract;
  procedure v01C; virtual; abstract;
  procedure v020; virtual; abstract;
  procedure v024; virtual; abstract;
  procedure v028; virtual; abstract;
  procedure v02C; virtual; abstract;
  procedure v030; virtual; abstract;
  procedure v034; virtual; abstract;
  procedure v038; virtual; abstract;
  procedure v03C; virtual; abstract;
  procedure v040; virtual; abstract;
  procedure v044; virtual; abstract;
  procedure v048; virtual; abstract;
  procedure v04C; virtual; abstract;
  procedure v050; virtual; abstract;
  procedure v054; virtual; abstract;
  procedure v058; virtual; abstract;
  procedure v05C; virtual; abstract;
  procedure v060; virtual; abstract;
  procedure v064; virtual; abstract;
  procedure v068; virtual; abstract;
  procedure v06C; virtual; abstract;
  procedure v070; virtual; abstract;
  procedure v074; virtual; abstract;
  procedure v078; virtual; abstract;
  procedure v07C; virtual; abstract;
  procedure v080; virtual; abstract;
  procedure v084; virtual; abstract;
  procedure v088; virtual; abstract;
  procedure v08C; virtual; abstract;
  procedure v090; virtual; abstract;
  procedure v094; virtual; abstract;
  procedure v098; virtual; abstract;
  procedure v09C; virtual; abstract;
  procedure vA0; virtual; abstract;
end;
TX = class(TP)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TOpts;
  procedure SetOptions(V: TOpts);
end;
implementation
procedure TX.SetOptions(V: TOpts);
begin
  while False and (@V = nil) do ;
  if FC8 <> V then
  begin
    FC8 := V;
    vA0;
  end;
end;
end.
