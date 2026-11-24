unit GB007EFEC8I0;
interface
type
TV007EFEC8 = class;
TW007EFEC8_1 = class;
TV007EFEC8 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW007EFEC8_1;
  Pad1: array[0..55] of Byte;
  F6C: Integer;
  procedure sub_007EFEC8(A: Integer);
end;
TW007EFEC8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): Integer;
end;
procedure dep_007F83B8(P0: Integer);
implementation
function TW007EFEC8_1.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_007F83B8(P0: Integer);
begin end;
procedure TV007EFEC8.sub_007EFEC8(A: Integer);
var I1: Integer;
begin
  if A = F6C then Exit;
  F6C := A;
  for I1 := 0 to ((F30.FC) - 1) do begin
dep_007F83B8(F30.dep_0089DF30(I1));
end;
end;
end.
