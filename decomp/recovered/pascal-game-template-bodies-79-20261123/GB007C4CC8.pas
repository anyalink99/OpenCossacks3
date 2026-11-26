unit GB007C4CC8;
interface
type
TRec = record F0: Double; F8: Double; end;
PRec = ^TRec;
TA4 = class(TObject)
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
end;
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
TV007C4CC8 = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Boolean;
  Pad1: array[0..$C8-$A1-1] of Byte;
  FC8: TC8;
  Pad2: array[0..$140-$CC-1] of Byte;
  F140: Single;
  Pad3: array[0..$148-$144-1] of Byte;
  F148: Double;
  Pad4: array[0..$15C-$150-1] of Byte;
  F15C: Boolean;
  function dep_007C3384: Integer;
  procedure dep_007C4F50(P: PRec);
  procedure dep_007C4EEC(var R: TRec; B: Boolean);
  procedure dep_004CBB74(P: PRec);
  procedure dep_007C4E98(P: PRec);
  procedure sub_007C4CC8(P: PRec);
end;
function dep_00872CE4: TK;
function dep_004A69FC(S: Single): Single;
implementation
procedure TA4.V00; begin end;
procedure TA4.V01; begin end;
procedure TA4.V02; begin end;
procedure TA4.V03; begin end;
procedure TA4.V04; begin end;
procedure TA4.V05; begin end;
procedure TA4.V06; begin end;
procedure TA4.V07; begin end;
procedure TA4.V08; begin end;
procedure TA4.V09; begin end;
procedure TA4.V10; begin end;
procedure TA4.V11; begin end;
procedure TA4.V12(P: PRec); begin end;
function TK.dep_00872DBC: Double; begin Result := 0; end;
function TV007C4CC8.dep_007C3384: Integer; begin Result := 0; end;
procedure TV007C4CC8.dep_007C4F50(P: PRec); begin end;
procedure TV007C4CC8.dep_007C4EEC(var R: TRec; B: Boolean); begin end;
procedure TV007C4CC8.dep_004CBB74(P: PRec); begin end;
procedure TV007C4CC8.dep_007C4E98(P: PRec); begin end;
function dep_00872CE4: TK; begin Result := nil; end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
procedure TV007C4CC8.sub_007C4CC8(P: PRec);
var L: Single;
begin
  if FA0 and (P.F8 > F148) then
  begin
    if FC8.F28.FC then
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
    dep_007C4E98(P);
    dep_004CBB74(P);
    F148 := P.F8;
  end;
end;
end.
