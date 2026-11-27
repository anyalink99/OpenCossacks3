unit GB007EF13C;
interface
type
TRec = record T: Double; F8: Double; end;
PRec = ^TRec;
TEv = procedure(Sender: TObject) of object;
T49A8 = class(TObject)
  Pad0: array[0..$1B] of Byte;
  F20: Integer;
end;
TA0 = class(TObject)
  function dep_004C49A8(I: Integer): T49A8;
end;
T2CE4 = class(TObject)
  function dep_00872DBC: Double;
end;
TOSWAnimatedSprite = class(TObject)
  Pad0: array[0..$5F] of Byte;
  F64: Boolean;
  Pad1: array[0..$3A] of Byte;
  FA0: TA0;
  Pad2: array[0..$3] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad3: array[0..$3] of Byte;
  FB4: Single;
  Pad4: array[0..$1] of Byte;
  FBA: Boolean;
  Pad5: array[0..$4] of Byte;
  FC0: Double;
  Pad6: array[0..$1F] of Byte;
  FE8: Single;
  Pad7: array[0..$3] of Byte;
  FF0: Single;
  Pad8: array[0..$3] of Byte;
  FF8: Single;
  FFC: Single;
  F100: Single;
  Pad9: array[0..$3] of Byte;
  F108: TEv;
  F110: Boolean;
  F111: Boolean;
  F112: Boolean;
  Pad10: array[0..$8] of Byte;
  F11C: Single;
  Pad11: array[0..$13] of Byte;
  F134: Single;
  Pad12: array[0..$1B] of Byte;
  F154: Single;
  F158: Single;
  Pad13: array[0..$3] of Byte;
  F160: Single;
  F164: Single;
  F168: Single;
  Pad14: array[0..$3] of Byte;
  F170: Boolean;
  F171: Boolean;
  F172: Boolean;
  F173: Boolean;
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38(B: Boolean); virtual;
  procedure dep_004CBB04(const P: TRec);
  procedure dep_007EF644;
  procedure sub_007EF13C(P: PRec);
end;
function dep_00872CE4: T2CE4;
function dep_004A6AA0(S: Single): Integer;
implementation
function dep_00872CE4: T2CE4; begin end;
function dep_004A6AA0(S: Single): Integer; begin end;
function TA0.dep_004C49A8(I: Integer): T49A8; begin end;
function T2CE4.dep_00872DBC: Double; begin end;
procedure TOSWAnimatedSprite.V00; begin end;
procedure TOSWAnimatedSprite.V04; begin end;
procedure TOSWAnimatedSprite.V08; begin end;
procedure TOSWAnimatedSprite.V0C; begin end;
procedure TOSWAnimatedSprite.V10; begin end;
procedure TOSWAnimatedSprite.V14; begin end;
procedure TOSWAnimatedSprite.V18; begin end;
procedure TOSWAnimatedSprite.V1C; begin end;
procedure TOSWAnimatedSprite.V20; begin end;
procedure TOSWAnimatedSprite.V24; begin end;
procedure TOSWAnimatedSprite.V28; begin end;
procedure TOSWAnimatedSprite.V2C; begin end;
procedure TOSWAnimatedSprite.V30; begin end;
procedure TOSWAnimatedSprite.V34; begin end;
procedure TOSWAnimatedSprite.V38(B: Boolean); begin end;
procedure TOSWAnimatedSprite.dep_004CBB04(const P: TRec); begin end;
procedure TOSWAnimatedSprite.dep_007EF644; begin end;
procedure TOSWAnimatedSprite.sub_007EF13C(P: PRec);
var S: Double; N, I: Integer;
begin
  P := P;
  dep_004CBB04(P^);
  if F173 and (FA8 <> -1) then
  begin
    N := FA0.dep_004C49A8(FA8).F20;
    if N = 0 then
      N := FAC;
    if FBA and (N > 0) then
    begin
      if (FFC > 0) and not F64 then
      begin
        FFC := FFC - dep_00872CE4.dep_00872DBC * P^.T;
        if FFC < 0 then
        begin
          FC0 := Abs(FFC) * 1000 / N + FC0;
          FFC := 0;
          V38(True);
        end;
      end
      else
        FC0 := dep_00872CE4.dep_00872DBC * (P^.T * 1000) / N + FC0;
      if FC0 >= 1 then
        for I := 0 to dep_004A6AA0(FC0) - 1 do
        begin
          dep_007EF644;
          FC0 := FC0 - 1;
        end;
    end;
    if F64 then
    begin
      if F11C <> 0 then
      begin
        if F154 > 0 then
          F158 := P^.T / F154 + F158
        else
          F158 := 1;
        if F158 >= 1 then
        begin
          FB4 := FB4 + F11C;
          F158 := 0;
        end;
      end;
      if F164 > 0 then
      begin
        F168 := P^.T / F164 + F168;
        if F168 > 1 then
        begin
          if F170 then
          begin
            F164 := 0;
            F168 := 0;
          end;
          if F160 = 0 then
          begin
            if F172 and F64 then
              V38(False);
            if F171 and F173 then
              F173 := False;
          end;
        end;
      end;
      if FE8 + FF0 + FF8 > 0 then
      begin
        if F112 then
        begin
          FFC := (P^.F8 - F100) * 2 + FFC;
          if FFC > F100 then
          begin
            FFC := P^.F8;
            F112 := False;
            if Assigned(F108) then
              F108(Self);
            if not F110 then
            begin
              FE8 := 0;
              FF0 := 0;
              FF8 := 0;
            end;
          end;
        end;
        if FFC = 0 then
          FFC := P^.F8;
        S := FE8 + FF0 + FF8 + FFC;
        if S + F134 < P^.F8 then
        begin
          F100 := P^.F8;
          if Assigned(F108) then
            F108(Self);
          if F110 then
          begin
            if F111 then
              F112 := True
            else
            begin
              F112 := False;
              FFC := P^.F8;
            end;
          end
          else
          begin
            FE8 := 0;
            FF0 := 0;
            FF8 := 0;
          end;
        end
        else if P^.F8 <= S then
          F100 := P^.F8;
      end;
    end;
  end;
end;

end.
