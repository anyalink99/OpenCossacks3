unit GB00537364;
interface
type
TA = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Boolean;
  function dep_0051F238: Boolean;
  function dep_0051F47C: Boolean;
  function dep_0051F21C: Boolean;
end;
TF38 = class(TObject)
  function dep_00530E4C: TObject;
  function dep_00534C80: Boolean;
  function dep_00530F90(E: TObject): Boolean;
  function dep_00530E14(const V: Variant; X: TObject): TObject;
  function dep_00532D38(O: TA; X: TObject; E: TObject): Boolean;
  function dep_00534CB4: Boolean;
  function dep_00530E8C(E: TObject): Boolean;
end;
TP = class(TObject)
  function dep_00519134(B: Byte): Boolean;
end;
TV00537364 = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TF38;
  F3C: TP;
  procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
  function dep_00538F84(var O: TA): Boolean;
  function dep_00535774: Boolean;
  function sub_00537364: Boolean;
end;
function dep_0051F578: TObject;
implementation
function TA.dep_0051F238: Boolean; begin Result := False; end;
function TA.dep_0051F47C: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TF38.dep_00530E4C: TObject; begin Result := nil; end;
function TF38.dep_00534C80: Boolean; begin Result := False; end;
function TF38.dep_00530F90(E: TObject): Boolean; begin Result := False; end;
function TF38.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function TF38.dep_00532D38(O: TA; X: TObject; E: TObject): Boolean; begin Result := False; end;
function TF38.dep_00534CB4: Boolean; begin Result := False; end;
function TF38.dep_00530E8C(E: TObject): Boolean; begin Result := False; end;
function TP.dep_00519134(B: Byte): Boolean; begin Result := False; end;
procedure TV00537364.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TV00537364.dep_00538F84(var O: TA): Boolean; begin Result := False; end;
function TV00537364.dep_00535774: Boolean; begin Result := False; end;
function dep_0051F578: TObject; begin Result := nil; end;
function TV00537364.sub_00537364: Boolean;
var E: TObject; O: TA; P: TObject;
begin
  Result := False;
  if not F3C.dep_00519134($11) then Exit;
  P := F38.dep_00530E4C;
  if not F38.dep_00534C80 then Exit;
  if not dep_00538F84(O) then Exit;
  if O.dep_0051F238 then
    E := O
  else if O.dep_0051F47C then
  begin
    E := F38.dep_00530E4C;
    if O.dep_0051F21C then
    begin
      if not O.F24 then
        if not F38.dep_00530F90(E) then Exit;
    end
    else if not F38.dep_00532D38(O, F38.dep_00530E14(False, dep_0051F578), E) then Exit;
  end
  else
  begin
    V00('Syntax error: Line: %d, Column: %d: Expression expected', nil, 0);
    Exit;
  end;
  if not F38.dep_00534CB4 then Exit;
  if not F3C.dep_00519134($12) then Exit;
  if not dep_00535774 then Exit;
  if not F38.dep_00530F90(P) then Exit;
  if not F38.dep_00530E8C(E) then Exit;
  if F3C.dep_00519134($13) then
    if not dep_00535774 then Exit;
  if not F38.dep_00530E8C(P) then Exit;
  Result := True;
end;
end.
