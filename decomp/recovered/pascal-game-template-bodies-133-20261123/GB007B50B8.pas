unit GB007B50B8;
interface
type
TRec = record A, B, C: Integer; end;
TH = class(TObject)
  procedure dep_00890D00(var R: TRec);
end;
TU = class(TObject)
  Pad: array[0..$163-4] of Byte;
  F164: Integer;
  procedure dep_007D6E70(N: Integer);
end;
TOb = class(TObject)
  Pad: array[0..$CB-4] of Byte;
  FCC: TU;
end;
TArr = array[0..1000] of TOb;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
end;
TW = class(TObject)
  procedure dep_007C2544(N: Integer);
  procedure dep_007C0540;
end;
TX = class;
TM = class(TObject)
  function dep_00732EF8(X: TX): Boolean;
end;
TG = class(TObject)
  Pad: array[0..$6B-4] of Byte;
  F6C: TM;
end;
PG = ^TG;
TX = class(TObject)
  F4, F8, FC: Integer;
  F10: TL;
  F14: TW;
  Pad: array[0..$37-$18] of Byte;
  F38: TH;
  Pad2: array[0..$D3-$3C] of Byte;
  FD4: Integer;
  Pad3: array[0..$E3-$D8] of Byte;
  FE4: Integer;
  FE8: TRec;
  FF4: Integer;
  Pad4: array[0..$19F-$F8] of Byte;
  F1A0: Boolean;
  function dep_007B1F4C: Integer;
  procedure sub_007B50B8;
end;
var dep_008FC414: PG;
implementation
procedure TH.dep_00890D00(var R: TRec); begin end;
procedure TU.dep_007D6E70(N: Integer); begin end;
procedure TW.dep_007C2544(N: Integer); begin end;
procedure TW.dep_007C0540; begin end;
function TM.dep_00732EF8(X: TX): Boolean; begin Result := False; end;
function TX.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TX.sub_007B50B8;
var I: Integer;
begin
  F38.dep_00890D00(FE8);
  FD4 := FF4;
  I := Integer(dep_008FC414);
  I := PInteger(I)^;
  if TG(I).F6C.dep_00732EF8(Self) then
  begin
    if F1A0 then
    begin
      for I := 0 to dep_007B1F4C - 1 do
        with F10.F8^[I].FCC do
          dep_007D6E70(F164);
    end
    else
      for I := 0 to dep_007B1F4C - 1 do
        F10.F8^[I].FCC.dep_007D6E70(0);
    F14.dep_007C2544(FE4);
    F14.dep_007C0540;
  end;
end;
end.
