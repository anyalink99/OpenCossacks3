unit GB00706C9C;
interface
type
TRF = (rfReplaceAll, rfIgnoreCase);
TRFS = set of TRF;
TO1 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: string;
end;
TX = class(TObject)
  function dep_0051FC74(const S: string): TO1;
  function sub_00706C9C(const S: string; var Name: string; var R: string; var First: Integer): Integer;
end;
function dep_0089AF80(const S: string; C: Char): Boolean;
function dep_0089AFC0(const S: string; C, Q: Char): Integer;
function dep_0089B0B8(const S: string; C, Q: Char; I: Integer): string;
function dep_00412404(const S, OldPattern, NewPattern: string; Flags: TRFS): string;
function dep_0040C138(const S: string): string;
function dep_0040C758(I: Integer): string;
function dep_0040C9B4(const S: string; D: Integer): Integer;
function dep_00848484(const S: string): Boolean;
procedure dep_00706B88(const S: string; var A, B: string);
implementation
function TX.dep_0051FC74(const S: string): TO1; begin Result := nil; end;
function dep_0089AF80(const S: string; C: Char): Boolean; begin Result := False; end;
function dep_0089AFC0(const S: string; C, Q: Char): Integer; begin Result := 0; end;
function dep_0089B0B8(const S: string; C, Q: Char; I: Integer): string; begin Result := ''; end;
function dep_00412404(const S, OldPattern, NewPattern: string; Flags: TRFS): string; begin Result := ''; end;
function dep_0040C138(const S: string): string; begin Result := ''; end;
function dep_0040C758(I: Integer): string; begin Result := ''; end;
function dep_0040C9B4(const S: string; D: Integer): Integer; begin Result := 0; end;
function dep_00848484(const S: string): Boolean; begin Result := False; end;
procedure dep_00706B88(const S: string; var A, B: string); begin end;
function TX.sub_00706C9C(const S: string; var Name: string; var R: string; var First: Integer): Integer;
var J: Integer; T, U, P, Q: string; A1, A2: array of Integer; C, N, I, K, M, B, E: Integer;
  procedure dep_00706C68(var V: string);
  var O: TO1;
  begin
    if not dep_00848484(V) then
    begin
      O := Self.dep_0051FC74(V);
      if O <> nil then V := O.F1C;
    end;
  end;
begin
if dep_0089AF80(S, '[') and (dep_0089AFC0(S, '[', '"') > 1) then
begin
  Name := dep_0089B0B8(S, '[', '"', 0);
  C := dep_0089AFC0(S, '[', '"');
  SetLength(A1, C - 1);
  SetLength(A2, C - 1);
  K := 0;
  for I := 1 to C - 1 do
  begin
    T := dep_0089B0B8(S, '[', '"', I);
    T := dep_00412404(T, ']', '', [rfReplaceAll]);
    T := dep_0040C138(T);
    if dep_0089AF80(T, ',') then
    begin
      M := dep_0089AFC0(T, ',', '"');
      if M > 1 then
      begin
        SetLength(A1, Length(A1) + M - 1);
        SetLength(A2, Length(A2) + M - 1);
      end;
      for J := 0 to M - 1 do
      begin
        U := dep_0089B0B8(T, ',', '"', J);
        U := dep_0040C138(U);
        if not dep_00848484(U) then
        begin
          dep_00706B88(U, P, Q);
          dep_00706C68(P);
          dep_00706C68(Q);
        end
        else
        begin
          P := U;
          Q := U;
        end;
        A1[K] := dep_0040C9B4(P, 0);
        A2[K] := dep_0040C9B4(Q, 0);
        Inc(K);
      end;
    end
    else
    begin
        if not dep_00848484(T) then
        begin
          dep_00706B88(T, P, Q);
          dep_00706C68(P);
          dep_00706C68(Q);
        end
        else
        begin
          P := T;
          Q := T;
        end;
        A1[K] := dep_0040C9B4(P, 0);
        A2[K] := dep_0040C9B4(Q, 0);
        Inc(K);
    end;
  end;
end
else
begin
  Name := S;
  SetLength(A1, 1);
  SetLength(A2, 1);
  A1[0] := 0;
  A2[0] := 0;
end;
if Length(A2) > 1 then
begin
  R := '';
  for I := 1 to Length(A2) - 1 do
  begin
    B := A2[I];
    E := A1[I];
    if E = B then
    begin
      if R = '' then R := dep_0040C758(B)
      else R := R + ',' + dep_0040C758(B);
    end
    else
    begin
      if R = '' then R := dep_0040C758(E) + '..' + dep_0040C758(A2[I])
      else R := R + ',' + dep_0040C758(E) + '..' + dep_0040C758(A2[I]);
    end;
  end;
  R := Name + '[' + R + ']';
end
else
  R := Name;
First := A1[0];
Result := A2[0];
A1 := nil;
A2 := nil;
end;
end.
