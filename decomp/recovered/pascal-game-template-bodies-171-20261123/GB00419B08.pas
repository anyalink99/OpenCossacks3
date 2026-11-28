unit GB00419B08;
interface
type
  PCallDesc = Pointer;
  TCV = class(TObject)
    procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
    procedure DispInvoke(Dest: PVarData; const Source: TVarData; CallDesc: PCallDesc; Params: Pointer); virtual;
  end;
  TVarDispProc = procedure (Dest: PVariant; const Source: Variant; CallDesc: PCallDesc; Params: Pointer); cdecl;
var
  dep_008FFCCC: TVarDispProc;
procedure dep_0041841C(var V: TVarData); stdcall;
function dep_004207C4(const AVarType: TVarType; out H: TCV): Boolean;
procedure dep_00419350;
procedure dep_00419F2C(var Dest: TVarData; const Source: TVarData);
procedure dep_00419AEC(var V: TVarData);
procedure sub_00419B08(Dest: PVarData; const Source: TVarData; CallDesc: PCallDesc; Params: Pointer); cdecl;
implementation
procedure TCV.V0; begin end; procedure TCV.V1; begin end; procedure TCV.V2; begin end; procedure TCV.V3; begin end;
procedure TCV.DispInvoke(Dest: PVarData; const Source: TVarData; CallDesc: PCallDesc; Params: Pointer); begin end;
procedure dep_0041841C(var V: TVarData); stdcall; begin end;
function dep_004207C4(const AVarType: TVarType; out H: TCV): Boolean; begin Result := False; end;
procedure dep_00419350; begin end;
procedure dep_00419F2C(var Dest: TVarData; const Source: TVarData); begin end;
procedure dep_00419AEC(var V: TVarData); begin end;
procedure sub_00419B08(Dest: PVarData; const Source: TVarData; CallDesc: PCallDesc; Params: Pointer); cdecl;
var
  LHandler: TCV;
  LDest: TVarData;
  LDestPtr: PVarData;
begin
  if Source.VType = varByRef or varVariant then
    sub_00419B08(Dest, PVarData(Source.VPointer)^, CallDesc, Params)
  else
  begin
    if Dest = nil then
      LDestPtr := nil
    else
    begin
      dep_0041841C(LDest);
      LDestPtr := @LDest;
    end;
    try
      case Source.VType of
        varDispatch,
        varDispatch + varByRef,
        varUnknown,
        varUnknown + varByRef,
        varAny:
          if Assigned(dep_008FFCCC) then
            dep_008FFCCC(PVariant(LDestPtr), Variant(Source), CallDesc, @Params);
      else
        if dep_004207C4(Source.VType, LHandler) then
          LHandler.DispInvoke(LDestPtr, Source, CallDesc, @Params)
        else
          dep_00419350;
      end;
    finally
      if LDestPtr <> nil then
      begin
        dep_00419F2C(Dest^, LDestPtr^);
        dep_00419AEC(LDest);
      end;
    end;
  end;
end;
end.
