unit GB0077110C;
interface
type
TV0077110C = class;
TW0077110C_1 = class;
TW0077110C_2 = class;
TW0077110C_3 = class;
TV0077110C = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: TW0077110C_1;
  Pad1: array[0..215] of Byte;
  F39C: TW0077110C_2;
  function dep_007712F0(P0: Integer): TW0077110C_3;
  procedure dep_0076C95C;
  procedure sub_0077110C(A: Integer; B: Integer);
end;
TW0077110C_1 = class(TObject)
  procedure dep_00863A38(P0: Integer);
end;
TW0077110C_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW0077110C_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
function TV0077110C.dep_007712F0(P0: Integer): TW0077110C_3;
begin Result := nil; end;
procedure TV0077110C.dep_0076C95C;
begin end;
procedure TW0077110C_1.dep_00863A38(P0: Integer);
begin end;
procedure TV0077110C.sub_0077110C(A: Integer; B: Integer);
begin
  try
if (F2C0 <> nil) and (A >= 0) and (A < F39C.FC) and (dep_007712F0(A).F8 <> 0) then begin
F2C0.dep_00863A38(dep_007712F0(A).F8);
dep_0076C95C;
end;
except

end;
end;
end.
