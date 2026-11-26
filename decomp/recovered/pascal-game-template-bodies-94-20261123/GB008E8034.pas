unit GB008E8034;
interface
type
TN = class(TObject)
  procedure dep_00898270(V: Integer; B: Boolean);
  procedure dep_008971C4(const N, V: AnsiString);
end;
TQ = class(TObject) 
  procedure dep_00899DBC(A, B, C, D: Integer);
  function dep_008990A4(I: Integer): TN;
  procedure dep_0089940C(const S: AnsiString);
end;
TDQ = class(TQ) constructor dep_008986C0; end;
TDQC = class of TDQ;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  procedure dep_008E8580(var S: AnsiString);
  function dep_008E913C: Integer;
  function sub_008E8034(S: AnsiString): Boolean;
end;
var dep_00894E68: TDQC;
implementation
procedure TN.dep_00898270(V: Integer; B: Boolean); begin end;
procedure TN.dep_008971C4(const N, V: AnsiString); begin end;
procedure TQ.dep_00899DBC(A, B, C, D: Integer); begin end;
function TQ.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TQ.dep_0089940C(const S: AnsiString); begin end;
constructor TDQ.dep_008986C0; begin end;
procedure TX.dep_008E8580(var S: AnsiString); begin end;
function TX.dep_008E913C: Integer; begin Result := 0; end;
function TX.sub_008E8034(S: AnsiString): Boolean;
var X: TQ;
begin
  if S = '' then
    dep_008E8580(S);
  X := dep_00894E68.dep_008986C0;
  X.dep_00899DBC(0, 0, 0, 0);
  X.dep_008990A4(0).dep_00898270(dep_008E913C, True);
  X.dep_008990A4(0).dep_008971C4('ProfileName', F8);
  if S <> '' then
    X.dep_0089940C(S);
  X.Free;
  Result := True;
end;
end.
