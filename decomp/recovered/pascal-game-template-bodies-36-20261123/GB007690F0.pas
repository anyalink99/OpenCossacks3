unit GB007690F0;
interface
type
TV007690F0 = class;
TW007690F0_1 = class;
TV007690F0 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  Pad1: array[0..2] of Byte;
  F34: TW007690F0_1;
  procedure sub_007690F0(A: Integer);
end;
TW007690F0_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00768D30(P0: Integer): Integer;
end;
procedure dep_00768A3C(P0: Integer; P1: Integer);
implementation
function TW007690F0_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW007690F0_1.dep_00768D30(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00768A3C(P0: Integer; P1: Integer);
begin end;
procedure TV007690F0.sub_007690F0(A: Integer);
var L0: Integer; I1: Integer;
begin
  if not F30 then Exit;
  L0 := F34.dep_00425DDC;
  for I1 := (L0 - 1) downto 0 do begin
dep_00768A3C(F34.dep_00768D30(I1), A);
end;
end;
end.
