unit GB005786C0;
interface
type
TPFD = packed record
  nSize: Word;
  nVersion: Word;
  dwFlags: LongWord;
  Pad: array[0..31] of Byte;
end;
procedure Outer;
implementation
function dep_0040854C(DC, Fmt, N: Integer; P: Pointer): Integer; stdcall; begin Result := 0; end;
procedure Outer;
var Fmt, DC: Integer;
  function sub_005786C0: Boolean;
  var PFD: TPFD;
  begin
    Result := False;
    if Fmt <> 0 then
    begin
      PFD.nSize := 40;
      PFD.nVersion := 1;
      dep_0040854C(DC, Fmt, 40, @PFD);
      Result := (PFD.dwFlags and $40) = 0;
    end;
  end;
begin
  Fmt := 0; DC := 0;
  sub_005786C0;
end;
end.
