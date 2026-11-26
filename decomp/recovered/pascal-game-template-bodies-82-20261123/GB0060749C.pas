unit GB0060749C;
interface
type
TX = class(TObject)
  F4: Integer;
  function sub_0060749C(const S: AnsiString; X: Pointer; A1: Integer; var B: Byte): Integer;
end;
function dep_004080F4(K: Integer; N: PChar; R: Pointer; T: PInteger; D: Pointer; Z: PInteger): Integer; stdcall;
function dep_00607474(T: Integer): Byte;
implementation
function dep_004080F4(K: Integer; N: PChar; R: Pointer; T: PInteger; D: Pointer; Z: PInteger): Integer; stdcall; begin Result := 0; end;
function dep_00607474(T: Integer): Byte; begin Result := 0; end;
function TX.sub_0060749C(const S: AnsiString; X: Pointer; A1: Integer; var B: Byte): Integer;
var L: Integer;
begin
  L := 0;
  if dep_004080F4(F4, PChar(S), nil, @L, X, @A1) <> 0 then Result := 0
  else Result := A1;
  B := dep_00607474(L);
end;
end.
