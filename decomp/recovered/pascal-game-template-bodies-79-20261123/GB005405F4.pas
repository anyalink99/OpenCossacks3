unit GB005405F4;
interface
type
TE = record
  F0: AnsiString;
  F4: Integer;
  F8: Boolean;
  Pad0: array[0..2] of Byte;
  FC: Single;
  F10: Single;
  Pad1: array[0..3] of Byte;
  F18: Single;
  F1C, F20: Integer;
end;
PE = ^TE;
TV = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): PE;
  function sub_005405F4(S: AnsiString; Size: Integer; B: Boolean; F1, F2: Single; A, C: Integer): PE;
end;
function dep_0040BDDC(const A, B: AnsiString): Integer;
implementation
function TV.dep_00424D50(I: Integer): PE; begin Result := nil; end;
function dep_0040BDDC(const A, B: AnsiString): Integer; begin Result := 0; end;
function TV.sub_005405F4(S: AnsiString; Size: Integer; B: Boolean; F1, F2: Single; A, C: Integer): PE;
var I: Integer; E: PE;
begin
  Result := nil;
  for I := 0 to F8 - 1 do begin
    E := dep_00424D50(I);
    if (dep_0040BDDC(E.F0, S) = 0) and (B = E.F8) and (E.FC = F1) and (E.F18 = F2) and (E.F1C = A) and (E.F20 = C) and (Size = E.F10) then begin
      Result := dep_00424D50(I);
      Exit;
    end;
  end;
end;
end.
