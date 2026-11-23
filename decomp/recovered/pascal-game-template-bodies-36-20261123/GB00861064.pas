unit GB00861064;
interface
type
TV00861064 = class;
TW00861064_1 = class;
TV00861064 = class(TObject)
  F4: TW00861064_1;
  Pad0: array[0..51] of Byte;
  F3C: Boolean;
  function dep_0086122C: Integer;
  function dep_00860FB4(P0: Integer): Integer;
  procedure sub_00861064(A: Integer);
end;
TW00861064_1 = class(TObject)
  Pad0: array[0..111] of Byte;
  F74: Byte;
end;
procedure dep_0085FEDC(P0: Integer; P1: Integer);
implementation
function TV00861064.dep_0086122C: Integer;
begin Result := 0; end;
function TV00861064.dep_00860FB4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0085FEDC(P0: Integer; P1: Integer);
begin end;
procedure TV00861064.sub_00861064(A: Integer);
var L0: Integer; I1: Integer;
begin
  if not F3C then Exit;
  if F4.F74 <> 2 then Exit;
  L0 := dep_0086122C;
  for I1 := (L0 - 1) downto 0 do begin
dep_0085FEDC(dep_00860FB4(I1), A);
end;
end;
end.
