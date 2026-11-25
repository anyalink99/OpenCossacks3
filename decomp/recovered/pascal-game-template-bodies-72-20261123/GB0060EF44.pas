unit GB0060EF44;
interface
var dep_009044D0: array[0..255] of WideString;
function dep_004A6E54(AValue, AMin, AMax: Integer): Integer;
function dep_0060EF1C(C: Char): Byte;
procedure sub_0060EF44(Idx: Integer; const S: AnsiString); stdcall;
implementation
function dep_004A6E54(AValue, AMin, AMax: Integer): Integer; begin Result := 0; end;
function dep_0060EF1C(C: Char): Byte; begin Result := 0; end;
procedure sub_0060EF44(Idx: Integer; const S: AnsiString); stdcall;
var I, A, B, C, D: Integer;
begin
  Idx := dep_004A6E54(Idx, 0, 255);
  SetLength(dep_009044D0[Idx], Length(S) div 4);
  for I := 1 to Length(dep_009044D0[Idx]) do begin
    A := dep_0060EF1C(S[(I - 1) * 4 + 1]);
    B := dep_0060EF1C(S[(I - 1) * 4 + 2]);
    C := dep_0060EF1C(S[(I - 1) * 4 + 3]);
    D := dep_0060EF1C(S[(I - 1) * 4 + 4]);
    if (A = 255) or (B = 255) or (C = 255) or (D = 255) then begin
      dep_009044D0[Idx] := S;
      Exit;
    end;
    dep_009044D0[Idx][I] := WideChar((Word(C) shl 4) or Word(D) or (Word(B) shl 8) or (Word(A) shl 12));
  end;
end;
end.
