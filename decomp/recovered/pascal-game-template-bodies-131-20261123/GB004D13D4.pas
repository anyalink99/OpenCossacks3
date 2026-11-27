unit GB004D13D4;
interface
type
T18 = class(TObject)
  procedure dep_0088FB14(B: Byte);
end;
T11C = class(TObject)
  function dep_004E9BEC: Integer;
end;
TS = class(TObject)
  Pad0: array[4..$17] of Byte;
  F18: T18;
  Pad1: array[$1C..$10F] of Byte;
  F110, F111, F112, F113: Boolean;
  Pad2: array[$114..$11B] of Byte;
  F11C: T11C;
  Pad3: array[$120..$122] of Byte;
  F123: Byte;
  Pad4: Byte;
  F125: Byte;
  procedure sub_004D13D4;
end;
procedure dep_004AFD24(A, B: Integer); stdcall;
procedure dep_004AFD2C(A, B: Integer); stdcall;
procedure dep_004AFBC4(A: Integer; P: Pointer); stdcall;
procedure dep_004AFBDC(A, B: Integer); stdcall;
procedure dep_004AFDF4(A: Integer); stdcall;
implementation
procedure T18.dep_0088FB14(B: Byte); begin end;
function T11C.dep_004E9BEC: Integer; begin Result := 0; end;
procedure dep_004AFD24(A, B: Integer); stdcall; begin end;
procedure dep_004AFD2C(A, B: Integer); stdcall; begin end;
procedure dep_004AFBC4(A: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFBDC(A, B: Integer); stdcall; begin end;
procedure dep_004AFDF4(A: Integer); stdcall; begin end;
procedure TS.sub_004D13D4;
var V: Cardinal;
  procedure dep_004D139C(A: Boolean; B: Byte; C: Integer);
  begin
    if A then F18 := nil;
  end;
begin
  dep_004AFD24($B53, F11C.dep_004E9BEC);
  if (F123 and 8) <> 0 then dep_004AFD2C($B52, 1)
  else dep_004AFD2C($B52, 0);
  dep_004D139C(True, $0D, $BA1);
  dep_004D139C(F113, 5, $B71);
  dep_004D139C(F110, 4, $B44);
  dep_004D139C(F112, 8, $B50);
  dep_004D139C(F111, 7, $B60);
  dep_004AFBC4($D54, @V);
  dep_004D139C(V < 8, 6, $BD0);
  F18.dep_0088FB14(2);
  dep_004AFBDC($C50, $1102);
  case F125 of
  0, 1: dep_004AFDF4($1D01);
  2: dep_004AFDF4($1D00);
  end;
end;
end.
