unit GB0070E9FC;
interface
type
TV0070E9FC = class;
TW0070E9FC_1 = class;
TV0070E9FC = class(TObject)
  Pad0: array[0..143] of Byte;
  F94: TW0070E9FC_1;
  function dep_0051FC8C(P0: Integer): Integer;
  procedure sub_0070E9FC(A: Integer);
end;
TW0070E9FC_1 = class(TObject)
  procedure dep_0051FC8C(P0: Integer);
end;
implementation
function TV0070E9FC.dep_0051FC8C(P0: Integer): Integer;
begin Result := 0; end;
procedure TW0070E9FC_1.dep_0051FC8C(P0: Integer);
begin end;
procedure TV0070E9FC.sub_0070E9FC(A: Integer);
begin
  if dep_0051FC8C(A) <> 0 then Exit;
  if Pointer(F94) = nil then Exit;
  F94.dep_0051FC8C(A);
end;
end.
