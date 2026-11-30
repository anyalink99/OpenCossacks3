{$H+,I-,R-,O+,W-}
unit GB00403144_U71;
interface
function dep_00401348(lpsz: PChar): PChar; stdcall;
function GetParamStr(P: PChar; var Param: string): PChar;
implementation
function dep_00401348(lpsz: PChar): PChar; stdcall;
begin
end;
function GetParamStr(P: PChar; var Param: string): PChar;
var
  i, Len: Integer;
  Start, S, Q: PChar;
begin
  while True do
  begin
    while (P[0] <> #0) and (P[0] <= ' ') do
      P := dep_00401348(P);
    if (P[0] = '"') and (P[1] = '"') then Inc(P, 2) else Break;
  end;
  Len := 0;
  Start := P;
  while P[0] > ' ' do
  begin
    if P[0] = '"' then
    begin
      P := dep_00401348(P);
      while (P[0] <> #0) and (P[0] <> '"') do
      begin
        Q := dep_00401348(P);
        Inc(Len, Q - P);
        P := Q;
      end;
      if P[0] <> #0 then
        P := dep_00401348(P);
    end
    else
    begin
      Q := dep_00401348(P);
      Inc(Len, Q - P);
      P := Q;
    end;
  end;

  SetLength(Param, Len);

  P := Start;
  S := Pointer(Param);
  i := 0;
  while P[0] > ' ' do
  begin
    if P[0] = '"' then
    begin
      P := dep_00401348(P);
      while (P[0] <> #0) and (P[0] <> '"') do
      begin
        Q := dep_00401348(P);
        while P < Q do
        begin
          S[i] := P^;
          Inc(P);
          Inc(i);
        end;
      end;
      if P[0] <> #0 then P := dep_00401348(P);
    end
    else
    begin
      Q := dep_00401348(P);
      while P < Q do
      begin
        S[i] := P^;
        Inc(P);
        Inc(i);
      end;
    end;
  end;

  Result := P;
end;
end.
