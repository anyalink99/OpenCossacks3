unit GB0072F894;
interface
type
TW0072F894_0 = class;
TV0072F894 = class;
TW0072F894_0 = class(TObject)

end;
TV0072F894 = class(TObject)
  procedure dep_00425C8C(P0: TObject);
  procedure sub_0072F894(A: TW0072F894_0);
end;
TC0072E1E4 = class(TW0072F894_0) end;
implementation
procedure TV0072F894.dep_00425C8C(P0: TObject);
begin end;
procedure TV0072F894.sub_0072F894(A: TW0072F894_0);
begin
  if not (A is TC0072E1E4) then Exit;
  dep_00425C8C(A);
end;
end.
