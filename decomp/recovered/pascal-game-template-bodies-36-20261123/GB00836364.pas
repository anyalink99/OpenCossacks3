unit GB00836364;
interface
type
TV00836364 = class;
TV00836364 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  function dep_008364A4: Integer;
  function dep_00836280(P0: Integer): Integer;
  procedure sub_00836364(A: Integer);
end;
procedure dep_00836058(P0: Integer);
implementation
function TV00836364.dep_008364A4: Integer;
begin Result := 0; end;
function TV00836364.dep_00836280(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00836058(P0: Integer);
begin end;
procedure TV00836364.sub_00836364(A: Integer);
var L0: Integer; I1: Integer;
begin
  if A = F10 then Exit;
  F10 := A;
  L0 := dep_008364A4;
  for I1 := (L0 - 1) downto 0 do begin
dep_00836058(dep_00836280(I1));
end;
end;
end.
