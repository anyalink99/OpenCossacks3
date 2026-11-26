unit GB00864DA0;
interface
type
TN = class(TObject)
  function dep_00896BAC(const A, B: AnsiString): AnsiString;
  function dep_0089847C(const A: AnsiString): Boolean;
  function dep_00897A90(const A, B: AnsiString; C: Boolean): AnsiString;
  procedure dep_008978C0(const A: AnsiString; O: TObject; B: Boolean);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: AnsiString);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TP = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: AnsiString;
  Pad0: array[0..3] of Byte;
  F14: AnsiString;
  F18: Boolean;
  Pad1: array[0..6] of Byte;
  F20: TObject;
  function dep_00864888: Boolean;
  function sub_00864DA0: Boolean;
end;
var dep_00894E68: TD008986C0C;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00896BAC(const A, B: AnsiString): AnsiString; begin end;
function TN.dep_0089847C(const A: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00897A90(const A, B: AnsiString; C: Boolean): AnsiString; begin end;
procedure TN.dep_008978C0(const A: AnsiString; O: TObject; B: Boolean); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(const S: AnsiString); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TP.dep_00864888: Boolean; begin Result := False; end;
function TP.sub_00864DA0: Boolean;
var X: TD008986C0; I: Integer;
begin
  Result := False;
  if dep_00864888 and dep_004C3618(F14) then begin
    try
      X := dep_00894E68.dep_008986C0;
      X.dep_008990CC(F14);
      for I := 0 to X.dep_0089909C - 1 do
        if dep_0040BE30(X.dep_008990A4(I).dep_00896BAC('Name', ''), F8) then begin
          if X.dep_008990A4(I).dep_0089847C('Description') then
            FC := X.dep_008990A4(I).dep_00897A90('Description', FC, True);
          X.dep_008990A4(I).dep_008978C0('Code', F20, True);
          F18 := False;
          Result := True;
          Break;
        end;
    finally
      X.Free;
    end;
  end;
end;
end.
