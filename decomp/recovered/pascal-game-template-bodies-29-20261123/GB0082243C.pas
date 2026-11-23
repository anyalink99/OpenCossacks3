unit GB0082243C;
interface
type
TW0082243C_0 = class;
TW0082243C_1 = class;
TV0082243C = class;
TW0082243C_3 = class;
TW0082243C_0 = class(TObject)
  function dep_004CB730: Integer;
end;
TW0082243C_1 = class(TObject)

end;
TV0082243C = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TW0082243C_3;
  procedure sub_0082243C(A: TW0082243C_0);
end;
TW0082243C_3 = class(TObject)
  function dep_0089DF30(P0: Integer): TW0082243C_1;
  procedure dep_0089DE54(P0: Integer);
end;
implementation
function TW0082243C_0.dep_004CB730: Integer;
begin Result := 0; end;
function TW0082243C_3.dep_0089DF30(P0: Integer): TW0082243C_1;
begin Result := nil; end;
procedure TW0082243C_3.dep_0089DE54(P0: Integer);
begin end;
procedure TV0082243C.sub_0082243C(A: TW0082243C_0);
var L0: TW0082243C_1;
begin
  if A = nil then Exit;
  L0 := FC0.dep_0089DF30(A.dep_004CB730);
  FC0.dep_0089DE54(A.dep_004CB730);
  L0.Destroy;
end;
end.
