unit GB00865750;
interface
type
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure V0; virtual; procedure V1; virtual; procedure V2(L: TD00404544); virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10(N: Integer); virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14(const S: AnsiString); virtual; 
end;
TD00404544C = class of TD00404544;
TRec = record A, B: AnsiString; C: Integer; end;
TArr = array[0..1000] of TRec;
PArr = ^TArr;
TX = class(TObject)
  F4: PArr;
  function dep_00865328: Integer;
  procedure sub_00865750(D: TD00404544);
end;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.V0; begin end; procedure TD00404544.V1; begin end; procedure TD00404544.V3; begin end; procedure TD00404544.V4; begin end; procedure TD00404544.V5; begin end; procedure TD00404544.V6; begin end; procedure TD00404544.V7; begin end; procedure TD00404544.V8; begin end; procedure TD00404544.V9; begin end; procedure TD00404544.V11; begin end; procedure TD00404544.V12; begin end; procedure TD00404544.V13; begin end; 
procedure TD00404544.V2(L: TD00404544); begin end;
procedure TD00404544.V10(N: Integer); begin end;
procedure TD00404544.V14(const S: AnsiString); begin end;
function TX.dep_00865328: Integer; begin Result := 0; end;
procedure TX.sub_00865750(D: TD00404544);
var L: TD00404544; I, N: Integer;
begin
  L := dep_004229D8.dep_00404544;
  L.V10(dep_00865328);
  N := dep_00865328 - 1;
  for I := 0 to N do
    L.V14(F4^[I].A + '=' + F4^[I].B);
  D.V2(L);
  L.Free;
end;
end.
