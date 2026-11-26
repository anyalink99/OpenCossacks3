unit GB0052EDF0;
interface
type
TIt = class(TObject)
  procedure V0; virtual;
  function V4: Integer; virtual;
  function V8: Integer; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  function V14(N: Integer): Boolean; virtual;
end;
TQ = class(TObject)
  function dep_0051F2A8: Boolean;
  function dep_0051F32C: Boolean;
  function dep_0051F36C: Boolean;
end;
TC0051CAB0 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TQ;
  Pad1: array[0..$64-$40-1] of Byte;
  F64: Pointer;
  procedure V0; virtual;
  function V4: Integer; virtual;
  function dep_0051F980: Integer;
  function dep_0051F958(I: Integer): TIt;
  function dep_00520F94: Integer;
  function dep_00520F58(I: Integer): TIt;
  procedure dep_0051D480(N: Integer);
  procedure dep_0051D47C(N: Integer);
end;
TV0052EDF0 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  function sub_0052EDF0: Boolean;
end;
implementation
procedure TIt.V0; begin end;
function TIt.V4: Integer; begin Result := 0; end;
function TIt.V8: Integer; begin Result := 0; end;
procedure TIt.VC; begin end;
procedure TIt.V10; begin end;
function TIt.V14(N: Integer): Boolean; begin Result := False; end;
function TQ.dep_0051F2A8: Boolean; begin Result := False; end;
function TQ.dep_0051F32C: Boolean; begin Result := False; end;
function TQ.dep_0051F36C: Boolean; begin Result := False; end;
procedure TC0051CAB0.V0; begin end;
function TC0051CAB0.V4: Integer; begin Result := 0; end;
function TC0051CAB0.dep_0051F980: Integer; begin Result := 0; end;
function TC0051CAB0.dep_0051F958(I: Integer): TIt; begin Result := nil; end;
function TC0051CAB0.dep_00520F94: Integer; begin Result := 0; end;
function TC0051CAB0.dep_00520F58(I: Integer): TIt; begin Result := nil; end;
procedure TC0051CAB0.dep_0051D480(N: Integer); begin end;
procedure TC0051CAB0.dep_0051D47C(N: Integer); begin end;
function TV0052EDF0.sub_0052EDF0: Boolean;
var Off: Integer; X: TC0051CAB0; I: Integer; It: TIt;
  procedure dep_0052ED64(var A: Integer; P: Pointer); begin if A = 0 then dep_0052ED64(A, P); end;
begin
  Result := False;
  if not (F10 is TC0051CAB0) then begin Result := True; Exit; end;
  X := F10 as TC0051CAB0;
  Off := 0;
  for I := 0 to X.dep_0051F980 - 1 do
  begin
    It := X.dep_0051F958(I);
    Inc(Off, (It.V8 + 4 - 1) and $FFFFFFFC);
    if not It.V14(-Off) then Exit;
  end;
  dep_0052ED64(Off, X.F64);
  X.dep_0051D480(Off);
  Off := X.V4;
  if X.F3C.dep_0051F2A8 or X.F3C.dep_0051F32C or X.F3C.dep_0051F36C then Inc(Off);
  Off := Off * 4;
  for I := 0 to X.dep_00520F94 - 1 do
  begin
    It := X.dep_00520F58(I);
    if not It.V14(Off + 8) then Exit;
    Inc(Off, (It.V8 + 4 - 1) and $FFFFFFFC);
  end;
  X.dep_0051D47C(Off);
  Result := True;
end;
end.
