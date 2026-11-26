unit GB0053C850;
interface
type
TM = (m0, m1, m2);
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Integer;
  Pad1: array[0..$48-$3C-1] of Byte;
  F48: Integer;
  function sub_0053C850(const S: AnsiString; Mode: TM; P4: Integer): Integer;
end;
function dep_004A6A5C(V: Single): Integer;
implementation
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function TX.sub_0053C850(const S: AnsiString; Mode: TM; P4: Integer): Integer;
var N, I: Integer; SA: Pointer absolute Self; MA: Byte absolute Mode;
begin
  N := 1;
  for I := 1 to Length(S) do
    if S[I] = #13 then Inc(N);
  case Mode of
    m0: Result := 0;
    m2: Result := (F48 + F38) * N - F38;
  else
    Result := dep_004A6A5C(((F48 + F38) * N - F38) * 0.5);
  end;
end;
end.
