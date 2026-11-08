unit ProjectOptions66;
interface
function SetProjectOptionAsString(const Name, Value: AnsiString): Boolean; stdcall;
function GetProjectOptionAsString(const Name: AnsiString): AnsiString; stdcall;
function SetProjectOptionAsFloat(const Name: AnsiString; const Value: Single): Boolean; stdcall;
function GetProjectOptionAsInteger(const Name: AnsiString): Integer; stdcall;
function GetProjectOptionAsBoolean(const Name: AnsiString): Boolean; stdcall;
function GetProjectOptionAsFloat(const Name: AnsiString): Single; stdcall;
implementation
uses OptionsNative66;
function SetProjectOptionAsString(const Name, Value: AnsiString): Boolean; stdcall;
var NewDDS: TDDS; NewFilter: TFilter;
begin
Result := False;
if SameText(Name,'ShaderType') then begin Runtime.World.Project.Shadows.Shader.SetMode(ParseShader(Value)) end
else if SameText(Name,'HDRType') then begin Runtime.World.Project.SetHDR(ParseHDR(Value)) end
else if SameText(Name,'DOFEnable') then begin Runtime.World.Project.DOF := ParseBool(Value,True) end
else if SameText(Name,'SSAOEnable') then begin Runtime.World.Project.SSAO := ParseBool(Value,True) end
else if SameText(Name,'FXAAEnable') then begin Runtime.World.Project.FXAA := ParseBool(Value,True) end
else if SameText(Name,'AntiAliasing') then begin Runtime.World.SetAA(TAA(NameIndex(AANames,Value,Ord(Runtime.World.GetAA)))) end
else if SameText(Name,'VSyncMode') then begin Runtime.World.RenderContext.SetVSync(TVSync(NameIndex(VSyncNames,Value,Ord(Runtime.World.RenderContext.GetVSync)))) end
else if SameText(Name,'WaterReflection') then begin Runtime.World.Water.Settings.SetMode(TWaterMode(NameIndex(WaterNames,Value,Ord(Runtime.World.Water.Settings.Mode)))); Runtime.World.Project.Terrain.Cover.WaterReflectionDirty := True end
else if SameText(Name,'TextureFilteringQuality') then begin NewFilter := TFilter(NameIndex(FilterNames,Value,Ord(Runtime.World.RenderContext.GetFilter))); if Runtime.World.RenderContext.GetFilter <> NewFilter then begin Runtime.World.RenderContext.SetFilter(NewFilter); Runtime.World.Libraries.Reload(True) end end
else if SameText(Name,'DDSDetailLevel') then begin NewDDS := TDDS(ParseInteger(Value,Ord(GetDDS))); if GetDDS <> NewDDS then begin SetDDS(NewDDS); Runtime.World.Libraries.Reload(True) end end
else if SameText(Name,'ShadowMapEnabled') then begin Runtime.World.Project.SetShadowMapEnabled(ParseBool(Value,True)) end
else if SameText(Name,'ShadowMap') then begin Runtime.World.Project.Shadows.SetWidth(ParseInteger(Value,1024)); Runtime.World.Project.Shadows.SetHeight(ParseInteger(Value,1024)) end
else if SameText(Name,'HorizonRenderEnabled') then begin Runtime.World.Project.Horizon.Enabled := ParseBool(Value,True); if Runtime.World.Project.Horizon.Enabled then Runtime.World.Project.Horizon.Rebuild end
else if SameText(Name,'TerrainBordersEnabled') then begin Runtime.World.Project.Borders.SetEnabled(ParseBool(Value,True)) end
else if SameText(Name,'TerrainBordersVisible') then begin Runtime.World.Project.Borders.SetVisible(ParseBool(Value,True)) end
else if SameText(Name,'PFX') then begin Runtime.World.Libraries.Pfx.Enabled := ParseBool(Value,True) end
else if SameText(Name,'CoverEnabled') then begin Runtime.World.Project.Terrain.Cover.Enabled := ParseBool(Value,True) end
else if SameText(Name,'CoverPPLEnabled') then begin Runtime.World.Project.Terrain.Cover.PPL := ParseBool(Value,True) end
else if SameText(Name,'SelfShadowingTerrain') then begin Runtime.World.Project.Terrain.Cover.SelfShadowing := ParseBool(Value,False) end
else if SameText(Name,'svgMusic') then begin if Runtime.World.Sound.Active <> nil then Runtime.World.Sound.Active.SetMusic(ParseVolume(Value,0)) end
else if SameText(Name,'svgAmbient') then begin if Runtime.World.Sound.Active <> nil then Runtime.World.Sound.Active.SetAmbient(ParseVolume(Value,0)) end
else if SameText(Name,'svgSFX') then begin if Runtime.World.Sound.Active <> nil then Runtime.World.Sound.Active.SetSFX(ParseVolume(Value,0)) end
else if SameText(Name,'svgVoice') then begin if Runtime.World.Sound.Active <> nil then Runtime.World.Sound.Active.SetVoice(ParseVolume(Value,0)) end
else if SameText(Name,'svgInterface') then begin if Runtime.World.Sound.Active <> nil then Runtime.World.Sound.Active.SetInterface(ParseVolume(Value,0)) end
else if SameText(Name,'Sound.Master') then begin if Runtime.World.Sound.Active <> nil then Runtime.World.Sound.Active.SetMaster(ParseVolume(Value,0)) end
else if SameText(Name,'qual.tiles') then begin Result := not SameText(Runtime.World.Libraries.Tiles,Value); Runtime.World.Libraries.SetTiles(Value) end
else if SameText(Name,'qual.declas') then begin Result := not SameText(Runtime.World.Libraries.Decals,Value); Runtime.World.Libraries.SetDecals(Value) end
else if SameText(Name,'qual.materials') then begin Result := not SameText(Runtime.World.Libraries.Materials,Value); Runtime.World.Libraries.SetMaterials(Value) end
else if SameText(Name,'qual.geometry') then begin Result := not SameText(Runtime.World.Libraries.Geometry,Value); Runtime.World.Libraries.SetGeometry(Value) end
else if SameText(Name,'qual.grass') then begin Result := not SameText(Runtime.World.Libraries.Grass,Value); Runtime.World.Libraries.SetGrass(Value) end
else if SameText(Name,'UseMultithreadedMode') then begin Runtime.World.SetMultithreaded(ParseBool(Value,True)) end
; end;
function GetProjectOptionAsString(const Name: AnsiString): AnsiString; stdcall;
begin
Result := ''; 
if SameText(Name,'ShaderType') then begin Result := ShaderText(Runtime.World.Project.Shadows.Shader.Mode) end
else if SameText(Name,'HorizonRenderEnabled') then begin Result := BoolText(Runtime.World.Project.Horizon.Enabled,False) end
else if SameText(Name,'TerrainBordersEnabled') then begin Result := BoolText(Runtime.World.Project.Borders.Enabled,False) end
else if SameText(Name,'TerrainBordersVisible') then begin Result := BoolText(Runtime.World.Project.Borders.Visible,False) end
else if SameText(Name,'HDRType') then begin Result := HDRText(Runtime.World.Project.HDR) end
else if SameText(Name,'DOFEnable') then begin Result := BoolText(Runtime.World.Project.DOF,False) end
else if SameText(Name,'SSAOEnable') then begin Result := BoolText(Runtime.World.Project.SSAO,False) end
else if SameText(Name,'FXAAEnable') then begin Result := BoolText(Runtime.World.Project.FXAA,False) end
else if SameText(Name,'AntiAliasing') then begin Result := AANames[Ord(Runtime.World.GetAA)] end
else if SameText(Name,'VSyncMode') then begin Result := VSyncNames[Ord(Runtime.World.RenderContext.GetVSync)] end
else if SameText(Name,'WaterReflection') then begin Result := WaterNames[Ord(Runtime.World.Water.Settings.Mode)] end
else if SameText(Name,'TextureFilteringQuality') then begin Result := FilterNames[Ord(Runtime.World.RenderContext.GetFilter)] end
else if SameText(Name,'DDSDetailLevel') then begin Result := IntegerText(Ord(GetDDS)) end
else if SameText(Name,'ShadowMapEnabled') then begin Result := BoolText(Runtime.World.Project.ShadowMapEnabled,False) end
else if SameText(Name,'ShadowMap') then begin Result := IntegerText(Runtime.World.Project.Shadows.Width) end
else if SameText(Name,'PFX') then begin Result := BoolText(Runtime.World.Libraries.Pfx.Enabled,False) end
else if SameText(Name,'CoverEnabled') then begin Result := BoolText(Runtime.World.Project.Terrain.Cover.Enabled,False) end
else if SameText(Name,'CoverPPLEnabled') then begin Result := BoolText(Runtime.World.Project.Terrain.Cover.PPL,False) end
else if SameText(Name,'SelfShadowingTerrain') then begin Result := BoolText(Runtime.World.Project.Terrain.Cover.SelfShadowing,False) end
else if SameText(Name,'svgMusic') then begin if Runtime.World.Sound.Active <> nil then Result := VolumeText(Runtime.World.Sound.Active.GetMusic) end
else if SameText(Name,'svgAmbient') then begin if Runtime.World.Sound.Active <> nil then Result := VolumeText(Runtime.World.Sound.Active.GetAmbient) end
else if SameText(Name,'svgSFX') then begin if Runtime.World.Sound.Active <> nil then Result := VolumeText(Runtime.World.Sound.Active.GetSFX) end
else if SameText(Name,'svgVoice') then begin if Runtime.World.Sound.Active <> nil then Result := VolumeText(Runtime.World.Sound.Active.GetVoice) end
else if SameText(Name,'svgInterface') then begin if Runtime.World.Sound.Active <> nil then Result := VolumeText(Runtime.World.Sound.Active.GetInterface) end
else if SameText(Name,'Sound.Master') then begin if Runtime.World.Sound.Active <> nil then Result := VolumeText(Runtime.World.Sound.Active.MasterVolume) end
else if SameText(Name,'qual.tiles') then begin Result := Runtime.World.Libraries.Tiles end
else if SameText(Name,'qual.declas') then begin Result := Runtime.World.Libraries.Decals end
else if SameText(Name,'qual.materials') then begin Result := Runtime.World.Libraries.Materials end
else if SameText(Name,'qual.geometry') then begin Result := Runtime.World.Libraries.Geometry end
else if SameText(Name,'qual.grass') then begin Result := Runtime.World.Libraries.Grass end
else if SameText(Name,'UseMultithreadedMode') then begin Result := BoolText(Runtime.World.Multithreaded,False) end
; end;
function SetProjectOptionAsFloat(const Name: AnsiString; const Value: Single): Boolean; stdcall;
begin Result := SetProjectOptionAsString(Name,VolumeText(Value)); end;
function GetProjectOptionAsInteger(const Name: AnsiString): Integer; stdcall;
begin Result := ParseInteger(GetProjectOptionAsString(Name),-1); end;
function GetProjectOptionAsBoolean(const Name: AnsiString): Boolean; stdcall;
begin Result := ParseBool(GetProjectOptionAsString(Name),False); end;
function GetProjectOptionAsFloat(const Name: AnsiString): Single; stdcall;
begin Result := ParseVolume(GetProjectOptionAsString(Name),-1); end;
end.
