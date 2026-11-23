unit GB0088FC8C;
interface
type
TV0088FC8C = class;
TV0088FC8C = class(TObject)
  Pad0: array[0..331] of Byte;
  F150: Integer;
  F154: Integer;
  procedure sub_0088FC8C(A: Integer; B: Integer);
end;
procedure dep_004AFCAC(P0: Integer; P1: Integer); stdcall;
implementation
procedure dep_004AFCAC(P0: Integer; P1: Integer); stdcall;
begin end;
procedure TV0088FC8C.sub_0088FC8C(A: Integer; B: Integer);
begin
  if (A = F150) and (B = F154) then Exit;
  F150 := A;
  F154 := B;
  dep_004AFCAC(A, B);
end;
end.
