unit GB0088A978;
interface
type
TW0088A978_0 = class;
TV0088A978 = class;
TW0088A978_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0088A978 = class(TObject)
  Pad0: array[0..46] of Byte;
  F33: Boolean;
  F34: Boolean;
  procedure sub_0088A978(A: TW0088A978_0; B: Byte);
end;
implementation
function TW0088A978_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0088A978.sub_0088A978(A: TW0088A978_0; B: Byte);
begin
  if A.dep_0040BE30('Enabled') then begin
F33 := Boolean(B);
end else begin
if not A.dep_0040BE30('DisabledIfOwnerInvisible') then Exit;
F34 := Boolean(B);
end;
end;
end.
