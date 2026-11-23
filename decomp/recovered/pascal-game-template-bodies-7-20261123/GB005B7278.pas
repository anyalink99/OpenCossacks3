unit GB005B7278;
interface
type
TV005B7278 = class;
TW005B7278 = class;
TV005B7278 = class(TObject) FA: TW005B7278; FB: TW005B7278; procedure sub_005B7278(B: Pointer); end;
TW005B7278 = class(TObject)  procedure dep_005AD1AC(B: Pointer); end;
implementation
procedure TW005B7278.dep_005AD1AC(B: Pointer);
begin end;
procedure TV005B7278.sub_005B7278(B: Pointer);
begin FA.dep_005AD1AC(B); FB.dep_005AD1AC(B); end;
end.
