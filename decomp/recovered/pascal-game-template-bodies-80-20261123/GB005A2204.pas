unit GB005A2204;
//M TX.sub_005A2204
interface
type
TKS = array[0..255] of Byte;
TX = class(TObject)
  function sub_005A2204(W: Word): Char;
end;
procedure dep_005A27D0(var K: TKS);
function dep_00408C4C(Code, MapType: Cardinal): Cardinal; stdcall;
function dep_00408E6C(VK, Scan: Cardinal; KS: Pointer; Ch: Pointer; Flags: Cardinal): Integer; stdcall;
implementation
procedure dep_005A27D0(var K: TKS); begin end;
function dep_00408C4C(Code, MapType: Cardinal): Cardinal; stdcall; begin Result := 0; end;
function dep_00408E6C(VK, Scan: Cardinal; KS: Pointer; Ch: Pointer; Flags: Cardinal): Integer; stdcall; begin Result := 0; end;
function TX.sub_005A2204(W: Word): Char;
var S: AnsiString; K: TKS;
begin
  dep_005A27D0(K);
  SetLength(S, 2);
  S[1] := #0;
  S[2] := #0;
  dep_00408E6C(W, dep_00408C4C(W, 0), @K, @S[1], 0);
  Result := S[1];
end;
end.
