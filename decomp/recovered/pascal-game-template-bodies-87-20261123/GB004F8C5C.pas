unit GB004F8C5C;
interface
type
TS = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3: Integer; virtual;
end;
TA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9(S: TS); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TA;
  F10: TA;
  Pad1: array[0..$1C-$14-1] of Byte;
  F1C: TA;
  procedure dep_0089D86C(S: TS);
  procedure dep_0089D870(N: Integer);
  procedure M(S: TS);
end;
implementation
procedure TS.V0; begin end; procedure TS.V1; begin end; procedure TS.V2; begin end;
function TS.V3: Integer; begin Result := 0; end;
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.V2; begin end;
procedure TA.V3; begin end;
procedure TA.V4; begin end;
procedure TA.V5; begin end;
procedure TA.V6; begin end;
procedure TA.V7; begin end;
procedure TA.V8; begin end;
procedure TA.V9(S: TS); begin end;
procedure TX.dep_0089D86C(S: TS); begin end;
procedure TX.dep_0089D870(N: Integer); begin end;
procedure TX.M(S: TS);
var N: Integer;
begin
  dep_0089D86C(S);
  N := S.V3;
  if (N = 0) or (N = 1) then begin
    FC.V9(S);
    F10.V9(S);
    if N = 1 then F1C.V9(S);
  end else dep_0089D870(N);
end;
end.
