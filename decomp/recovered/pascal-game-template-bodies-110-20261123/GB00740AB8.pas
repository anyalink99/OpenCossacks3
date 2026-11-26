unit GB00740AB8;
interface
type
TV3 = record X, Y, Z: Single; end;
TSet = set of 0..7;
TEv = procedure of object;
TC005A2184 = class(TObject)
  class function dep_005A23CC: Boolean;
end;
TItem = class(TObject)
  procedure dep_007CA66C(S: Single);
  procedure dep_007BFD1C(S: Single);
  procedure dep_007CA310(I: Integer);
  procedure dep_007CA2FC(I: Integer);
  procedure dep_007B1FB0(I: Integer);
  procedure dep_007B1FA4(I: Integer);
end;
TC007C3160 = class(TItem)
end;
TC007AF5E8 = class(TItem)
end;
TItem2 = class(TObject)
  procedure dep_007B50B8;
end;
TF8C = class(TObject)
  procedure dep_005F2A70(const V: TV3);
end;
TL8 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: TObject;
end;
TD0089DD0C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  constructor dep_0089DD0C;
  function dep_0089DF30(I: Integer): TObject;
end;
TFF0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TF8C;
  function dep_0075E0F4: Integer;
  function dep_0075DF14(I: Integer): TItem;
  procedure dep_0075E7A4(L: TD0089DD0C; A, B: Single);
end;
TFF8 = class(TObject)
  Pad0: array[0..21] of Byte;
  F1A: Boolean;
  F1B: Boolean;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: Boolean;
  Pad2: array[0..38] of Byte;
  F48: Integer;
  F4C: Boolean;
  function dep_00849258(L: TL8): Boolean;
end;
TF100 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  Pad1: array[0..3] of Byte;
  F24: Single;
  procedure dep_00890D28(var V: TV3);
end;
TF130 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Boolean;
  procedure dep_0079B048;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TItem2;
end;
TX = class(TObject)
  procedure dep_00795E18(F: TF130);
end;
TA2 = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: Integer;
end;
TA = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: Integer;
  Pad1: array[0..447] of Byte;
  F274: Integer;
  function dep_0076B894: Boolean;
  procedure dep_007704C8;
  procedure dep_007700D0(B: Byte);
  function dep_0076FFF0(L: TFF8): Boolean;
  procedure dep_0076FF5C(L: TFF8);
  procedure dep_00770190;
  procedure dep_00770160;
  function dep_0076FE78: TA2;
end;
TB = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TEv;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
  function dep_0059B13C: Single;
end;
TR = class(TObject)
  Pad0: array[0..271] of Byte;
  F114: Boolean;
  Pad1: array[0..78] of Byte;
  F164: Boolean;
  Pad2: array[0..99] of Byte;
  F1C9: Boolean;
  F1CA: Boolean;
  F1CB: Boolean;
  Pad3: array[0..338] of Byte;
  F31F: Boolean;
  procedure dep_007A5C58(S: Single);
  procedure dep_007A5C98(S: Single);
  procedure dep_007AB56C(S: Single);
  procedure dep_007A9228(S: Single);
  procedure dep_007AC598(A, B: Single);
end;
TQ = class(TObject)
  function dep_005A6B60(I: Integer): Integer;
end;
TF4 = class(TObject)
  Pad0: array[0..227] of Byte;
  FE8: Boolean;
  FE9: Boolean;
  Pad1: array[0..129] of Byte;
  F16C: Boolean;
  function dep_00710280: TR;
  function dep_007174B4: TQ;
