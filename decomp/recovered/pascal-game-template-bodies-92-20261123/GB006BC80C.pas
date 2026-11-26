unit GB006BC80C;
interface
type
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
end;
TV = class(TObject)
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
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  function V44(K: Integer): Boolean; virtual;
  procedure V48(X: TX); virtual;
end;
TZ = class(TObject)
  function dep_008351CC: TV;
end;
TE = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00834E0C(J: Integer): TE;
end;
TG = class(TObject)
  F4: Integer;
  F8: TL;
end;
TS = class(TObject)
  function dep_00514D0C(K: Integer): TX;
end;
TS2 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TS;
end;
TM = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TS2;
  function dep_008364A4: Integer;
  function dep_00836280(I: Integer): TG;
end;
TW = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: TZ;
  function dep_007102A4: TM;
end;
TApp = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TW;
end;
function dep_00705944: TApp;
function sub_006BC80C: Boolean;
implementation
procedure TV.V00; begin end;
procedure TV.V04; begin end;
procedure TV.V08; begin end;
procedure TV.V0C; begin end;
procedure TV.V10; begin end;
procedure TV.V14; begin end;
procedure TV.V18; begin end;
procedure TV.V1C; begin end;
procedure TV.V20; begin end;
procedure TV.V24; begin end;
procedure TV.V28; begin end;
procedure TV.V2C; begin end;
procedure TV.V30; begin end;
procedure TV.V34; begin end;
procedure TV.V38; begin end;
procedure TV.V3C; begin end;
procedure TV.V40; begin end;
function TV.V44(K: Integer): Boolean; begin Result := False; end;
procedure TV.V48(X: TX); begin end;
function TZ.dep_008351CC: TV; begin Result := nil; end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00834E0C(J: Integer): TE; begin Result := nil; end;
function TS.dep_00514D0C(K: Integer): TX; begin Result := nil; end;
function TM.dep_008364A4: Integer; begin Result := 0; end;
function TM.dep_00836280(I: Integer): TG; begin Result := nil; end;
function TW.dep_007102A4: TM; begin Result := nil; end;
function dep_00705944: TApp; begin Result := nil; end;
function sub_006BC80C: Boolean;
var I: Integer; G: TG; X: TX; J: Integer;
begin
  if dep_00705944.F4C.F88.dep_008351CC <> nil then
    for I := dep_00705944.F4C.dep_007102A4.dep_008364A4 - 1 downto 0 do
    begin
      G := dep_00705944.F4C.dep_007102A4.dep_00836280(I);
      for J := G.F8.dep_00425DDC - 1 downto 0 do
      begin
        X := dep_00705944.F4C.dep_007102A4.F10.F30.dep_00514D0C(G.F8.dep_00834E0C(J).F10);
        X := X;
        if X <> nil then
          if not dep_00705944.F4C.F88.dep_008351CC.V44(X.F14) then
            dep_00705944.F4C.F88.dep_008351CC.V48(X);
      end;
    end;
  Result := True;
end;
end.
