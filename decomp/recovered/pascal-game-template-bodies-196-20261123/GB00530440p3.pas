unit GB00530440p3;
interface
type
TW = class(TObject)
  F4: Integer;
  F8: TW;
  FC: Integer;
end;
TG = class(TObject)
  function dep_0052E79C(O: TObject): TObject;
end;
TX0 = class(TObject)
  procedure V0(const S: AnsiString; A, B: Integer); virtual;
end;
TX = class(TX0)
  Pad0: array[0..$18-5] of Byte;
  F18: TG;
  F1C: TObject;
  F20: TObject;
  procedure V0(const S: AnsiString; A, B: Integer); override;
  function dep_0052F560: TObject;
  function dep_0052F588: TW;
  function dep_00534A04: Boolean;
  function dep_00534CB4: Boolean;
  function sub_00530440: Boolean;
end;
implementation
procedure TX0.V0(const S: AnsiString; A, B: Integer); begin end;
procedure TX.V0(const S: AnsiString; A, B: Integer); begin end;
function TG.dep_0052E79C(O: TObject): TObject; begin Result := nil; end;
function TX.dep_0052F560: TObject; begin Result := nil; end;
function TX.dep_0052F588: TW; begin Result := nil; end;
function TX.dep_00534A04: Boolean; begin Result := False; end;
function TX.dep_00534CB4: Boolean; begin Result := False; end;
function TX.sub_00530440: Boolean;
begin
  Result := False;
  if dep_0052F560 <> nil then
    if dep_0052F588.F8.FC > 0 then
      V0('Internal error: Line: %d, Column: %d: Unknown error category', 0, 0)
    else if dep_00534A04 then if dep_00534CB4 then begin
      repeat repeat
      F1C := F18.dep_0052E79C(dep_0052F560);
      if F1C <> nil then begin
        F20 := F1C;
        Result := True;
      end;
      until True; until True;
    end;
end;
end.
