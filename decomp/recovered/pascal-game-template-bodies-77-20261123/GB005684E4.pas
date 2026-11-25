unit GB005684E4;
interface
type
TA = class(TObject)
  procedure dep_0089E0F0(N: Integer);
  procedure dep_0089E030(I: Integer; P: Pointer);
end;
TC = class(TObject)
  Pad: array[0..$1B8-4-1] of Byte;
  F1B8: Integer; F1BC: TA;
end;
TE = class(TObject)
  F4: Integer; F8: Integer; FC: TC;
end;
TT = class(TObject)
  F4: Integer; F8: Integer; FC: Pointer;
end;
T2C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TX = class(TObject)
  Pad: array[0..$2C-4-1] of Byte;
  F2C: T2C;
  function dep_00425DDC: Integer;
  function dep_00567E34(I: Integer): TE;
  function dep_005685D0(E: TE; J: Integer): TT;
  procedure sub_005684E4;
end;
implementation
procedure TA.dep_0089E0F0(N: Integer); begin end;
procedure TA.dep_0089E030(I: Integer; P: Pointer); begin end;
procedure T2C.V0; begin end;
procedure T2C.V1; begin end;
procedure T2C.V2; begin end;
procedure T2C.V3; begin end;
procedure T2C.V4; begin end;
function T2C.V5: Integer; begin Result := 0; end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00567E34(I: Integer): TE; begin Result := nil; end;
function TX.dep_005685D0(E: TE; J: Integer): TT; begin Result := nil; end;
procedure TX.sub_005684E4;
var I, J: Integer; E: TE; T: TT;
begin
  for I := 0 to dep_00425DDC - 1 do
  begin
    E := dep_00567E34(I);
    E.FC.F1BC.dep_0089E0F0(F2C.V5);
    J := E.FC.F1B8;
    if (J < 0) or (J >= F2C.V5) then
      for J := 0 to F2C.V5 - 1 do
        E.FC.F1BC.dep_0089E030(J, nil)
    else
      for J := 0 to F2C.V5 - 1 do
      begin
        T := dep_005685D0(E, J);
        if T <> nil then
          E.FC.F1BC.dep_0089E030(J, T.FC)
        else
          E.FC.F1BC.dep_0089E030(J, nil);
      end;
  end;
end;
end.
