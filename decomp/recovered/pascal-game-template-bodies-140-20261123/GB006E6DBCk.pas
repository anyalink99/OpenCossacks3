unit GB006E6DBCk;
interface
type
TQ = class(TObject) procedure dep_005E16F4(B: Integer; R: TObject); end;
TM = class(TObject) function dep_00705F70(A: Integer): TQ; end;
TG = class(TObject) function dep_00895358(K, C, D: Integer): TObject; end;
function dep_00705944: TM;
procedure sub_006E6DBC(A, B, C: Integer); stdcall;
var dep_008FCB94: TG;
implementation
procedure TQ.dep_005E16F4(B: Integer; R: TObject); begin end;
function TM.dep_00705F70(A: Integer): TQ; begin Result := nil; end;
function TG.dep_00895358(K, C, D: Integer): TObject; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_006E6DBC(A, B, C: Integer); stdcall;
var R: TObject; Q: TQ;
begin
  R := TG(Integer(dep_008FCB94) * 1).dep_00895358(7, C, 0);
  Q := dep_00705944.dep_00705F70(A);
  if Q <> nil then Q.dep_005E16F4(B, R);
end;
end.
