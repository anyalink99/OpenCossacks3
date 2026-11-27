unit GB004188D4;
interface
procedure sub_004188D4;
var
  dep_008FFC60: Pointer;
  dep_008FFC64: Pointer;
  dep_008FFC68: Pointer;
  dep_008FFC6C: Pointer;
  dep_008FFC70: Pointer;
  dep_008FFC74: Pointer;
  dep_008FFC78: Pointer;
  dep_008FFC7C: Pointer;
  dep_008FFC80: Pointer;
  dep_008FFC84: Pointer;
  dep_008FFC88: Pointer;
  dep_008FFC8C: Pointer;
  dep_008FFC90: Pointer;
  dep_008FFC94: Pointer;
  dep_008FFC98: Pointer;
  dep_008FFC9C: Pointer;
  dep_008FFCA0: Pointer;
  dep_008FFCA4: Pointer;
  dep_008FFCA8: Pointer;
  dep_008FFCAC: Pointer;
  dep_008FFCB0: Pointer;
  dep_008FFCB4: Pointer;
implementation
const oleaut = 'oleaut32.dll';
function dep_004082B4(lpModuleName: PChar): LongWord; stdcall; begin Result := 0; end;
function dep_004082BC(H: LongWord; P: PChar): Pointer; stdcall; begin Result := nil; end;
procedure dep_00418444; begin end;
procedure dep_00418474; begin end;
procedure dep_00418480; begin end;
procedure dep_0041848C; begin end;
procedure dep_00418498; begin end;
procedure dep_00418504; begin end;
procedure dep_00418570; begin end;
procedure dep_004185DC; begin end;
procedure dep_00418648; begin end;
procedure dep_004186B4; begin end;
procedure dep_00418734; begin end;
procedure dep_004187A4; begin end;
procedure dep_00418814; begin end;
procedure sub_004188D4;
var
  LHandle: LongWord;

  function dep_004188A8(const AName: PChar; ADefault: Pointer): Pointer;
  begin
    Result := ADefault;
    if LHandle <> 0 then
    begin
      Result := dep_004082BC(LHandle, AName);
      if not Assigned(Result) then
        Result := ADefault;
    end;
  end;

begin
  LHandle := dep_004082B4(oleaut);
  dep_008FFC60 := dep_004188A8('VariantChangeTypeEx', @dep_00418444);
  dep_008FFC64 := dep_004188A8('VarNeg', @dep_00418474);
  dep_008FFC68 := dep_004188A8('VarNot', @dep_00418474);
  dep_008FFC6C := dep_004188A8('VarAdd', @dep_00418480);
  dep_008FFC70 := dep_004188A8('VarSub', @dep_00418480);
  dep_008FFC74 := dep_004188A8('VarMul', @dep_00418480);
  dep_008FFC78 := dep_004188A8('VarDiv', @dep_00418480);
  dep_008FFC7C := dep_004188A8('VarIdiv', @dep_00418480);
  dep_008FFC80 := dep_004188A8('VarMod', @dep_00418480);
  dep_008FFC84 := dep_004188A8('VarAnd', @dep_00418480);
  dep_008FFC88 := dep_004188A8('VarOr', @dep_00418480);
  dep_008FFC8C := dep_004188A8('VarXor', @dep_00418480);
  dep_008FFC90 := dep_004188A8('VarCmp', @dep_0041848C);
  dep_008FFC94 := dep_004188A8('VarI4FromStr', @dep_00418498);
  dep_008FFC98 := dep_004188A8('VarR4FromStr', @dep_00418504);
  dep_008FFC9C := dep_004188A8('VarR8FromStr', @dep_00418570);
  dep_008FFCA0 := dep_004188A8('VarDateFromStr', @dep_004185DC);
  dep_008FFCA4 := dep_004188A8('VarCyFromStr', @dep_00418648);
  dep_008FFCA8 := dep_004188A8('VarBoolFromStr', @dep_004186B4);
  dep_008FFCAC := dep_004188A8('VarBstrFromCy', @dep_00418734);
  dep_008FFCB0 := dep_004188A8('VarBstrFromDate', @dep_004187A4);
  dep_008FFCB4 := dep_004188A8('VarBstrFromBool', @dep_00418814);
end;
end.
