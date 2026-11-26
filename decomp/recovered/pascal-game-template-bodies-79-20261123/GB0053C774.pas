unit GB0053C774;
interface
function sub_0053C774(A: Pointer; const S: AnsiString; I: Integer; Mode: Byte; B: Boolean): Integer;
function dep_0053C368(A: Pointer; const S: AnsiString; B: Boolean): Integer;
function dep_004A6A5C(X: Single): Integer;
implementation
function dep_0053C368(A: Pointer; const S: AnsiString; B: Boolean): Integer; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function sub_0053C774(A: Pointer; const S: AnsiString; I: Integer; Mode: Byte; B: Boolean): Integer;
var N, Len: Integer;
begin
  N := 0;
  Len := Length(S);
  while (I <= Len) and (S[I] <> #13) do
  begin
    Inc(I);
    Inc(N);
  end;
  case Mode of
    0: Result := 0;
    1: Result := dep_0053C368(A, Copy(S, I - N, N), B);
  else
    Result := dep_004A6A5C(dep_0053C368(A, Copy(S, I - N, N), B) * 0.5);
  end;
end;
end.
