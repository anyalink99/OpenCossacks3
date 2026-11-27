unit GB005135C4t;
interface
type
THdr = packed record B: array[0..11] of Char; V: Integer; end;
PHdr = ^THdr;
TIA = array[0..3] of Integer;
PIA = ^TIA;
TStrm = class(TObject)
  function V00: Integer; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  function V03(var Buffer; Count: Integer): Integer; virtual;
end;
TInfo = class(TObject)
  Pad0: array[0..3] of Byte;
  F08: Integer;
  F0C: Integer;
end;
TOgg = class(TObject)
  Pad0: array[0..7] of Byte;
  F0C: TInfo;
  F10: array of Byte;
  procedure sub_005135C4(S: TStrm);
end;
implementation
function TStrm.V00: Integer; begin Result := 0; end;
procedure TStrm.V01; begin end;
procedure TStrm.V02; begin end;
function TStrm.V03(var Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TOgg.sub_005135C4(S: TStrm);
var
  Ofs, I, D: Integer;
  P: PChar;
  C: Char;
begin
  SetLength(F10, S.V00);
  if Length(F10) <= 0 then Exit;
  S.V03(Pointer(F10)^, Length(F10));
  P := PChar(F10);
  Ofs := $1C;
  for I := Ord(P[$1A]) - 1 downto 0 do
  begin
    D := I;
    P := @F10[Ofs];
    C := P[0];
    if C = #3 then
      Inc(Ofs, 0)
    else if C = #1 then
    begin
      if (P[1] = 'v') and (P[2] = 'o') and (P[3] = 'r') and (P[4] = 'b') and (P[5] = 'i') and (P[6] = 's') then
      begin
        Ofs := Ord(P[$B]);
        F0C.F0C := Ofs;
        F0C.F08 := PHdr(P)^.V;
        Break;
      end
      else if (P[1] = 't') and (P[2] = 'e') and (P[3] = 'x') and (P[4] = 't') then
        Inc(Ofs, 0)
      else if (P[1] = 'v') and (P[2] = 'i') and (P[3] = 'd') and (P[4] = 'e') and (P[5] = 'e') then
        Inc(Ofs, 0);
    end;
  end;
end;
end.
