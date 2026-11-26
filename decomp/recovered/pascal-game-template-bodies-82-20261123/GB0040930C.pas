unit GB0040930C;
interface
function dep_004092E8(P: PChar): Cardinal;
function sub_0040930C(Src, Dst: PChar): PChar;
implementation
function dep_004092E8(P: PChar): Cardinal; begin Result := 0; end;
function sub_0040930C(Src, Dst: PChar): PChar;
var L: Cardinal; P: PChar;
begin
  L := dep_004092E8(Dst);
  if L > 0 then begin
    P := Dst;
    Inc(P, L);
    Dec(P);
    L := 0;
    while (Dst <= P) and (P^ <> '\') do begin
      Inc(L);
      Dec(P);
    end;
    Inc(P);
    Move(P^, Dst^, L);
    Inc(Dst, L);
    Dst^ := ':';
    Inc(Dst);
    Dst^ := ' ';
    Inc(Dst);
  end;
  while Src^ <> #0 do begin
    Dst^ := Src^;
    Inc(Dst);
    Inc(Src);
  end;
  Dst^ := #0;
  Result := Dst;
end;
end.
