unit GB004BA8A0;
interface
procedure dep_00410DB4;
function dep_0040C978(const S: AnsiString): Integer;
procedure sub_004BA8A0(S: AnsiString; var A, B: Integer);
implementation
procedure dep_00410DB4; begin end;
function dep_0040C978(const S: AnsiString): Integer; begin Result := 0; end;
procedure sub_004BA8A0(S: AnsiString; var A, B: Integer);
var
  I: Integer;
begin
  try
    I := Pos('.', S);
    if (I > 1) and (I < Length(S)) and (S[I - 1] in ['0'..'9']) and (S[I + 1] in ['0'..'9']) then begin
      Dec(I);
      while (I > 0) and (S[I] in ['0'..'9']) do
        Dec(I);
      Delete(S, 1, I);
      I := Pos('.', S);
      Inc(I);
      while (I <= Length(S)) and (S[I] in ['0'..'9']) do
        Inc(I);
      Delete(S, I, 255);
      I := Pos('.', S);
      A := dep_0040C978(Copy(S, 1, I - 1));
      B := dep_0040C978(Copy(S, I + 1, 255));
    end else
      dep_00410DB4;
  except
    B := 0;
    A := 0;
  end;
end;
end.
