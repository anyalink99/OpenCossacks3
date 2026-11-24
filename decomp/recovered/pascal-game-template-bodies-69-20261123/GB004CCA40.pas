unit GB004CCA40;
interface
type
TW004CCA40_0 = class;
TV004CCA40 = class;
TW004CCA40_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV004CCA40 = class(TObject)
  procedure dep_004CC92C(P0: Byte);
  procedure sub_004CCA40(A: TW004CCA40_0; B: Byte);
end;
implementation
function TW004CCA40_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV004CCA40.dep_004CC92C(P0: Byte);
begin end;
procedure TV004CCA40.sub_004CCA40(A: TW004CCA40_0; B: Byte);
begin
  if not A.dep_0040BE30('Deferred') then Exit;
  dep_004CC92C(B);
end;
end.
