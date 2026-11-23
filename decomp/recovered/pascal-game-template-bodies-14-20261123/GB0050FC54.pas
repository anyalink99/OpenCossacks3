unit GB0050FC54;
interface
type
TW0050FC54_0 = class;
TW0050FC54_0 = class(TObject)  procedure dep_0050FC34(P0: TObject); procedure dep_0050FC40(P0: Integer); end;
TV0050FC54 = class(TObject) procedure sub_0050FC54(A: Integer; B: TW0050FC54_0); end;
implementation
procedure TW0050FC54_0.dep_0050FC34(P0: TObject);
begin end;
procedure TW0050FC54_0.dep_0050FC40(P0: Integer);
begin end;
procedure TV0050FC54.sub_0050FC54(A: Integer; B: TW0050FC54_0);
begin B.dep_0050FC34(Self); B.dep_0050FC40(A); end;
end.
