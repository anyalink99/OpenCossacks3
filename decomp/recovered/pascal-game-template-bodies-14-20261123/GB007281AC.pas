unit GB007281AC;
interface
type
TW007281AC_0 = class;
TV007281AC = class;
TW007281AC_2 = class;
TW007281AC_0 = class(TObject) Pad0: array[0..43] of Byte; F30: Integer;  end;
TV007281AC = class(TObject) F4: TW007281AC_0; Pad0: array[0..83] of Byte; F5C: TW007281AC_2; procedure sub_007281AC; end;
TW007281AC_2 = class(TObject)  procedure dep_0072B0B0(P0: Integer); end;
implementation
procedure TW007281AC_2.dep_0072B0B0(P0: Integer);
begin end;
procedure TV007281AC.sub_007281AC;
begin F5C.dep_0072B0B0(F4.F30); end;
end.
