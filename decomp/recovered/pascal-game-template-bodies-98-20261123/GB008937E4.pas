unit GB008937E4;
interface
type TW = class(TObject)
  function dep_004C3188: Boolean;
  procedure dep_008911AC;
end;
TQ = class(TObject)
  F4: TW;
  Pad0: array[0..$14-9] of Byte;
  F14: Boolean;
  function dep_00892978: Integer;
  function dep_00893154: Boolean;
end;
TL = class(TObject)
  function dep_0089E150(P: TQ): Integer;
end;
TS = class(TObject)
  function dep_004A1708: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  F18: TS;
  Pad1: array[0..$24-$1C-1] of Byte;
  F24: TL;
  procedure dep_00893538;
  procedure dep_00893DC4(S: TS);
  function sub_008937E4(P: TQ): Integer;
end;

implementation
function TW.dep_004C3188: Boolean; begin Result := False; end;
procedure TW.dep_008911AC; begin end;
function TQ.dep_00892978: Integer; begin Result := 0; end;
function TQ.dep_00893154: Boolean; begin Result := False; end;
function TL.dep_0089E150(P: TQ): Integer; begin Result := 0; end;
function TS.dep_004A1708: Boolean; begin Result := False; end;
procedure TX.dep_00893538; begin end;
procedure TX.dep_00893DC4(S: TS); begin end;
function TX.sub_008937E4(P: TQ): Integer;
begin
  try
    dep_00893538;
    Result := -1;
    if P <> nil then
    begin
      if not P.F14 then Dec(F14, P.dep_00892978);
      if P.dep_00893154 and P.F4.dep_004C3188 then P.F4.dep_008911AC;
      Result := F24.dep_0089E150(P);
      if F18.dep_004A1708 then dep_00893DC4(F18);
    end;
  except
  end;
end;
end.
