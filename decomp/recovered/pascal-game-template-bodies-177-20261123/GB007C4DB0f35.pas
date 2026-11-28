//SYM TV007C4DB0.sub_007C4DB0
unit GB007C4DB0f35;
interface
type
TRec = record F0: Double; F8: Double; end;
PRec = ^TRec;
TT = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Boolean;
  Pad1: array[0..$20-$D-1] of Byte;
  F20: Byte;
end;
TC8 = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: TT;
end;
TK = class(TObject)
  function dep_00872DBC: Double;
end;
TB = class(TObject)
  procedure dep_004CBB74(P: PRec);
end;
TV007C4DB0 = class(TB)
  Pad0: array[0..$A4-$4-1] of Byte;
  FA4: TV007C4DB0;
  Pad1: array[0..$C8-$A8-1] of Byte;
  FC8: TC8;
  Pad2: array[0..$140-$CC-1] of Byte;
  F140: Single;
  Pad3: array[0..$148-$144-1] of Byte;
  F148: Double;
  Pad4: array[0..$15C-$150-1] of Byte;
  F15C: Boolean;
  procedure Q00;
  procedure Q01;
  procedure Q02;
  procedure Q03;
  procedure Q04;
  procedure Q05;
  procedure Q06;
  procedure Q07;
  procedure Q08;
  procedure Q09;
  procedure Q10;
  procedure Q11;
  procedure Q12;
  procedure Q13;
  procedure Q14;
  procedure Q15;
  procedure Q16;
  procedure Q17;
  procedure Q18;
  procedure Q19;
  procedure Q20;
  procedure Q21;
  procedure Q22;
  procedure Q23;
  procedure Q24;
  procedure Q25;
  procedure Q26;
  procedure Q27;
  procedure Q28;
  procedure Q29;
  procedure Q30;
  procedure Q31;
  procedure Q32;
  procedure Q33;
  procedure Q34;
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12(P: PRec); virtual;
  function dep_007C3384: Integer;
  procedure dep_007C4F50(P: PRec);
  procedure dep_007C4EEC(var R: TRec; B: Boolean);
  procedure sub_007C4DB0(P: PRec);
end;
function dep_00872CE4: TK;
function dep_004A69FC(S: Single): Single;
implementation
procedure TV007C4DB0.Q00; begin end;
procedure TV007C4DB0.Q01; begin end;
procedure TV007C4DB0.Q02; begin end;
procedure TV007C4DB0.Q03; begin end;
procedure TV007C4DB0.Q04; begin end;
procedure TV007C4DB0.Q05; begin end;
procedure TV007C4DB0.Q06; begin end;
procedure TV007C4DB0.Q07; begin end;
procedure TV007C4DB0.Q08; begin end;
procedure TV007C4DB0.Q09; begin end;
procedure TV007C4DB0.Q10; begin end;
procedure TV007C4DB0.Q11; begin end;
procedure TV007C4DB0.Q12; begin end;
procedure TV007C4DB0.Q13; begin end;
procedure TV007C4DB0.Q14; begin end;
procedure TV007C4DB0.Q15; begin end;
procedure TV007C4DB0.Q16; begin end;
procedure TV007C4DB0.Q17; begin end;
procedure TV007C4DB0.Q18; begin end;
procedure TV007C4DB0.Q19; begin end;
procedure TV007C4DB0.Q20; begin end;
procedure TV007C4DB0.Q21; begin end;
procedure TV007C4DB0.Q22; begin end;
procedure TV007C4DB0.Q23; begin end;
procedure TV007C4DB0.Q24; begin end;
procedure TV007C4DB0.Q25; begin end;
procedure TV007C4DB0.Q26; begin end;
procedure TV007C4DB0.Q27; begin end;
procedure TV007C4DB0.Q28; begin end;
procedure TV007C4DB0.Q29; begin end;
procedure TV007C4DB0.Q30; begin end;
procedure TV007C4DB0.Q31; begin end;
procedure TV007C4DB0.Q32; begin end;
procedure TV007C4DB0.Q33; begin end;
procedure TV007C4DB0.Q34; begin end;
procedure TV007C4DB0.V00; begin end;
procedure TV007C4DB0.V01; begin end;
procedure TV007C4DB0.V02; begin end;
procedure TV007C4DB0.V03; begin end;
procedure TV007C4DB0.V04; begin end;
procedure TV007C4DB0.V05; begin end;
procedure TV007C4DB0.V06; begin end;
procedure TV007C4DB0.V07; begin end;
procedure TV007C4DB0.V08; begin end;
procedure TV007C4DB0.V09; begin end;
procedure TV007C4DB0.V10; begin end;
procedure TV007C4DB0.V11; begin end;
procedure TV007C4DB0.V12(P: PRec); begin end;
function TK.dep_00872DBC: Double; begin Result := 0; end;
function TV007C4DB0.dep_007C3384: Integer; begin Result := 0; end;
procedure TV007C4DB0.dep_007C4F50(P: PRec); begin end;
procedure TV007C4DB0.dep_007C4EEC(var R: TRec; B: Boolean); begin end;
procedure TB.dep_004CBB74(P: PRec); begin end;
function dep_00872CE4: TK; begin Result := nil; end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
procedure TV007C4DB0.sub_007C4DB0(P: PRec);
var L: Single;
begin
  if P.F8 > F148 then
  begin
    if FC8.F28.FC and (FC8.F28.F20 <> 3) then
    begin
      F140 := dep_00872CE4.dep_00872DBC * (P.F0 * 1000) / dep_007C3384 + F140;
      if F140 > 1 then
      begin
        L := dep_004A69FC(F140);
        dep_007C4F50(P);
        F140 := L;
      end;
    end;
    F15C := False;
    dep_007C4EEC(P^, True);
    dep_004CBB74(P);
    F148 := P.F8;
  end;
  FA4.V12(P);
end;
end.
