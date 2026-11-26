unit GB00697240;
interface
type
T9C = class(TObject)
  procedure dep_00865418(A: Integer; const S: AnsiString);
end;
TQ = class(TObject)
  Pad0: array[0..$9C-5] of Byte;
  F9C: T9C;
end;
TL = class(TObject)
  function dep_0078A03C(A: Integer): TQ;
end;
TOb = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TL;
  F6C: TL;
end;
TG = class(TObject)
  function dep_00706180(A: Integer): TOb;
end;
function dep_00705944: TG;
function dep_0089A60C(V: Extended): AnsiString;
procedure sub_00697240(A8, AC: Integer; B: Boolean; A14: Integer; A18: Single); stdcall;
implementation
procedure T9C.dep_00865418(A: Integer; const S: AnsiString); begin end;
function TL.dep_0078A03C(A: Integer): TQ; begin Result := nil; end;
function TG.dep_00706180(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_0089A60C(V: Extended): AnsiString; begin end;
procedure sub_00697240(A8, AC: Integer; B: Boolean; A14: Integer; A18: Single); stdcall;
var O: TOb; Q: TQ; I: Integer; X: Integer; Y: Single;
begin
  O := dep_00705944.dep_00706180(A8);
  I := AC;
  if not B then
    Q := O.F68.dep_0078A03C(I)
  else
    Q := O.F6C.dep_0078A03C(I);
  if (O <> nil) and (Q <> nil) then begin
    X := A14; Y := A18;
    Q.F9C.dep_00865418(X, dep_0089A60C(Y));
  end;
end;
end.
