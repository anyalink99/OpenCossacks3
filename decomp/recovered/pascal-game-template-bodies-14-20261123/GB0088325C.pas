unit GB0088325C;
interface
type
TW0088325C_0 = class;
TV0088325C = class;
TW0088325C_2 = class;
TW0088325C_0 = class(TObject) Pad0: array[0..15] of Byte; F14: Integer; procedure dep_00881AE4; end;
TV0088325C = class(TObject) Pad0: array[0..67] of Byte; F48: TW0088325C_2; procedure dep_008831E0(P0: Integer); procedure sub_0088325C(A: TW0088325C_0); end;
TW0088325C_2 = class(TObject)  procedure dep_0089E038(P0: TObject); end;
implementation
procedure TW0088325C_0.dep_00881AE4;
begin end;
procedure TV0088325C.dep_008831E0(P0: Integer);
begin end;
procedure TW0088325C_2.dep_0089E038(P0: TObject);
begin end;
procedure TV0088325C.sub_0088325C(A: TW0088325C_0);
begin A.dep_00881AE4; dep_008831E0(A.F14); F48.dep_0089E038(A); end;
end.
