unit GB00800070;
{$G+}
interface
uses GC00800070;
type
TR = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042AD70: AnsiString;
  function dep_00429E48: Extended;
  function dep_0042955C: Boolean;
end;
TO1 = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: TObject;
  function dep_0075F3C0: Byte;
end;
TM = class(TObject)
  function dep_0076046C(const S: AnsiString): TO1;
end;
TQ = class(TObject)
  function dep_00828528(N: Integer): TObject;
end;
TY60 = class(TObject)
  function dep_0078F998(const A, B: AnsiString): TObject;
end;
TY = class(TObject)
  Pad0: array[4..$5F] of Byte;
  F60: TY60;
  function dep_00710238: TQ;
end;
TC4 = class(TObject)
  procedure dep_004E9B14(R: TR);
end;
TG44 = class(TObject)
  procedure dep_008909D0(R: TR);
end;
TS = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TG44;
  Pad1: array[$48..$B3] of Byte;
  FB4: Byte;
  Pad2: array[$B5..$BF] of Byte;
  FC0: Single;
  FC4, FC8: TC4;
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
  procedure V14(B: Boolean); virtual;
  procedure dep_007FF930(O: TObject);
  procedure dep_007FFB50(N: Integer);
  procedure dep_007FF9E8(V: Single);
  procedure dep_007FFA28(V: Single);
end;
TC007C3160 = class(TObject)
end;
TV = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: TObject;
  F14: TS;
  F18, F19, F1A: Boolean;
  procedure sub_00800070(R: TR);
  procedure dep_004CC978(R: TR);
  function dep_004CC5C8: TObject;
  procedure dep_00800278(O: TObject);
end;
implementation
function TR.dep_0042A020: Integer; begin Result := 0; end;
function TR.dep_0042AD70: AnsiString; begin Result := ''; end;
function TR.dep_00429E48: Extended; begin Result := 0; end;
function TR.dep_0042955C: Boolean; begin Result := False; end;
function TO1.dep_0075F3C0: Byte; begin Result := 0; end;
function TM.dep_0076046C(const S: AnsiString): TO1; begin Result := nil; end;
function TQ.dep_00828528(N: Integer): TObject; begin Result := nil; end;
function TY60.dep_0078F998(const A, B: AnsiString): TObject; begin Result := nil; end;
function TY.dep_00710238: TQ; begin Result := nil; end;
procedure TC4.dep_004E9B14(R: TR); begin end;
procedure TG44.dep_008909D0(R: TR); begin end;
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
procedure TS.V4; begin end;
procedure TS.V5; begin end;
procedure TS.V6; begin end;
procedure TS.V7; begin end;
procedure TS.V8; begin end;
procedure TS.V9; begin end;
procedure TS.V10; begin end;
procedure TS.V11; begin end;
procedure TS.V12; begin end;
procedure TS.V13; begin end;
procedure TS.V14(B: Boolean); begin end;
procedure TS.dep_007FF930(O: TObject); begin end;
procedure TS.dep_007FFB50(N: Integer); begin end;
procedure TS.dep_007FF9E8(V: Single); begin end;
procedure TS.dep_007FFA28(V: Single); begin end;
procedure TV.dep_004CC978(R: TR); begin end;
function TV.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TV.dep_00800278(O: TObject); begin end;
procedure TV.sub_00800070(R: TR);
var S1, S2, S3: AnsiString; N: Integer; O: TO1;
begin
  dep_004CC978(R);
  R.dep_0042A020;
  S1 := R.dep_0042AD70;
  if (S1 <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then begin
    O := TM(dep_008F4D4C).dep_0076046C(S1);
    if (O <> nil) and (O.F10 <> nil) and (F10 <> O.F10) and (O.dep_0075F3C0 = 7) then dep_00800278(O.F10);
  end;
  N := R.dep_0042A020;
  S2 := R.dep_0042AD70;
  S3 := R.dep_0042AD70;
  if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
    if N > 0 then F14.dep_007FF930(TY(dep_008FA508).dep_00710238.dep_00828528(N))
    else if S3 <> '' then F14.dep_007FF930(TY(dep_008FA508).F60.dep_0078F998(S2, S3))
    else F14.dep_007FF930(nil);
  end else F14.dep_007FF930(nil);
  F14.dep_007FFB50(R.dep_0042A020);
  F14.FC0 := R.dep_00429E48;
  F14.dep_007FF9E8(R.dep_00429E48);
  F14.dep_007FFA28(R.dep_00429E48);
  F14.FC4.dep_004E9B14(R);
  F14.FC8.dep_004E9B14(R);
  F14.FB4 := R.dep_0042A020;
  F14.F44.dep_008909D0(R);
  F14.V14(R.dep_0042955C);
  F18 := R.dep_0042955C;
  F19 := R.dep_0042955C;
  F1A := R.dep_0042955C;
end;
end.
