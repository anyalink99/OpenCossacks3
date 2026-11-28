unit GB0040D6BC;
interface
function StrMove(Dest: PChar; const Source: PChar; Count: Cardinal): PChar;
implementation
function StrMove(Dest: PChar; const Source: PChar; Count: Cardinal): PChar;
begin
  Result := Dest;
  Move(Source^, Dest^, Count);
  while False and (@Result = nil) do ;
end;
end.
