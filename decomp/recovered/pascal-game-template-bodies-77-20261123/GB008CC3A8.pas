unit GB008CC3A8;
interface
type
TPt = record X, Y: Integer; end;
TCS = set of Char;
TW1 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$23F] of Byte;
  F244: TW1;
end;
TV008CC3A8 = class(TObject)
  procedure sub_008CC3A8(M: TX; var W: AnsiString);
end;
function dep_008BC510(M: TX; var P: TPt): Boolean;
implementation
procedure TW1.V0; begin end; procedure TW1.V1; begin end; procedure TW1.V2; begin end;
function TW1.V3(I: Integer): AnsiString; begin Result := ''; end;
procedure TW1.V4; begin end;
function TW1.V5: Integer; begin Result := 0; end;
function dep_008BC510(M: TX; var P: TPt): Boolean; begin Result := False; end;
procedure TV008CC3A8.sub_008CC3A8(M: TX; var W: AnsiString);
var P: TPt; S: AnsiString; Chars: TCS; I, L: Integer;
begin
  if dep_008BC510(M, P) then begin
    W := '';
    if (P.Y >= 1) and (P.Y <= M.F244.V5) then begin
      S := M.F244.V3(P.Y - 1);
      L := Length(S);
      if L <> 0 then begin
        Chars := [#46, #48..#57, #65..#91, #93, #95, #97..#122, #192..#214, #216..#246, #248..#255];
        if (P.X >= 1) and (P.X <= L + 1) and (S[P.X] in Chars) then begin
          I := P.X;
          while (I <= L) and (S[I] in Chars) do Inc(I);
          while (P.X > 1) and (S[P.X - 1] in Chars) do Dec(P.X);
          if I > P.X then W := Copy(S, P.X, I - P.X);
        end;
      end;
    end;
  end;
end;
end.
