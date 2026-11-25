unit GB00565A0C;
interface
type
TS = set of 0..7;
TP = class(TObject) end;
TH = class(TObject)
  procedure dep_004FBF94(P: TP; A, B: Byte);
end;
TW8 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  function dep_004FB2F0(I: Integer): TH;
end;
TW60 = class(TObject)
  F4: Integer;
  F8: TW8;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: Single;
  Pad1: array[0..$60-$5C-1] of Byte;
  F60: TW60;
  Pad2: array[0..$68-$64-1] of Byte;
  F68: Integer;
  F6C: Byte;
  Pad3: array[0..$84-$6D-1] of Byte;
  F84: Byte;
  F85: Boolean;
end;
TY = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  function dep_00562434: Integer;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
end;
TV00565A0C = class(TObject)
  Pad0: array[0..$EC-5] of Byte;
  FEC: Byte;
  Pad1: array[0..$F8-$ED-1] of Byte;
  FF8: Byte;
  Pad2: array[0..$120-$F9-1] of Byte;
  F120: TL;
  Pad3: array[0..$140-$124-1] of Byte;
  F140: TS;
  Pad4: array[0..$14C-$141-1] of Byte;
  F14C: Integer;
  Pad5: array[0..$15C-$150-1] of Byte;
  F15C: Integer;
  F160: Integer;
  Pad6: array[0..$168-$164-1] of Byte;
  F168: Single;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure Draw(P: TP); virtual;
  function dep_005658F4(I: Integer): TY;
  function dep_00565958(I, J: Integer): TX;
  procedure dep_005655E8(I: Integer);
  procedure sub_00565A0C(P: TP);
end;
implementation
procedure TH.dep_004FBF94(P: TP; A, B: Byte); begin end;
function TW8.dep_004FB2F0(I: Integer): TH; begin Result := nil; end;
function TY.dep_00562434: Integer; begin Result := 0; end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
procedure TV00565A0C.V0; begin end;
procedure TV00565A0C.V1; begin end;
procedure TV00565A0C.V2; begin end;
procedure TV00565A0C.V3; begin end;
procedure TV00565A0C.V4; begin end;
procedure TV00565A0C.V5; begin end;
procedure TV00565A0C.V6; begin end;
procedure TV00565A0C.V7; begin end;
procedure TV00565A0C.V8; begin end;
procedure TV00565A0C.V9; begin end;
procedure TV00565A0C.V10; begin end;
procedure TV00565A0C.V11; begin end;
procedure TV00565A0C.V12; begin end;
procedure TV00565A0C.V13; begin end;
procedure TV00565A0C.V14; begin end;
procedure TV00565A0C.V15; begin end;
procedure TV00565A0C.V16; begin end;
procedure TV00565A0C.V17; begin end;
procedure TV00565A0C.V18; begin end;
procedure TV00565A0C.Draw(P: TP); begin end;
function TV00565A0C.dep_005658F4(I: Integer): TY; begin Result := nil; end;
function TV00565A0C.dep_00565958(I, J: Integer): TX; begin Result := nil; end;
procedure TV00565A0C.dep_005655E8(I: Integer); begin end;
procedure TV00565A0C.sub_00565A0C(P: TP);
var Sv, I: Integer;
begin
  if not dep_005658F4(F15C).F18 and (0 in F140) and
     (((FEC = 0) and (F120 <> nil) and (F120.dep_00425DDC > 0)) or (FEC <> 0)) then begin
    Sv := F160;
    for I := 0 to dep_005658F4(F15C).dep_00562434 - 1 do begin
      if dep_00565958(F15C, I).F60.F8.F20 = 2 then
        dep_00565958(F15C, I).F60.F8.dep_004FB2F0(0).dep_004FBF94(P, dep_00565958(F15C, I).F6C, dep_00565958(F15C, I).F84)
      else if dep_00565958(F15C, I).F60.F8.F20 = 0 then
        if (not dep_00565958(F15C, I).F85 or (FEC = 3)) and (dep_00565958(F15C, I).F58 <= F168) then begin
          dep_005655E8(I);
          FF8 := 0;
          F14C := dep_00565958(F15C, I).F68;
          Draw(P);
        end;
    end;
    dep_005655E8(Sv);
  end;
  dep_005658F4(F15C).F18 := True;
end;
end.
