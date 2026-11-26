unit GB00699ECC;
interface
type
TF = class(TObject)
  function dep_00866100(D: Integer): Boolean;
  function dep_00865374(D: Integer): AnsiString;
  function dep_008653AC(D: Integer): AnsiString;
end;
{$A1}
TQ = class(TObject)
  Pad0: array[0..$9C-$4-1] of Byte;
  F9C: TF;
end;
TL = class(TObject)
  function dep_0078A03C(B: Integer): TQ;
end;
TOb = class(TObject)
  Pad0: array[0..$68-$4-1] of Byte;
  F68: TL;
  F6C: TL;
end;
TG = class(TObject)
  function dep_00706180(A: Integer): TOb;
end;
{$A8}
function dep_00705944: TG;
procedure sub_00699ECC(A, B: Integer; C: Boolean; D: Integer; var S1, S2: AnsiString); stdcall;
implementation
function TF.dep_00866100(D: Integer): Boolean; begin end;
function TF.dep_00865374(D: Integer): AnsiString; begin end;
function TF.dep_008653AC(D: Integer): AnsiString; begin end;
function TL.dep_0078A03C(B: Integer): TQ; begin end;
function TG.dep_00706180(A: Integer): TOb; begin end;
function dep_00705944: TG; begin end;
procedure sub_00699ECC(A, B: Integer; C: Boolean; D: Integer; var S1, S2: AnsiString); stdcall;
var O: TOb; Q: TQ;
begin
  O := dep_00705944.dep_00706180(A);
  if O <> nil then
  begin
    if not C then Q := O.F68.dep_0078A03C(B) else Q := O.F6C.dep_0078A03C(B);
    if (Q <> nil) and Q.F9C.dep_00866100(D) then
    begin
      S1 := Q.F9C.dep_00865374(D);
      S2 := Q.F9C.dep_008653AC(D);
    end;
  end;
end;
end.
