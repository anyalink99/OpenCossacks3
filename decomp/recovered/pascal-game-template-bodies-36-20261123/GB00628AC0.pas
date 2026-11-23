unit GB00628AC0;
interface
type
TW00628AC0_0 = class;
TW00628AC0_1 = class;
TV00628AC0 = class;
TW00628AC0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW00628AC0_1 = class(TObject)

end;
TV00628AC0 = class(TObject)
  procedure dep_00629C44(P0: TObject);
  procedure dep_00629CE4(P0: TObject);
  procedure dep_00629D00(P0: TObject);
  procedure dep_00629D30(P0: TObject);
  procedure dep_00629D4C(P0: TObject);
  procedure sub_00628AC0(A: TW00628AC0_0; B: TW00628AC0_1);
end;
TC0080973C = class(TW00628AC0_1) end;
implementation
function TW00628AC0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00628AC0.dep_00629C44(P0: TObject);
begin end;
procedure TV00628AC0.dep_00629CE4(P0: TObject);
begin end;
procedure TV00628AC0.dep_00629D00(P0: TObject);
begin end;
procedure TV00628AC0.dep_00629D30(P0: TObject);
begin end;
procedure TV00628AC0.dep_00629D4C(P0: TObject);
begin end;
procedure TV00628AC0.sub_00628AC0(A: TW00628AC0_0; B: TW00628AC0_1);
begin
  if (A.dep_0040BE30('Add')) and ((B is TC0080973C)) then begin
dep_00629C44(B);
end else begin
if (A.dep_0040BE30('Remove')) and ((B is TC0080973C)) then begin
dep_00629CE4(B);
end else begin
if A.dep_0040BE30('Delete') then begin
dep_00629D00(B);
end else begin
if (A.dep_0040BE30('RemoveAndDestroy')) and ((B is TC0080973C)) then begin
dep_00629D30(B);
end else begin
if not A.dep_0040BE30('DeleteAndDestroy') then Exit;
dep_00629D4C(B);
end;
end;
end;
end;
end;
end.
