unit GB0050FC84;
interface
type
TW0050FC84_0 = class;
TW0050FC84_0 = class(TObject)  procedure dep_0050FC34(P0: TObject); procedure dep_0050FC70(P0: Integer); end;
TV0050FC84 = class(TObject) procedure sub_0050FC84(A: Integer; B: TW0050FC84_0); end;
implementation
procedure TW0050FC84_0.dep_0050FC34(P0: TObject);
begin end;
procedure TW0050FC84_0.dep_0050FC70(P0: Integer);
begin end;
procedure TV0050FC84.sub_0050FC84(A: Integer; B: TW0050FC84_0);
begin B.dep_0050FC34(Self); B.dep_0050FC70(A); end;
end.
