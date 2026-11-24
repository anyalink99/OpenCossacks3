unit GB0086EF20;
interface
type TMP0086EF20_38 = procedure(P0: Integer; var P1) of object;
type
TV0086EF20 = class;
TV0086EF20 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TMP0086EF20_38;
  procedure dep_0086EF48(P0: Integer);
  procedure sub_0086EF20(A: Integer);
end;
implementation
procedure TV0086EF20.dep_0086EF48(P0: Integer);
begin end;
procedure TV0086EF20.sub_0086EF20(A: Integer);
var S0: Byte;
begin
  S0 := 0;
  F38(A, S0);
  if S0 <> 0 then Exit;
  dep_0086EF48(A);
end;
end.
