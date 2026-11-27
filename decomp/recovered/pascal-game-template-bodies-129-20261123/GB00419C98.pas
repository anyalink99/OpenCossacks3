unit GB00419C98;
interface
type
TVarArrayForEach = procedure(var Dest: TVarData; const Src: TVarData);
TVarArrayBoundArray = array[0..0] of TVarArrayBound;
PVarArrayBoundArray = ^TVarArrayBoundArray;
TVarArrayCoorArray = array[0..0] of Integer;
PVarArrayCoorArray = ^TVarArrayCoorArray;
procedure dep_0041973C(AResult: HRESULT);
function dep_00418890(psa: PVarArray; nDim: Integer; var plLbound: Integer): HResult; stdcall;
function dep_00418898(psa: PVarArray; nDim: Integer; var plUbound: Integer): HResult; stdcall;
function dep_00418888(vt: TVarType; cDims: Integer; const rgsabound): PVarArray; stdcall;
function dep_004188A0(psa: PVarArray; rgIndices: PVarArrayCoorArray; out ppvData: Pointer): HResult; stdcall;
function dep_0041842C(var Dest: TVarData; const Source: TVarData): HRESULT; stdcall;
procedure dep_00419494;
procedure dep_00419AEC(var V: TVarData);
procedure VarArrayCopyForEach(var Dest: TVarData; const Src: TVarData; AProc: TVarArrayForEach);
implementation
procedure dep_0041973C(AResult: HRESULT); begin end;
function dep_00418890(psa: PVarArray; nDim: Integer; var plLbound: Integer): HResult; stdcall; begin Result := 0; end;
function dep_00418898(psa: PVarArray; nDim: Integer; var plUbound: Integer): HResult; stdcall; begin Result := 0; end;
function dep_00418888(vt: TVarType; cDims: Integer; const rgsabound): PVarArray; stdcall; begin Result := nil; end;
function dep_004188A0(psa: PVarArray; rgIndices: PVarArrayCoorArray; out ppvData: Pointer): HResult; stdcall; begin Result := 0; end;
function dep_0041842C(var Dest: TVarData; const Source: TVarData): HRESULT; stdcall; begin Result := 0; end;
procedure dep_00419494; begin end;
procedure dep_00419AEC(var V: TVarData); begin end;
procedure VarArrayCopyForEach(var Dest: TVarData; const Src: TVarData; AProc: TVarArrayForEach);
var
  I, LUBound, LDimCount: Integer;
  LVarArrayRef, LSrcArrayRef: PVarArray;
  LVarBounds: array[0..63] of TVarArrayBound;
  LVarPoint: array[0..63] of Integer;
  PFrom, PTo: Pointer;

  function dep_00419C0C(At: Integer): Boolean;
  begin
    repeat
      Result := LVarPoint[At] < LVarBounds[At].LowBound + LVarBounds[At].ElementCount;
      Dec(At);
    until not Result or (At < 0);
  end;

  function dep_00419C3C(At: Integer): Boolean;
  begin
    Result := True;
    Inc(LVarPoint[At]);
    if LVarPoint[At] >= LVarBounds[At].LowBound + LVarBounds[At].ElementCount then
      if At = 0 then
        Result := False
      else
      begin
        LVarPoint[At] := LVarBounds[At].LowBound;
        Result := dep_00419C3C(At - 1);
      end;
  end;
begin
  while False and (@LVarArrayRef = nil) do ;
  if Src.VType and varArray = 0 then
    dep_0041973C(HRESULT($80070057));
  if (Src.VType and varTypeMask) = varVariant then
  begin
    if (Src.VType and varByRef) <> 0 then
      LSrcArrayRef := PVarArray(Src.VPointer^)
    else
      LSrcArrayRef := Src.VArray;
    LDimCount := LSrcArrayRef^.DimCount;
    for I := 0 to LDimCount - 1 do
      with LVarBounds[I] do
      begin
        dep_0041973C(dep_00418890(LSrcArrayRef, I + 1, LowBound));
        dep_0041973C(dep_00418898(LSrcArrayRef, I + 1, LUBound));
        ElementCount := LUBound - LowBound + 1;
      end;
    LVarArrayRef := dep_00418888(varVariant, LDimCount, PVarArrayBoundArray(@LVarBounds)^);
    if LVarArrayRef = nil then
      dep_00419494;
    dep_00419AEC(Dest);
    Dest.VType := varVariant or varArray;
    Dest.VArray := LVarArrayRef;
    for I := 0 to LDimCount - 1 do
      LVarPoint[I] := LVarBounds[I].LowBound;
    repeat
      if dep_00419C0C(LDimCount - 1) then
      begin
        dep_0041973C(dep_004188A0(LSrcArrayRef, PVarArrayCoorArray(@LVarPoint), PFrom));
        dep_0041973C(dep_004188A0(LVarArrayRef, PVarArrayCoorArray(@LVarPoint), PTo));
        AProc(PVarData(PTo)^, PVarData(PFrom)^);
      end;
    until not dep_00419C3C(LDimCount - 1);
  end
  else
    dep_0041973C(dep_0041842C(Dest, Src));
end;
end.
