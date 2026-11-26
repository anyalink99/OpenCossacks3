unit GB0041E37C;
interface
type
TH = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure CastToOle(var Dest: TVarData; const Source: TVarData); virtual;
end;
TVarArrayForEach = procedure(var Dest: TVarData; const Src: TVarData);
procedure dep_00419A70(var V: TVarData);
procedure dep_0041A448(var Dest: TVarData; const Source: TVarData; AVarType: Integer);
procedure dep_0041E2C0(var V: TVarData; const Value: string);
procedure dep_0041E310(var V: TVarData; const Value: TVarData);
procedure dep_0041E374(var Dest: TVarData; const Src: TVarData);
procedure dep_00419C98(var Dest: TVarData; const Src: TVarData; AProc: TVarArrayForEach);
procedure dep_00419F2C(var Dest: TVarData; const Source: TVarData);
function dep_004207C4(const AVarType: TVarType; out H: TH): Boolean;
procedure dep_00419260;
procedure sub_0041E37C(var Dest: TVarData; const Source: TVarData);
implementation
procedure TH.V00; begin end;
procedure TH.V04; begin end;
procedure TH.V08; begin end;
procedure TH.V0C; begin end;
procedure TH.V10; begin end;
procedure TH.V14; begin end;
procedure TH.V18; begin end;
procedure TH.V1C; begin end;
procedure TH.CastToOle(var Dest: TVarData; const Source: TVarData); begin end;
procedure dep_00419A70(var V: TVarData); begin end;
procedure dep_0041A448(var Dest: TVarData; const Source: TVarData; AVarType: Integer); begin end;
procedure dep_0041E2C0(var V: TVarData; const Value: string); begin end;
procedure dep_0041E310(var V: TVarData; const Value: TVarData); begin end;
procedure dep_0041E374(var Dest: TVarData; const Src: TVarData); begin end;
procedure dep_00419C98(var Dest: TVarData; const Src: TVarData; AProc: TVarArrayForEach); begin end;
procedure dep_00419F2C(var Dest: TVarData; const Source: TVarData); begin end;
function dep_004207C4(const AVarType: TVarType; out H: TH): Boolean; begin H := nil; Result := False; end;
procedure dep_00419260; begin end;
procedure sub_0041E37C(var Dest: TVarData; const Source: TVarData);
var
  LHandler: TH;
begin
  if Source.VType = varByRef or varVariant then
    sub_0041E37C(Dest, PVarData(Source.VPointer)^)
  else
  begin
    if (Dest.VType and $BFE8) <> 0 then
      dep_00419A70(Dest);
    case Source.VType of
      varShortInt, varByte, varWord:
        dep_0041A448(Dest, Source, varInteger);
      varLongWord:
        if Source.VLongWord and $80000000 <> 0 then
          dep_0041A448(Dest, Source, varDouble)
        else
          dep_0041A448(Dest, Source, varInteger);
      varInt64:
        if (Source.VInt64 <= High(Integer)) and (Source.VInt64 >= Low(Integer)) then
          dep_0041A448(Dest, Source, varInteger)
        else
          dep_0041A448(Dest, Source, varDouble);
      varString:
        dep_0041E2C0(Dest, String(Source.VString));
      varAny:
        dep_0041E310(Dest, Source);
    else
      if (Source.VType and varArray) <> 0 then
        dep_00419C98(Dest, Source, dep_0041E374)
      else if (Source.VType and varTypeMask) < $10F then
        dep_00419F2C(Dest, Source)
      else if dep_004207C4(Source.VType, LHandler) then
        LHandler.CastToOle(Dest, Source)
      else
        dep_00419260;
    end;
  end;
end;
end.
