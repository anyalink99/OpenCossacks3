unit GB0051A468;
interface
type
TS = set of 0..31;
TX = class;
TR = class(TObject)
  Pad0: array[0..$2C-4-1] of Byte;
  F2C: Byte;
  Pad1: array[0..$34-$2D-1] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
end;
TC00517F4C = class(TR)
  constructor dep_005184F0(const N: AnsiString; S: TS; O: TX; P2, A1, A2: Integer);
end;
TX = class(TObject)
  function dep_0051FCB0(const N: AnsiString): TR;
  procedure dep_005203DC(R: TR);
  function sub_0051A468(const N: AnsiString; P2: Integer; A1, A2: Integer): TR;
end;
function dep_00517FF0(P2, A1, A2, Z: Integer): AnsiString;
implementation
constructor TC00517F4C.dep_005184F0(const N: AnsiString; S: TS; O: TX; P2, A1, A2: Integer); begin end;
function TX.dep_0051FCB0(const N: AnsiString): TR; begin Result := nil; end;
procedure TX.dep_005203DC(R: TR); begin end;
function dep_00517FF0(P2, A1, A2, Z: Integer): AnsiString; begin end;
function TX.sub_0051A468(const N: AnsiString; P2: Integer; A1, A2: Integer): TR;
var S: AnsiString; R: TR;
begin
  if N <> '' then
    R := dep_0051FCB0(N)
  else
  begin
    S := dep_00517FF0(P2, A1, A2, 0);
    R := dep_0051FCB0(S);
  end;
  if not ((R <> nil) and (R.F2C = 6) and (R.F3C = A2) and (R.F34 = P2) and (R.F38 = A1)) then
  begin
    Result := TC00517F4C.dep_005184F0(N, [7, 8], Self, P2, A1, A2);
    if Result <> nil then
      dep_005203DC(Result);
  end
  else
    Result := R;
end;
end.
