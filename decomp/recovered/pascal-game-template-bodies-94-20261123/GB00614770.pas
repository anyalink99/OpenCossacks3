unit GB00614770;
interface
type
TI = class(TObject)
  function dep_007C7D48: AnsiString;
end;
TS = class(TObject)
  procedure dep_0042C238(N: Integer);
  procedure dep_0042BA14(B: Byte);
  procedure dep_0042DA78(const S: AnsiString);
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: Byte;
  procedure dep_004CC59C(P: TS);
  function dep_00614ED0: Integer;
  function dep_006148CC(I: Integer): TI;
  procedure sub_00614770(P: TS);
end;
implementation
function TI.dep_007C7D48: AnsiString; begin end;
procedure TS.dep_0042C238(N: Integer); begin end;
procedure TS.dep_0042BA14(B: Byte); begin end;
procedure TS.dep_0042DA78(const S: AnsiString); begin end;
procedure TX.dep_004CC59C(P: TS); begin end;
function TX.dep_00614ED0: Integer; begin Result := 0; end;
function TX.dep_006148CC(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_00614770(P: TS);
var I: Integer;
begin
  dep_004CC59C(P);
  P.dep_0042C238(0);
  P.dep_0042BA14(FC);
  P.dep_0042C238(dep_00614ED0);
  for I := 0 to dep_00614ED0 - 1 do
    P.dep_0042DA78(dep_006148CC(I).dep_007C7D48);
end;
end.
