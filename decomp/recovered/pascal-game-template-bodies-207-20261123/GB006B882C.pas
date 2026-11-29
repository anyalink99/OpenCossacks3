unit GB006B882C;
interface
type TA = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Integer;
end;
var dep_008FC6AC: ^TA;
function dep_0043DC3C(H: Integer; Op, F, P, D: PChar; S: Integer): Integer; stdcall;
procedure sub_006B882C(const S: AnsiString); stdcall;
implementation
function dep_0043DC3C(H: Integer; Op, F, P, D: PChar; S: Integer): Integer; stdcall; begin Result := 0; end;
procedure sub_006B882C(const S: AnsiString); stdcall;
begin
  try
    dep_0043DC3C(dep_008FC6AC^.F30, 'open', PChar(S), nil, nil, 1);
  except
  end;
end;
end.
