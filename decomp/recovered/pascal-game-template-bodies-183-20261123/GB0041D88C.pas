unit GB0041D88C;
interface
var
  dep_008F2FC4: Boolean;
  dep_008F2FC8: string;
function dep_0040C758(Value: Integer): string;
function dep_0040C928(Value: Int64): string;
function dep_0040EA70(Value: Extended): string;
function dep_0041CE84(const V: Currency): WideString;
function dep_0041CEBC(const V: TDateTime): WideString;
function dep_0041CEF4(const V: WordBool): WideString;
procedure dep_004192B4(const ASourceType, ADestType: TVarType);
function dep_0041D6A8(const V: TVarData): WideString;
function dep_0041D760(const V: TVarData): WideString;
function dep_0041D7C4(const V: TVarData; out AValue: WideString): Boolean;
procedure _VarToWStr(var S: WideString; const V: TVarData);
implementation
function dep_0040C758(Value: Integer): string; begin end;
function dep_0040C928(Value: Int64): string; begin end;
function dep_0040EA70(Value: Extended): string; begin end;
function dep_0041CE84(const V: Currency): WideString; begin end;
function dep_0041CEBC(const V: TDateTime): WideString; begin end;
function dep_0041CEF4(const V: WordBool): WideString; begin end;
procedure dep_004192B4(const ASourceType, ADestType: TVarType); begin end;
function dep_0041D6A8(const V: TVarData): WideString; begin end;
function dep_0041D760(const V: TVarData): WideString; begin end;
function dep_0041D7C4(const V: TVarData; out AValue: WideString): Boolean; begin Result := False; end;
procedure _VarToWStr(var S: WideString; const V: TVarData);
begin
  case V.VType of
    varEmpty:    S := '';
    varNull:
      begin
        if dep_008F2FC4 then
          dep_004192B4(varNull, varOleStr);
        S := dep_008F2FC8;
      end;
    varSmallInt: S := dep_0040C758(V.VSmallInt);
    varInteger:  S := dep_0040C758(V.VInteger);
    varSingle:   S := dep_0040EA70(V.VSingle);
    varDouble:   S := dep_0040EA70(V.VDouble);
    varCurrency: S := dep_0041CE84(V.VCurrency);
    varDate:     S := dep_0041CEBC(V.VDate);
    varOleStr:   S := Copy(WideString(Pointer(V.VOleStr)), 1, MaxInt);
    varBoolean:  S := dep_0041CEF4(V.VBoolean);
    varShortInt: S := dep_0040C758(V.VShortInt);
    varByte:     S := dep_0040C758(V.VByte);
    varWord:     S := dep_0040C758(V.VWord);
    varLongWord: S := dep_0040C928(V.VLongWord);
    varInt64:    S := dep_0040C928(V.VInt64);

    varVariant:  _VarToWStr(S, PVarData(V.VPointer)^);

    varDispatch,
    varUnknown:  S := dep_0041D6A8(V);
  else
    case V.VType of
      varString: S := string(V.VString);
      varAny:    S := dep_0041D760(V);
    else
      if V.VType and varByRef <> 0 then
        case V.VType and not varByRef of
          varSmallInt: S := dep_0040C758(PSmallInt(V.VPointer)^);
          varInteger:  S := dep_0040C758(PInteger(V.VPointer)^);
          varSingle:   S := dep_0040EA70(PSingle(V.VPointer)^);
          varDouble:   S := dep_0040EA70(PDouble(V.VPointer)^);
          varCurrency: S := dep_0041CE84(PCurrency(V.VPointer)^);
          varDate:     S := dep_0041CEBC(PDate(V.VPointer)^);
          varOleStr:   S := PWideChar(V.VPointer^);
          varBoolean:  S := dep_0041CEF4(PWordBool(V.VPointer)^);
          varShortInt: S := dep_0040C758(PShortInt(V.VPointer)^);
          varByte:     S := dep_0040C758(PByte(V.VPointer)^);
          varWord:     S := dep_0040C758(PWord(V.VPointer)^);
          varLongWord: S := dep_0040C928(PLongWord(V.VPointer)^);
          varInt64:    S := dep_0040C928(PInt64(V.VPointer)^);

          varVariant:  _VarToWStr(S, PVarData(V.VPointer)^);
        else
          S := dep_0041D6A8(V);
        end
      else
        if not dep_0041D7C4(V, S) then
          S := dep_0041D6A8(V);
    end;
  end;
end;
end.
