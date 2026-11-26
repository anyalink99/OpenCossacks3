unit GB005BA0AC;
interface
type
TF90 = class(TObject)
  F4: Integer;
end;
TF8 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad31: array[0..$90-$31-1] of Byte;
  F90: TF90;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  function sub_005BA0AC(K: Integer): Integer;
end;
function dep_005A2FC8(H: Integer; A, B: Integer; Data: Pointer; Size: Integer): Integer; stdcall;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
function dep_005A2FC8(H: Integer; A, B: Integer; Data: Pointer; Size: Integer): Integer; stdcall; begin Result := 0; end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
function TX.sub_005BA0AC(K: Integer): Integer;
var V: Integer;
begin
  if (F8 <> nil) and F8.F30 and (F8.F90 <> nil) then begin
    V := K and $7F;
    Result := dep_005A2FC8(F8.F90.F4, 6, 1, @V, 4);
    if Result < 0 then
      dep_008CECB0(dep_0040DDF8('setsockopt TCP_NODELAY error: %d', [Result]));
  end else
    Result := -1;
end;
end.
