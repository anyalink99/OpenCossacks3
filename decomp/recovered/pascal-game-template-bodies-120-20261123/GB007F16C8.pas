unit GB007F16C8;
interface
type
TRF = set of (rfA, rfB);
TX = class(TObject)
  function sub_007F16C8(const S: string; var Name: string; var Res: string): Integer;
end;
function dep_0089AF80(const S: string; C: Char): Boolean;
function dep_0089AFC0(const S: string; C, Q: Char): Integer;
function dep_0089B0B8(const S: string; C, Q: Char; N: Integer): string;
function dep_00412404(const S, O, N: string; F: TRF): string;
function dep_0040C138(const S: string): string;
function dep_0040C9B4(const S: string; D: Integer): Integer;
function dep_0040C758(V: Integer): string;
implementation
function dep_0089AF80(const S: string; C: Char): Boolean; begin Result := False; end;
function dep_0089AFC0(const S: string; C, Q: Char): Integer; begin Result := 0; end;
function dep_0089B0B8(const S: string; C, Q: Char; N: Integer): string; begin Result := ''; end;
function dep_00412404(const S, O, N: string; F: TRF): string; begin Result := ''; end;
function dep_0040C138(const S: string): string; begin Result := ''; end;
function dep_0040C9B4(const S: string; D: Integer): Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): string; begin Result := ''; end;
function TX.sub_007F16C8(const S: string; var Name: string; var Res: string): Integer;
var W, W2: string; I, J: Integer; A: array of Integer; K, N, M: Integer;
begin
  if dep_0089AF80(S, '[') and (dep_0089AFC0(S, '[', '"') > 1) then begin
    Name := dep_0089B0B8(S, '[', '"', 0);
    N := dep_0089AFC0(S, '[', '"');
    SetLength(A, N - 1);
    K := 0;
    for I := 1 to N - 1 do begin
      W := dep_0089B0B8(S, '[', '"', I);
      W := dep_00412404(W, ']', '', [rfA]);
      W := dep_0040C138(W);
      if dep_0089AF80(W, ',') then begin
        M := dep_0089AFC0(W, ',', '"');
        if M > 1 then SetLength(A, Length(A) + M - 1);
        for J := 0 to M - 1 do begin
          W2 := dep_0089B0B8(W, ',', '"', J);
          W2 := dep_0040C138(W2);
          A[K] := dep_0040C9B4(W2, 0);
          Inc(K);
        end;
      end else begin
        A[K] := dep_0040C9B4(W, 0);
        Inc(K);
      end;
    end;
  end else begin
    Name := S;
    SetLength(A, 1);
    A[0] := 0;
  end;
  if Length(A) > 1 then begin
    Res := '';
    for I := 1 to Length(A) - 1 do
      if Res = '' then Res := dep_0040C758(A[I])
      else Res := Res + ',' + dep_0040C758(A[I]);
    Res := Name + '[' + Res + ']';
  end else
    Res := Name;
  Result := A[0];
  A := nil;
end;
end.
