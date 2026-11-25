unit GB00865CD8;
interface
type
TRF = set of (rfReplaceAll, rfIgnoreCase);
TS = class(TObject)
  function V0: Int64; virtual;
  function dep_00427C64: Int64;
  procedure dep_0089A22C(var L: AnsiString);
end;
TX = class(TObject)
  procedure dep_00865314;
  procedure dep_00865534(const A, B: AnsiString);
  procedure sub_00865CD8(S: TS; C: Boolean);
end;
function dep_00414A6C(const Sub, S: AnsiString; Offset: Integer): Integer;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRF): AnsiString;
implementation
function TS.V0: Int64; begin Result := 0; end;
function TS.dep_00427C64: Int64; begin Result := 0; end;
procedure TS.dep_0089A22C(var L: AnsiString); begin end;
procedure TX.dep_00865314; begin end;
procedure TX.dep_00865534(const A, B: AnsiString); begin end;
function dep_00414A6C(const Sub, S: AnsiString; Offset: Integer): Integer; begin Result := 0; end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRF): AnsiString; begin Result := ''; end;
procedure TX.sub_00865CD8(S: TS; C: Boolean);
var A, B, L: AnsiString; I, J: Integer;
begin
  if not C then dep_00865314;
  while S.dep_00427C64 < S.V0 do begin
    S.dep_0089A22C(L);
    A := '';
    B := '';
    I := 1;
    if L[I] = '"' then I := 2;
    J := dep_00414A6C(';', L, I);
    if L[J - 1] = '"' then A := Copy(L, I, J - I - 1)
    else A := Copy(L, I, J - I);
    if Length(L) >= J + 1 then B := Copy(L, J + 1, Length(L));
    if (Length(A) >= 2) and (A[1] = '"') then begin
      A := dep_00412404(A, '""', '"', [rfReplaceAll]);
      A := Copy(A, 2, Length(A) - 2);
    end;
    if (Length(B) >= 2) and (B[1] = '"') then begin
      B := dep_00412404(B, '""', '"', [rfReplaceAll]);
      B := Copy(B, 2, Length(B) - 2);
    end;
    B := dep_00412404(B, '@', #13#10, [rfReplaceAll]);
    dep_00865534(A, B);
  end;
end;
end.
