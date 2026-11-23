unit GB0057C630;
interface
type
TV0057C630 = class;
TW0057C630 = class;
TV0057C630 = class(TObject) Pad0: array[0..43] of Byte; FA: TW0057C630; FB: TW0057C630; procedure sub_0057C630(Value: SmallInt); end;
TW0057C630 = class(TObject)  procedure dep_0057BB88(Value: SmallInt); procedure dep_0048BD40(Value: SmallInt); end;
implementation
procedure TW0057C630.dep_0057BB88(Value: SmallInt);
begin end;
procedure TW0057C630.dep_0048BD40(Value: SmallInt);
begin end;
procedure TV0057C630.sub_0057C630(Value: SmallInt);
begin FA.dep_0057BB88(Value); FB.dep_0048BD40(Value); end;
end.
