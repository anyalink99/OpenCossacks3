unit GB007CA2D8;
interface
type
TW007CA2D8_0 = class;
TV007CA2D8 = class;
TW007CA2D8_0 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
end;
TV007CA2D8 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CA2D8_0;
  procedure dep_007CA374(P0: Integer);
  procedure sub_007CA2D8;
end;
function dep_0083FB6C(P0: Integer): Integer;
implementation
procedure TV007CA2D8.dep_007CA374(P0: Integer);
begin end;
function dep_0083FB6C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV007CA2D8.sub_007CA2D8;
var L0: Integer;
begin
  L0 := FC8.F28;
  if Pointer(L0) = nil then Exit;
  dep_007CA374(dep_0083FB6C(L0));
end;
end.
