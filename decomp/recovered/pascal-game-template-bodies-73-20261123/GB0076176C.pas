unit GB0076176C;
interface
type
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  function dep_0075F3C0: Byte;
end;
TR = class(TObject)
  procedure dep_00883DC8(P: TObject);
end;
TQ2 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TR;
  function dep_0075F3C0: Byte;
end;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
end;
TC00887D14 = class(TObject)
  procedure dep_0088935C(A: TObject);
  procedure dep_00889E24(A: Integer);
end;
TC00885104 = class(TObject)
  procedure dep_00886CC8(A: TObject);
end;
TC00881460 = class(TObject)
end;
TC0087DF3C = class(TObject)
  procedure dep_0088047C(A: TObject);
  procedure dep_0088037C(A: Integer);
end;
TC008795F4 = class(TObject)
  procedure dep_0087A3B4(A: TObject);
  procedure dep_0087B47C(A: Integer);
end;
TC00801F54 = class(TObject)
  procedure dep_008038A8(A: TObject);
  procedure dep_00803970(A: Integer);
end;
TC007FEB9C = class(TObject)
  procedure dep_00800278(A: TObject);
  procedure dep_00800374(A: Integer);
end;
TC007F8A14 = class(TObject)
  procedure dep_007F9B4C(A: TObject);
  procedure dep_007F9C5C(A: Integer);
end;
TC007ECB68 = class(TObject)
  procedure dep_007F19D0(A: TObject);
  procedure dep_007F1B20(A: Integer);
end;
TV = class(TObject)
  F4: TA;
  Pad0: array[0..$14-9] of Byte;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..$24-$1C-1] of Byte;
  F24, F28, F2C, F30, F34, F38: Integer;
  procedure sub_0076176C(P: TObject);
end;
function dep_0076046C(A: TObject; B: Integer): TQ;
implementation
function TQ.dep_0075F3C0: Byte; begin Result := 0; end;
function TQ2.dep_0075F3C0: Byte; begin Result := 0; end;
procedure TR.dep_00883DC8(P: TObject); begin end;
procedure TC00887D14.dep_0088935C(A: TObject); begin end;
procedure TC00887D14.dep_00889E24(A: Integer); begin end;
procedure TC00885104.dep_00886CC8(A: TObject); begin end;
procedure TC0087DF3C.dep_0088047C(A: TObject); begin end;
procedure TC0087DF3C.dep_0088037C(A: Integer); begin end;
procedure TC008795F4.dep_0087A3B4(A: TObject); begin end;
procedure TC008795F4.dep_0087B47C(A: Integer); begin end;
procedure TC00801F54.dep_008038A8(A: TObject); begin end;
procedure TC00801F54.dep_00803970(A: Integer); begin end;
procedure TC007FEB9C.dep_00800278(A: TObject); begin end;
procedure TC007FEB9C.dep_00800374(A: Integer); begin end;
procedure TC007F8A14.dep_007F9B4C(A: TObject); begin end;
procedure TC007F8A14.dep_007F9C5C(A: Integer); begin end;
procedure TC007ECB68.dep_007F19D0(A: TObject); begin end;
procedure TC007ECB68.dep_007F1B20(A: Integer); begin end;
function dep_0076046C(A: TObject; B: Integer): TQ; begin Result := nil; end;
procedure TV.sub_0076176C(P: TObject);
var O: TQ;
begin
  O := dep_0076046C(F4.F18, F14);
  if O <> nil then
    if (O.dep_0075F3C0 = 1) and (P is TC00887D14) then
      with TC00887D14(P) do begin dep_0088935C(O.F10); dep_00889E24(Self.F18); end
    else if (O.dep_0075F3C0 = 2) and (P is TC00885104) then
      TC00885104(P).dep_00886CC8(O.F10)
    else if (O.dep_0075F3C0 = 3) and (P is TC00881460) then
      TR(O.F10).dep_00883DC8(P)
    else if (O.dep_0075F3C0 = 4) and (P is TC0087DF3C) then
      with TC0087DF3C(P) do begin dep_0088047C(O.F10); dep_0088037C(Self.F24); end
    else if (O.dep_0075F3C0 = 5) and (P is TC008795F4) then
      with TC008795F4(P) do begin dep_0087A3B4(O.F10); dep_0087B47C(Self.F28); end
    else if (O.dep_0075F3C0 = 6) and (P is TC00801F54) then
      with TC00801F54(P) do begin dep_008038A8(O.F10); dep_00803970(Self.F2C); end
    else if (O.dep_0075F3C0 = 7) and (P is TC007FEB9C) then
      with TC007FEB9C(P) do begin dep_00800278(O.F10); dep_00800374(Self.F30); end
    else if (O.dep_0075F3C0 = 8) and (P is TC007F8A14) then
      with TC007F8A14(P) do begin dep_007F9B4C(O.F10); dep_007F9C5C(Self.F34); end
    else if (O.dep_0075F3C0 = 9) and (P is TC007ECB68) then
      with TC007ECB68(P) do begin dep_007F19D0(O.F10); dep_007F1B20(Self.F38); end;
end;

end.
