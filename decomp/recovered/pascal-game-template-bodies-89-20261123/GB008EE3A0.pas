unit GB008EE3A0;
interface
type
TRF = (rfReplaceAll, rfIgnoreCase);
TRFS = set of TRF;
TA = class(TObject)
  procedure dep_005DDBE8(const P2: AnsiString; var S: AnsiString);
end;
TB = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Byte;
  procedure dep_005DE22C(const P1: AnsiString; const P2: AnsiString; F: Byte; var S: AnsiString);
end;
TW = class(TObject)
  procedure sub_008EE3A0(const P1: AnsiString; const P2: AnsiString; A: TA; B: TB; var S: AnsiString);
end;
implementation
procedure TA.dep_005DDBE8(const P2: AnsiString; var S: AnsiString); begin end;
procedure TB.dep_005DE22C(const P1: AnsiString; const P2: AnsiString; F: Byte; var S: AnsiString); begin end;
function dep_00412404(const S, O, N: AnsiString; F: TRFS): AnsiString; begin end;
procedure TW.sub_008EE3A0(const P1: AnsiString; const P2: AnsiString; A: TA; B: TB; var S: AnsiString);
begin
  if P1 = '' then A.dep_005DDBE8(P2, S)
  else B.dep_005DE22C(P1, P2, B.F10, S);
  if S = '' then S := P2;
  S := dep_00412404(S, #13#10, ' ', [rfReplaceAll, rfIgnoreCase]);
  S := dep_00412404(S, #10#13, ' ', [rfReplaceAll, rfIgnoreCase]);
end;
end.