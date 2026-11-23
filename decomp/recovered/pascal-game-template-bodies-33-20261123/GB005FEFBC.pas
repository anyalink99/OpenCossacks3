unit GB005FEFBC;
interface
type
TW005FEFBC_0 = class;
TW005FEFBC_1 = class;
TW005FEFBC_2 = class;
TW005FEFBC_3 = class;
TW005FEFBC_0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: TW005FEFBC_1;
end;
TW005FEFBC_1 = class(TObject)
  procedure dep_007424C0(P0: Integer);
end;
TW005FEFBC_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FEFBC_0;
end;
TW005FEFBC_3 = class(TObject)

end;
TV005FEFBC = class(TObject) procedure sub_005FEFBC(A: Integer; B: Integer; S0: TW005FEFBC_3); end;
function dep_008471FC(P0: TObject): Integer;
function dep_00705944: TW005FEFBC_2;
implementation
procedure TW005FEFBC_1.dep_007424C0(P0: Integer);
begin end;
function dep_008471FC(P0: TObject): Integer;
begin Result := 0; end;
function dep_00705944: TW005FEFBC_2;
begin Result := nil; end;
procedure TV005FEFBC.sub_005FEFBC(A: Integer; B: Integer; S0: TW005FEFBC_3);
begin
  dep_00705944.F4C.F68.dep_007424C0(dep_008471FC(S0));
end;
end.
