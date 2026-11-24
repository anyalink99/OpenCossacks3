unit GB00771184I0;
interface
type
TW00771184_0 = class;
TV00771184 = class;
TW00771184_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00771184 = class(TObject)
  Pad0: array[0..919] of Byte;
  F39C: TW00771184_0;
  procedure dep_0077110C(P0: Integer);
  procedure sub_00771184;
end;
implementation
procedure TV00771184.dep_0077110C(P0: Integer);
begin end;
procedure TV00771184.sub_00771184;
var I1: Integer;
begin
  for I1 := 0 to ((F39C.FC) - 1) do begin
dep_0077110C(I1);
end;
end;
end.
