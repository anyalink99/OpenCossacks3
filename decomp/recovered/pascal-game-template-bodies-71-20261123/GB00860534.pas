unit GB00860534;
interface
type
TW0 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(var Buffer; Count: Integer): Integer; virtual;
end;
TW1 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Double;
  F18: Double;
  Pad1: array[0..7] of Byte;
  F28: Double;
  F30: Byte;
  F31: Byte;
  Pad2: array[0..1] of Byte;
  F34: AnsiString;
  F38: Byte;
  procedure dep_00860D14(const S: AnsiString);
end;
TV00860534 = class(TObject)
  function dep_00860340: TW1;
  procedure sub_00860534(S: TW0);
end;
function dep_00846A44(S: TW0): AnsiString;
implementation
procedure TW0.V0; begin end; procedure TW0.V1; begin end; procedure TW0.V2; begin end;
function TW0.V3(var Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TW1.dep_00860D14(const S: AnsiString); begin end;
function TV00860534.dep_00860340: TW1; begin Result := nil; end;
function dep_00846A44(S: TW0): AnsiString; begin Result := ''; end;
procedure TV00860534.sub_00860534(S: TW0);
var N: Integer; Str: AnsiString; D: Double; B1, B2, B3: Byte; I: Integer; X: TW1;
begin
  if S <> nil then begin
    S.V3(N, 4);
    for I := 0 to N - 1 do begin
      X := dep_00860340;
      Str := dep_00846A44(S);
      X.dep_00860D14(Str);
      S.V3(D, 8);
      X.F10 := D;
      S.V3(D, 8);
      X.F18 := D;
      S.V3(D, 8);
      X.F28 := D;
      S.V3(B1, 1);
      X.F30 := B1;
      S.V3(B2, 1);
      X.F31 := B2;
      Str := dep_00846A44(S);
      X.F34 := Str;
      S.V3(B3, 1);
      X.F38 := B3;
    end;
  end;
end;
end.