end;
TS = class(TObject)
  F4: TF4;
  F8: TSet;
  Pad0: array[0..66] of Byte;
  F4C: Byte;
  Pad1: array[0..66] of Byte;
  F90: Byte;
  Pad2: array[0..66] of Byte;
  FD4: Byte;
  Pad3: array[0..2] of Byte;
  FD8: Single;
  Pad4: array[0..3] of Byte;
  FE0: Single;
  FE4: Single;
  FE8: Single;
  FEC: Single;
  FF0: TFF0;
  Pad5: array[0..3] of Byte;
  FF8: TFF8;
  FFC: TObject;
  F100: TF100;
  Pad6: array[0..11] of Byte;
  F110: Single;
  Pad7: array[0..4] of Byte;
  F119: Byte;
  Pad8: array[0..21] of Byte;
  F130: TF130;
  Pad9: array[0..0] of Byte;
  F135: Byte;
  Pad10: array[0..0] of Byte;
  F137: Boolean;
  Pad11: array[0..39] of Byte;
  F160: Boolean;
  function dep_007406D0: TA;
  function dep_00740700: TB;
  function dep_00740724: TB;
  procedure dep_00741494(B: Byte);
  procedure dep_007422B8(B: Byte);
  function dep_007415A0(B: Byte): Boolean;
  procedure dep_0073F45C;
  procedure dep_0073EFF0;
  procedure dep_00742628(B: Byte);
  procedure dep_0073F868;
  procedure dep_00741538(B: Byte);
  procedure dep_00742890(B: Byte);
  procedure dep_00742918;
  function dep_00742070: TX;
  procedure dep_0073FD54;
  procedure dep_0074155C(B: Byte);
  procedure dep_0073EFCC;
  function sub_00740AB8(P1, P2: Integer; S1, S2, S3, S4: Integer): Integer;
end;
TD0089DD0CC = class of TD0089DD0C;
var dep_0089D1DC: TD0089DD0CC;
implementation
class function TC005A2184.dep_005A23CC: Boolean; begin Result := False; end;
procedure TItem.dep_007CA66C(S: Single); begin end;
procedure TItem.dep_007BFD1C(S: Single); begin end;
procedure TItem.dep_007CA310(I: Integer); begin end;
procedure TItem.dep_007CA2FC(I: Integer); begin end;
procedure TItem.dep_007B1FB0(I: Integer); begin end;
procedure TItem.dep_007B1FA4(I: Integer); begin end;
procedure TItem2.dep_007B50B8; begin end;
procedure TF8C.dep_005F2A70(const V: TV3); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
function TD0089DD0C.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TFF0.dep_0075E0F4: Integer; begin Result := 0; end;
function TFF0.dep_0075DF14(I: Integer): TItem; begin Result := nil; end;
procedure TFF0.dep_0075E7A4(L: TD0089DD0C; A, B: Single); begin end;
function TFF8.dep_00849258(L: TL8): Boolean; begin Result := False; end;
procedure TF100.dep_00890D28(var V: TV3); begin end;
procedure TF130.dep_0079B048; begin end;
function TF130.dep_0079AF6C: Integer; begin Result := 0; end;
function TF130.dep_0079AF38(I: Integer): TItem2; begin Result := nil; end;
procedure TX.dep_00795E18(F: TF130); begin end;
function TA.dep_0076B894: Boolean; begin Result := False; end;
procedure TA.dep_007704C8; begin end;
procedure TA.dep_007700D0(B: Byte); begin end;
function TA.dep_0076FFF0(L: TFF8): Boolean; begin Result := False; end;
procedure TA.dep_0076FF5C(L: TFF8); begin end;
procedure TA.dep_00770190; begin end;
procedure TA.dep_00770160; begin end;
function TA.dep_0076FE78: TA2; begin Result := nil; end;
procedure TB.V0; begin end; procedure TB.V1; begin end; procedure TB.V2; begin end; procedure TB.V3; begin end; procedure TB.V4; begin end; procedure TB.V5; begin end; procedure TB.V6; begin end; procedure TB.V7; begin end; procedure TB.V8; begin end; procedure TB.V9; begin end; procedure TB.V10; begin end; procedure TB.V11; begin end; procedure TB.V12; begin end; procedure TB.V13; begin end;
procedure TB.V14(B: Boolean); begin end;
function TB.dep_0059B13C: Single; begin Result := 0; end;
procedure TR.dep_007A5C58(S: Single); begin end;
procedure TR.dep_007A5C98(S: Single); begin end;
procedure TR.dep_007AB56C(S: Single); begin end;
procedure TR.dep_007A9228(S: Single); begin end;
procedure TR.dep_007AC598(A, B: Single); begin end;
function TQ.dep_005A6B60(I: Integer): Integer; begin Result := 0; end;
function TF4.dep_00710280: TR; begin Result := nil; end;
function TF4.dep_007174B4: TQ; begin Result := nil; end;
function TS.dep_007406D0: TA; begin Result := nil; end;
function TS.dep_00740700: TB; begin Result := nil; end;
function TS.dep_00740724: TB; begin Result := nil; end;
procedure TS.dep_00741494(B: Byte); begin end;
procedure TS.dep_007422B8(B: Byte); begin end;
function TS.dep_007415A0(B: Byte): Boolean; begin Result := False; end;
procedure TS.dep_0073F45C; begin end;
procedure TS.dep_0073EFF0; begin end;
procedure TS.dep_00742628(B: Byte); begin end;
procedure TS.dep_0073F868; begin end;
procedure TS.dep_00741538(B: Byte); begin end;
procedure TS.dep_00742890(B: Byte); begin end;
procedure TS.dep_00742918; begin end;
function TS.dep_00742070: TX; begin Result := nil; end;
procedure TS.dep_0073FD54; begin end;
procedure TS.dep_0074155C(B: Byte); begin end;
procedure TS.dep_0073EFCC; begin end;
function TS.sub_00740AB8(P1, P2: Integer; S1, S2, S3, S4: Integer): Integer;
var
  L4: TD0089DD0C;
  L8: TL8;
  LC: TFF8;
  V: TV3;
  I: Integer;
  R: TR;
  P: TA2;
  X: Integer;
