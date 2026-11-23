unit GB0078DDCC;
interface
type
TW0078DDCC_0 = class;
TV0078DDCC = class;
TW0078DDCC_2 = class;
TW0078DDCC_0 = class(TObject)

end;
TV0078DDCC = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0078DDCC_2;
  function dep_0078DDFC(P0: Integer): TW0078DDCC_0;
  procedure sub_0078DDCC(A: Integer);
end;
TW0078DDCC_2 = class(TObject)
  procedure dep_0089DE54(P0: Integer);
end;
implementation
function TV0078DDCC.dep_0078DDFC(P0: Integer): TW0078DDCC_0;
begin Result := nil; end;
procedure TW0078DDCC_2.dep_0089DE54(P0: Integer);
begin end;
procedure TV0078DDCC.sub_0078DDCC(A: Integer);
var L0: TW0078DDCC_0;
begin
  L0 := dep_0078DDFC(A);
  if L0 = nil then Exit;
  F18.dep_0089DE54(A);
  L0.Destroy;
end;
end.
