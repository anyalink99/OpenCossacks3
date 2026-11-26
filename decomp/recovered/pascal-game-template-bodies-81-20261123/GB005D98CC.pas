unit GB005D98CC;
interface
type
TI = class(TObject) public
  FPad: array[0..$13] of Byte; F18: Byte;
end;
TD0089DD0C = class(TI) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TC0 = class(TObject) public
  F4, F8, FC: Integer;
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
  procedure V4C; virtual;
  procedure dep_0089E0F0(N: Integer);
  procedure dep_0089E030(I: Integer; O: TObject);
  function dep_0089DF30(I: Integer): TI;
end;
TML = class(TObject) public
  FPad: array[0..$2F] of Byte; F34: TObject;
end;
TXHighlightRender = class(TObject) public
  FPad: array[0..$B3] of Byte; FB8: Integer; FBC: TML; FC0: TC0;
  procedure SetMaterialLib(Value: TML);
end;
var dep_0089D1DC: TD0089DD0CC;
function dep_00425DDC(O: TObject): Integer;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TC0.V0; begin end;
procedure TC0.V1; begin end;
procedure TC0.V2; begin end;
procedure TC0.V3; begin end;
procedure TC0.V4; begin end;
procedure TC0.V5; begin end;
procedure TC0.V6; begin end;
procedure TC0.V7; begin end;
procedure TC0.V8; begin end;
procedure TC0.V9; begin end;
procedure TC0.V10; begin end;
procedure TC0.V11; begin end;
procedure TC0.V12; begin end;
procedure TC0.V13; begin end;
procedure TC0.V14; begin end;
procedure TC0.V15; begin end;
procedure TC0.V16; begin end;
procedure TC0.V17; begin end;
procedure TC0.V18; begin end;
procedure TC0.V4C; begin end;
procedure TC0.dep_0089E0F0(N: Integer); begin end;
procedure TC0.dep_0089E030(I: Integer; O: TObject); begin end;
function TC0.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function dep_00425DDC(O: TObject): Integer; begin Result := 0; end;
procedure TXHighlightRender.SetMaterialLib(Value: TML);
var O: TML; I: Integer;
begin
  FB8 := 0;
  FBC := Value;
  FC0.V4C;
  O := FBC;
  if O <> nil then begin
    FC0.dep_0089E0F0(dep_00425DDC(O.F34));
    for I := 0 to FC0.FC - 1 do begin
      FC0.dep_0089E030(I, dep_0089D1DC.dep_0089DD0C);
      FC0.dep_0089DF30(I).F18 := 0;
    end;
  end;
end;
end.