begin
  if not dep_007406D0.dep_0076B894 and TC005A2184.dep_005A23CC then
    dep_007406D0.dep_007704C8;
  if F4.FE8 and F4.FE9 then
  begin
    if 1 in F8 then dep_00741494(3);
    if 2 in F8 then dep_007422B8(3);
  end;
  F4.FE8 := False;
  F4.FE9 := False;
  if dep_007415A0(3) then
  begin
    if F119 = 0 then F4C := 3;
    case F4C of
      1: begin
           dep_00740700.V14(True);
           dep_00740700.FA8 := dep_0073EFCC;
           dep_0073F45C;
           F4C := 2;
           dep_0073F45C;
         end;
      2: begin
           dep_0073F45C;
           if (F119 = 4) or (F119 = 5) or (F119 = 6) then
           begin
             dep_0073EFF0;
             dep_007406D0.dep_007700D0(F135);
           end;
         end;
      3: begin
           F4C := 0;
           dep_0073F45C;
           dep_0073EFF0;
           dep_007406D0.dep_007700D0(F135);
         end;
    end;
    if F4C = 0 then dep_00742628(0);
  end;
  if dep_007415A0(1) then
  begin
    case F90 of
      1: begin
           dep_00740724.V14(True);
           dep_00740724.FA8 := dep_0073EFCC;
           dep_0073F868;
           F90 := 2;
         end;
      2: dep_0073F868;
      3: begin
           F90 := 0;
           dep_0073F868;
           if (FF8 <> nil) and FF8.F1A then
           begin
             F100.dep_00890D28(V);
             FF0.F8.dep_005F2A70(V);
             for I := FF0.dep_0075E0F4 - 1 downto 0 do
               if FF0.dep_0075DF14(I) is TC007C3160 then
                 FF0.dep_0075DF14(I).dep_007CA66C(dep_00740724.dep_0059B13C)
               else if FF0.dep_0075DF14(I) is TC007AF5E8 then
                 FF0.dep_0075DF14(I).dep_007BFD1C(dep_00740724.dep_0059B13C);
             dep_00741538(9);
           end
           else
             FF8 := nil;
         end;
    end;
    if F90 = 0 then dep_00742890(0);
  end;
  if dep_007415A0(2) then
  begin
    case FD4 of
      1: dep_00742918;
      2: begin
           F130.dep_0079B048;
           dep_00742070.dep_00795E18(F130);
           if F4.F16C then dep_0073FD54;
         end;
      3: begin
           FD4 := 0;
           if F4.F16C then dep_0073FD54;
           if F137 then
           begin
             F130.dep_0079B048;
             if (FF8 <> nil) and FF8.F1B then
               if F130.F8 then
               begin
                 for I := F130.dep_0079AF6C - 1 downto 0 do
                   F130.dep_0079AF38(I).dep_007B50B8;
                 dep_00741538(9);
               end
               else
                 FF8 := nil;
           end
           else
             FF8 := nil;
           F160 := False;
           F137 := False;
         end;
    end;
    if FD4 = 0 then dep_00742890(0);
  end;
  if dep_007415A0(7) then
  begin
    if (FF8 <> nil) and FF8.F1C then
    begin
      L4 := dep_0089D1DC.dep_0089DD0C;
      FF0.dep_0075E7A4(L4, F100.F1C, F100.F24);
      FFC := nil;
      for I := 0 to L4.FC - 1 do
        if L4.dep_0089DF30(I) is TC007C3160 then
        begin
          L8 := TL8(L4.dep_0089DF30(I));
          if FF8.dep_00849258(L8) then
          begin
            if L8.FAC <> nil then
              FFC := L8.FAC
            else
              FFC := L8;
            Break;
          end;
        end;
      if FFC <> nil then dep_00741538(9);
      L4.Destroy;
    end;
    dep_0074155C(7);
  end;
  if dep_007415A0(8) then
  begin
    if (FF8 <> nil) and FF8.F20 then dep_00741538(9);
    dep_0074155C(8);
  end;
  if dep_007415A0(9) then
  begin
    LC := FF8;
    FF8 := nil;
    dep_0074155C(9);
    if (LC <> nil) and dep_007406D0.dep_0076FFF0(LC) then
    begin
      if LC.F48 <> 0 then
        for I := 0 to FF0.dep_0075E0F4 - 1 do
          if FF0.dep_0075DF14(I) is TC007C3160 then
          begin
            if LC.F4C then
              FF0.dep_0075DF14(I).dep_007CA310(LC.F48)
            else
              FF0.dep_0075DF14(I).dep_007CA2FC(LC.F48);
          end
          else if FF0.dep_0075DF14(I) is TC007AF5E8 then
          begin
            if LC.F4C then
              FF0.dep_0075DF14(I).dep_007B1FB0(LC.F48)
            else
              FF0.dep_0075DF14(I).dep_007B1FA4(LC.F48);
          end;
      dep_007406D0.dep_0076FF5C(LC);
    end;
  end;
  R := F4.dep_00710280;
  if dep_007415A0(4) then
  begin
    R.dep_007A5C58(FD8);
    R.dep_007A5C98(FE0);
    dep_0074155C(4);
  end;
  if dep_007415A0(5) then
  begin
    R.dep_007AB56C(FE4);
    dep_0074155C(5);
    dep_007406D0.dep_00770190;
  end;
  if dep_007415A0(6) then
  begin
    if not R.F31F then
      R.dep_007A9228(FE8 * F110)
    else if not R.F114 and not R.F164 and not R.F1C9 and not R.F1CA and not R.F1CB then
      R.dep_007AC598(-FEC * 0.5, FE8 * 0.5);
    dep_0074155C(6);
    dep_007406D0.dep_00770160;
  end;
  P := dep_007406D0.dep_0076FE78;
  if (P <> nil) and (P.FB0 >= 0) then
    X := P.FB0
  else
    X := dep_007406D0.FB0;
  if X = 0 then X := dep_007406D0.F274;
  Result := F4.dep_007174B4.dep_005A6B60(X);
end;

end.
