{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB00419C98_VRV2;
interface
const
  VAR_INVALIDARG    = HRESULT($80070057); // = Windows.E_INVALIDARG
type
  TVarArrayForEach = procedure(var Dest: TVarData; const Src: TVarData);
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

  // this support function handles bounds checking
  function InBounds(At: Integer): Boolean;
  begin
    repeat
      Result := LVarPoint[At] < LVarBounds[At].LowBound + LVarBounds[At].ElementCount;
      Dec(At);
    until not Result or (At < 0);
  end;

  // this support function handles the coordinate navigation dealing with
  //   bounds wrapping and the like
  function Increment(At: Integer): Boolean;
  begin
    Result := True;
    Inc(LVarPoint[At]);
    if LVarPoint[At] >= LVarBounds[At].LowBound + LVarBounds[At].ElementCount then
      if At = 0 then
        Result := False
      else
      begin
        LVarPoint[At] := LVarBounds[At].LowBound;
        Result := Increment(At - 1);
      end;
  end;
begin
  // sanity test
  if Src.VType and varArray = 0 then
    dep_0041973C(VAR_INVALIDARG);

  // if the array contains variants then we need to handle the copy ourself
  if (Src.VType and varTypeMask) = varVariant then
  begin

    // where is the array reference
    if (Src.VType and varByRef) <> 0 then
      LSrcArrayRef := PVarArray(Src.VPointer^)
    else
      LSrcArrayRef := Src.VArray;

    // figure our bounds
    LDimCount := LSrcArrayRef^.DimCount;
    for I := 0 to LDimCount - 1 do
      with LVarBounds[I] do
      begin
        dep_0041973C(dep_00418890(LSrcArrayRef, I + 1, LowBound));
        dep_0041973C(dep_00418898(LSrcArrayRef, I + 1, LUBound));
        ElementCount := LUBound - LowBound + 1;
      end;

    // create a destination array
    LVarArrayRef := dep_00418888(varVariant, LDimCount, PVarArrayBoundArray(@LVarBounds)^);
    if LVarArrayRef = nil then
      dep_00419494;

    // set up the destination variant
    dep_00419AEC(Dest);
    Dest.VType := varVariant or varArray;
    Dest.VArray := LVarArrayRef;

    // initialize the coordinates
    for I := 0 to LDimCount - 1 do
      LVarPoint[I] := LVarBounds[I].LowBound;

    // find the variant at the current coordinate
    repeat
      if InBounds(LDimCount - 1) then
      begin
        dep_0041973C(dep_004188A0(LSrcArrayRef, PVarArrayCoorArray(@LVarPoint), PFrom));
        dep_0041973C(dep_004188A0(LVarArrayRef, PVarArrayCoorArray(@LVarPoint), PTo));

        // call the proc
        AProc(PVarData(PTo)^, PVarData(PFrom)^);
      end;
    until not Increment(LDimCount - 1);
  end

  // array of something other than a variant, just copy it
  else
    dep_0041973C(dep_0041842C(Dest, Src));
end;
end.
