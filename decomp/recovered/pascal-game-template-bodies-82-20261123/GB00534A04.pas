unit GB00534A04;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TM = class(TObject)
  F4: Integer;
  F8: TL;
end;
TQ = class(TObject)
  function dep_0052B00C(P: TObject; B: Boolean): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$20-$14-1] of Byte;
  F20: TQ;
  F24: Integer;
  F28: Integer;
  procedure V0(const S: AnsiString; A: Pointer; B: Integer); virtual; abstract;
  function dep_0052F5A8: Boolean;
  function dep_0052F588: TM;
  function dep_0052F560: TObject;
  function sub_00534A04: Integer;
end;
implementation
function TQ.dep_0052B00C(P: TObject; B: Boolean): Integer; begin Result := 0; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F588: TM; begin Result := nil; end;
function TX.dep_0052F560: TObject; begin Result := nil; end;
function TX.sub_00534A04: Integer;
begin
  Result := 0;
  Result := Result; Result := Result;
  if dep_0052F5A8 then begin
    if dep_0052F588.F8.FC > 0 then
      V0('Internal error: Line: %d, Column: %d: Can''t exit', nil, 0)
    else begin
      F28 := 0;
      Result := F20.dep_0052B00C(dep_0052F560, F10 and $40 <> 0);
    end;
  end;
end;
end.
