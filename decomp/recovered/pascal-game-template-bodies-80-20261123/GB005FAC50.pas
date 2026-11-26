//5FAC50 143 XDScriptEditor.sub_005FAC50 TX.sub_005FAC50
//keep ["TC00443050","TC004644C8","TC00465994"]
unit GB005FAC50;
interface
type
TC00443050 = class(TObject)
  procedure dep_0048BB64(const S: AnsiString);
end;
TC004644C8 = class(TObject) end;
TC00465994 = class(TObject)
  procedure v00; virtual; procedure v01; virtual; procedure v02; virtual; procedure v03; virtual; procedure v04; virtual; procedure v05; virtual; procedure v06; virtual; procedure v07; virtual; procedure v08; virtual; procedure v09; virtual; procedure v0A; virtual; procedure v0B; virtual; procedure v0C; virtual; procedure v0D; virtual; procedure v0E; virtual; procedure v0F; virtual; procedure v10; virtual; procedure v11; virtual; procedure v12; virtual; procedure v13; virtual; procedure v14; virtual; procedure v15; virtual; procedure v16; virtual; procedure v17; virtual; procedure v18; virtual; procedure v19; virtual; procedure v1A; virtual; procedure v1B; virtual; procedure v1C; virtual; procedure v1D; virtual; procedure v1E; virtual; procedure v1F; virtual; procedure v20; virtual; procedure v21; virtual; procedure v22; virtual; procedure v23; virtual; procedure v24; virtual; procedure v25; virtual; procedure v26; virtual; procedure v27; virtual; procedure v28; virtual; procedure v29; virtual; procedure v2A; virtual; procedure v2B; virtual; procedure v2C; virtual; procedure v2D; virtual; procedure v2E; virtual; procedure v2F; virtual; procedure v30; virtual; procedure v31; virtual; procedure v32; virtual;
  procedure vCC(V: Integer); virtual;
end;
TOb = class(TObject)
  Pad0: array[0..$308-$4-1] of Byte;
  F308: TObject;
end;
TX = class(TObject)
  function sub_005FAC50(A, B: Integer; const S: AnsiString; O: TOb): Integer;
end;
function dep_0040CAD0(const S: AnsiString): Integer;
implementation
procedure TC00443050.dep_0048BB64(const S: AnsiString); begin end;
procedure TC00465994.v00; begin end; procedure TC00465994.v01; begin end; procedure TC00465994.v02; begin end; procedure TC00465994.v03; begin end; procedure TC00465994.v04; begin end; procedure TC00465994.v05; begin end; procedure TC00465994.v06; begin end; procedure TC00465994.v07; begin end; procedure TC00465994.v08; begin end; procedure TC00465994.v09; begin end; procedure TC00465994.v0A; begin end; procedure TC00465994.v0B; begin end; procedure TC00465994.v0C; begin end; procedure TC00465994.v0D; begin end; procedure TC00465994.v0E; begin end; procedure TC00465994.v0F; begin end; procedure TC00465994.v10; begin end; procedure TC00465994.v11; begin end; procedure TC00465994.v12; begin end; procedure TC00465994.v13; begin end; procedure TC00465994.v14; begin end; procedure TC00465994.v15; begin end; procedure TC00465994.v16; begin end; procedure TC00465994.v17; begin end; procedure TC00465994.v18; begin end; procedure TC00465994.v19; begin end; procedure TC00465994.v1A; begin end; procedure TC00465994.v1B; begin end; procedure TC00465994.v1C; begin end; procedure TC00465994.v1D; begin end; procedure TC00465994.v1E; begin end; procedure TC00465994.v1F; begin end; procedure TC00465994.v20; begin end; procedure TC00465994.v21; begin end; procedure TC00465994.v22; begin end; procedure TC00465994.v23; begin end; procedure TC00465994.v24; begin end; procedure TC00465994.v25; begin end; procedure TC00465994.v26; begin end; procedure TC00465994.v27; begin end; procedure TC00465994.v28; begin end; procedure TC00465994.v29; begin end; procedure TC00465994.v2A; begin end; procedure TC00465994.v2B; begin end; procedure TC00465994.v2C; begin end; procedure TC00465994.v2D; begin end; procedure TC00465994.v2E; begin end; procedure TC00465994.v2F; begin end; procedure TC00465994.v30; begin end; procedure TC00465994.v31; begin end; procedure TC00465994.v32; begin end;
procedure TC00465994.vCC(V: Integer); begin end;
function dep_0040CAD0(const S: AnsiString): Integer; begin Result := 0; end;
function TX.sub_005FAC50(A, B: Integer; const S: AnsiString; O: TOb): Integer;
var T: TObject;
begin
  Result := Result; Result := Result; Result := Result; Result := Result; Result := Result;
  Result := Result; Result := Result; Result := Result; Result := Result; Result := Result;
  Result := Result; Result := Result; Result := Result; Result := Result; Result := Result;
  Result := Result; Result := Result; Result := Result; Result := Result; Result := Result;
  T := O.F308;
  if (T <> nil) and (T is TC00443050) then
    TC00443050(T).dep_0048BB64(S)
  else
  begin
    T := O.F308;
    if (T <> nil) and (T is TC004644C8) then
      TC00443050(T).dep_0048BB64(S)
    else
    begin
      T := O.F308;
      if (T <> nil) and (T is TC00465994) then
        TC00465994(T).vCC(dep_0040CAD0(S));
    end;
  end;
end;
end.
