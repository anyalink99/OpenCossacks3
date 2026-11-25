unit GB00864F34;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name, D: AnsiString): AnsiString;
  procedure dep_008971C4(const Name, V: AnsiString);
  procedure dep_00897C50(const Name, V: AnsiString; B: Boolean);
  procedure dep_00897B0C(const Name, V: AnsiString; B: Boolean);
end;
TD008986C0 = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
  constructor dep_008986C0;
  procedure dep_008990CC(const S: AnsiString);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
  function dep_00899DBC(A, B, C, D: Integer): TN;
  procedure dep_0089940C(const S: AnsiString);
end;
TD008986C0C = class of TD008986C0;
TV00864F34 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: AnsiString;
  F10: Integer;
  F14: AnsiString;
  F18: Boolean;
  Pad0: array[0..6] of Byte;
  F20: AnsiString;
  function dep_00864888: Boolean;
  function sub_00864F34: Boolean;
end;
var dep_00894E68: TD008986C0C;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function TN.dep_00896BAC(const Name, D: AnsiString): AnsiString; begin Result := ''; end;
procedure TN.dep_008971C4(const Name, V: AnsiString); begin end;
procedure TN.dep_00897C50(const Name, V: AnsiString; B: Boolean); begin end;
procedure TN.dep_00897B0C(const Name, V: AnsiString; B: Boolean); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(const S: AnsiString); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TD008986C0.dep_00899DBC(A, B, C, D: Integer): TN; begin Result := nil; end;
procedure TD008986C0.dep_0089940C(const S: AnsiString); begin end;
function TV00864F34.dep_00864888: Boolean; begin Result := False; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV00864F34.sub_00864F34: Boolean;
var R: TD008986C0; I: Integer; N: TN;
begin
  Result := False;
  if dep_00864888 and (F14 <> '') then
    try
      N := nil;
      R := dep_00894E68.dep_008986C0;
      if dep_004C3618(F14) then begin
        R.dep_008990CC(F14);
        for I := 0 to R.dep_0089909C - 1 do
          if dep_0040BE30(R.dep_008990A4(I).dep_00896BAC('Name', ''), F8) then begin
            N := R.dep_008990A4(I);
            Break;
          end;
      end;
      R.F9 := True;
      if N = nil then N := R.dep_00899DBC(0, 0, 0, 0);
      N.dep_008971C4('Name', F8);
      N.dep_00897C50('Description', FC, True);
      N.dep_00897B0C('Code', F20, True);
      R.dep_0089940C(F14);
      F18 := False;
      Result := True;
    finally
      R.Free;
    end;
end;
end.
