unit GB0069A520;
//SYM sub_0069A520
interface
type
TZ = class(TObject) procedure dep_0078D890(const S: AnsiString); end;
TQ = class(TObject) function dep_0078DDFC(B: Integer): TZ; end;
TY = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TQ; end;
TM = class(TObject) function dep_00706180(A: Integer): TY; end;
function dep_00705944: TM;
procedure sub_0069A520(A: Integer; B: Integer; S: AnsiString); stdcall;
implementation
procedure TZ.dep_0078D890(const S: AnsiString); begin end;
function TQ.dep_0078DDFC(B: Integer): TZ; begin Result := nil; end;
function TM.dep_00706180(A: Integer): TY; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_0069A520(A: Integer; B: Integer; S: AnsiString); stdcall;
var X: TY;
begin
  X := dep_00705944.dep_00706180(A);
  if (X <> nil) and (X.F18.dep_0078DDFC(B) <> nil) then
    X.F18.dep_0078DDFC(B).dep_0078D890(S);
end;
end.
