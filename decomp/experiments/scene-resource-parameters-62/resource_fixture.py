"""Owned resource graph, stream lifetime and explicit native service models."""
import copy,json,re,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent
read=lambda name:json.loads((EXP/name).read_bytes())

STATE='''unit ResourceFixtureState;
interface
uses Classes;
type TExpectedFile=record Name,Text:AnsiString;Owner:Pointer;Seen:Boolean;end;
var Checks,Mode,Trial,Creates,Frees,Loads,Items,StreamFrees,ScriptCalls,FontCalls,ArrayClears,ClearSlots:Integer;
 ExpectedSelf,ExpectedValues,ScriptRoot,RuntimeContext,ControllerContext,WorldContext,EnvironmentContext,MapContext,UIContext,FontEntry,FontValue,SeasonValue,FontsOwner:Pointer;
 RuntimeEnabled,Edited,NativeMode:Boolean;
 Values,FieldValues,SetValues,Stored:TStringList;
 LastScript:AnsiString;
 ExpectedFiles:array[0..63]of TExpectedFile;FileCount:Integer;
procedure Ensure(B:Boolean;const LabelText:AnsiString);
function ValueText(const Key,Default:AnsiString):AnsiString;
function ValueBoolean(const Key:AnsiString;Default:Boolean):Boolean;
function InitialProperty(const Key:AnsiString):AnsiString;
function InitialBoolean(const Key:AnsiString):Boolean;
procedure AddFile(const Name:AnsiString;Owner:Pointer;const Text:AnsiString);
procedure FileCall(const Name:AnsiString;Owner:Pointer;const Text:AnsiString);
procedure SetStringCall(const Name:AnsiString;Owner:Pointer;const Text:AnsiString);
procedure SetBooleanCall(const Name:AnsiString;Owner:Pointer;Value:Boolean);
implementation
uses SysUtils;
procedure Ensure(B:Boolean;const LabelText:AnsiString);
begin Inc(Checks);if not B then begin WriteLn('resource fixture: ',LabelText,' mode=',Mode);Halt(1);end;end;
function ValueText(const Key,Default:AnsiString):AnsiString;
var At:Integer;begin At:=Values.IndexOfName(Key);if At<0 then Result:=Default else Result:=Values.ValueFromIndex[At];end;
function ValueBoolean(const Key:AnsiString;Default:Boolean):Boolean;
var S:AnsiString;begin S:=ValueText(Key,'');if S=''then Result:=Default else Result:=S='1';end;
function InitialProperty(const Key:AnsiString):AnsiString;
begin Result:='prop:'+Key+':'+IntToStr(Trial);end;
function InitialBoolean(const Key:AnsiString):Boolean;
begin Result:=Odd(Length(Key));end;
procedure AddFile(const Name:AnsiString;Owner:Pointer;const Text:AnsiString);
begin Ensure(FileCount<64,'file trace limit');ExpectedFiles[FileCount].Name:=Name;ExpectedFiles[FileCount].Owner:=Owner;ExpectedFiles[FileCount].Text:=Text;ExpectedFiles[FileCount].Seen:=False;Inc(FileCount);end;
procedure FileCall(const Name:AnsiString;Owner:Pointer;const Text:AnsiString);
var I,At:Integer;begin At:=-1;
 for I:=0 to FileCount-1 do if not ExpectedFiles[I].Seen and(ExpectedFiles[I].Name=Name)and(ExpectedFiles[I].Owner=Owner)then begin At:=I;Break;end;
 Ensure(At>=0,'unexpected file service '+Name);Ensure(Text=ExpectedFiles[At].Text,'file path '+Name);ExpectedFiles[At].Seen:=True;end;
procedure SetStringCall(const Name:AnsiString;Owner:Pointer;const Text:AnsiString);
begin Ensure(Owner=ExpectedSelf,'setter owner '+Name);Ensure(SetValues.IndexOfName(Name)>=0,'setter name '+Name);Ensure(Text=SetValues.Values[Name],'setter text '+Name);Stored.Add(Name+'='+Text);end;
procedure SetBooleanCall(const Name:AnsiString;Owner:Pointer;Value:Boolean);
begin Ensure(Owner=ExpectedSelf,'Boolean setter owner');Ensure(Value=ValueBoolean(Copy(Name,4,MaxInt),InitialBoolean(Copy(Name,4,MaxInt))),'Boolean setter value '+Name);Stored.Values[Name]:=IntToStr(Ord(Value));end;
end.
'''


def models(directory):
    source=(directory/'ResourceNative.pas').read_text(encoding='utf8');interface=source[:source.index('implementation')]
    interface=interface.replace('constructor Create;','constructor Create;\n destructor Destroy;override;')
    declarations=re.findall(r'(?m)^(function|procedure) (\w+)([^\n]*);$',interface)
    body='''implementation
uses SysUtils,ResourceFixtureState;
constructor TNativeResourceDocument.Create;begin inherited Create;Inc(Creates);end;
destructor TNativeResourceDocument.Destroy;begin Inc(Frees);inherited Destroy;end;
function TNativeResourceDocument.LoadStream(Stream:TStream):Boolean;
begin Inc(Loads);Ensure(Stream<>nil,'document stream');Result:=Mode<>4;end;
function TNativeResourceDocument.Item(Index:Integer):TOpaqueValueMap;
begin Inc(Items);Ensure(Index=0,'document index');if Mode=3 then Result:=nil else Result:=TOpaqueValueMap(ExpectedValues);end;
'''
    getters=['BrushMaterialLibraryFileName','PFXMaterialLibraryFileName','UserStateMachineFileName','PHDRMaterialLibraryFileName','PHDRShaderLibFileName','MapStateMachineFileName','MapInitState','MapSaveState','MapLoadState','MapLoadFullState']
    boolean_getters=['MapStateMachineStore','MapStackStore','MapStateMachineReset','MapInfoStructStore','MapInfoStructReset']
    contexts=dict(GetRuntimeContext='RuntimeContext',GetControllerContext='ControllerContext',GetWorldContext='WorldContext',GetEnvironmentContext='EnvironmentContext',GetMapContext='MapContext',GetUIContext='UIContext')
    for kind,name,tail in declarations:
        declaration=kind+' '+name+tail+';'
        if name=='ReadText':code="Ensure(Pointer(Owner)=ExpectedValues,'text owner');Result:=ValueText(Key,Default);if Key='OnLoadScriptFileName'then LastScript:=Result;"
        elif name=='ReadBoolean':code="Ensure(Pointer(Owner)=ExpectedValues,'Boolean owner');Result:=ValueBoolean(Key,Default);"
        elif name=='GetScriptRoot':code='Result:=ScriptRoot;'
        elif name=='ExecuteScriptFile':code="Ensure(Owner=ScriptRoot,'script root');Ensure(Pointer(ActiveDefinitionValues)=ExpectedValues,'active script values');Ensure(FileName=LastScript,'script name');Inc(ScriptCalls);"
        elif name in contexts:
            var=contexts[name];code="Ensure(Owner=ExpectedSelf,'context owner');"
            if name in ['GetRuntimeContext','GetControllerContext','GetWorldContext']:code+=f'if RuntimeEnabled then Result:=Pointer({var})else Result:=nil;'
            else:code+=f'Result:=Pointer({var});'
        elif name.startswith('Get')and name[3:]in getters:code=f"Ensure(Owner=ExpectedSelf,'getter owner');Result:=InitialProperty('{name[3:]}');"
        elif name.startswith('Get')and name[3:]in boolean_getters:code=f"Ensure(Owner=ExpectedSelf,'Boolean getter owner');Result:=InitialBoolean('{name[3:]}');"
        elif name.startswith('Set')and name[3:]in boolean_getters:code=f"SetBooleanCall('{name}',Owner,Value);"
        elif name.startswith('Set')and'const Value:AnsiString'in declaration:code=f"SetStringCall('{name}',Owner,Value);"
        elif name in ['SetAmbientSoundName','SetVolumeSoundName']:code=f"SetStringCall('{name}',Owner,FileName);"
        elif name in ['LoadTrackPoints','LoadAnimations']:code=f"FileCall('{name}',Owner,FileName);"
        elif name.startswith('Load')and'const FileName:AnsiString'in declaration:
            code=f"FileCall('{name}',Owner,FileName);"
            if name=='LoadTileBlocks':code+="Ensure(not Flag,'tile flag');"
        elif name=='NameIndex':code="Result:=DefaultIndex;for DefaultIndex:=High(Names)downto 0 do if Names[DefaultIndex]=Value then begin Result:=DefaultIndex;Exit;end;"
        elif name=='GetSeasonValue':code="Ensure(Owner<>nil,'season owner');Result:=SeasonValue;"
        elif name=='FindProgressBar':code="Ensure(Owner<>nil,'progress owner');if Name=FieldValues.Values['ProgressBarLoadName']then Result:=Pointer(1)else begin Ensure(Name=FieldValues.Values['ProgressBarSaveName'],'progress name');Result:=Pointer(2);end;"
        elif name=='FontAt':code="Ensure(Owner=FontsOwner,'font owner');Ensure(Index=0,'font index');Result:=Pointer(FontEntry);"
        elif name in ['SetTerrainCliffs','SetTerrainMaterials','SetSeasonTerrain']:code="Ensure((Owner<>nil)and(Value<>nil),'resource link');"
        elif name=='SetRuntimeSeason':code="Ensure(Owner=RuntimeContext,'runtime season owner');Ensure(Value=SeasonValue,'runtime season value');"
        elif name=='SetWorldDecals':code="Ensure(Owner=WorldContext,'world owner');Ensure(Value<>nil,'world decals');"
        elif name=='ApplyActorRules':code="Ensure(Owner<>nil,'actor rules owner');"
        else:raise AssertionError(declaration)
        if kind=='function'and':TNative'in declaration:
            result_type=declaration.rsplit(':',1)[1].rstrip(';');code=code.replace('Result:=Pointer(',f'Result:={result_type}(')
        body+=declaration+'begin '+code+'end;\n'
    return {'ResourceNative.pas':interface+body+'end.\n','ResourceFixtureState.pas':STATE}


def program(mapped=False,loader='',invoke=''):
    layout=next(q for q in read('layouts.json')if q['class_name']=='TResourceProfileView');fields=layout['fields'];source_ops=read('schema-inputs.json')['resourceprofile62']['operations']
    children=[('Materials','TNativeMaterialLibraryView',40),('DecalsView','TNativeMaterialCollectionView',36),('ButtonsView','TNativeMaterialCollectionView',36),('PatternsView','TNativePatternLibraryView',44),('Locale','TNativeStringFileView',12),('LocaleList','TNativeStringFileView',12),('Wide','TNativeWideTableView',20),('WideList','TNativeStringFileView',12),('WideFontView','TNativeWideFontCollectionView',32),('RuntimeView','TNativeRuntimeContextView',100),('ControllerView','TNativeControllerContextView',208),('MapView','TNativeMapContextView',40),('UIView','TNativeUIContextView',304),('FontView','TNativeFontEntryView',16),('OwnerView','TNativeResourceOwnerView',436),('CastleView','TNativeCastleManagerView',48),('GeneratorView','TNativeGeneratorView',76)]
    child_fields=dict(Owner='OwnerView',TileMaterials='Materials',Decals='DecalsView',Buttons='ButtonsView',Patterns='PatternsView',WideFonts='WideFontView',LocaleTable='Locale',LocaleTableList='LocaleList',WideTable='Wide',WideTableList='WideList')
    s='''program ResourceParameterChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Windows,SysUtils,Classes,ResourceProfile,ResourceNative,ResourceFixtureState;
type PCard=^Cardinal;PStr=^AnsiString;
TCountingStream=class(TMemoryStream)destructor Destroy;override;end;
TMockControl=class(TNativeControlView)procedure SetFont(Value:Pointer);override;end;
var V:TResourceProfileView;Buffer:array[-16..431]of Byte;Before:array[0..415]of Byte;
 Tokens:array[0..127]of Byte;Controls:array[0..2]of TMockControl;Stream:TCountingStream;
 OwnStream:Boolean;I,J,K,Pass:Integer;Raw:TMemoryStream;Image,ReaderAddress:Pointer;ImageSize:Cardinal;
 Selected:array[0..6234]of Byte;ExpectedDocClass:Pointer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
'''
    s+='\n'.join(f'{name}:{typ};Raw{name}:array[-16..{size+15}]of Byte;'for name,typ,size in children)+'\n'
    s+='''procedure Check(B:Boolean);begin Ensure(B,'resource program check');end;
destructor TCountingStream.Destroy;begin Inc(StreamFrees);inherited Destroy;end;
procedure TMockControl.SetFont(Value:Pointer);
begin Ensure(Value=FontValue,'font binding');Ensure((Self=Controls[0])or(Self=Controls[1])or(Self=Controls[2]),'control owner');Inc(FontCalls);end;
function Seed(const Key:AnsiString):AnsiString;
begin if Key='DirPath'then Result:='root/'else Result:='old:'+Key+':'+IntToStr(Trial);end;
function ExpectedText(const Key:AnsiString):AnsiString;
begin Result:=FieldValues.Values[Key];end;
'''+invoke+loader
    s+='procedure Prepare;\nbegin\n FillChar(Buffer,SizeOf(Buffer),$A5);V:=TResourceProfileView(@Buffer[0]);PCard(@Buffer[0])^:=$51525354;\n'
    for name,typ,size in children:s+=f' FillChar(Raw{name},SizeOf(Raw{name}),$A5);{name}:={typ}(@Raw{name}[0]);PCard(@Raw{name}[0])^:=$51525354;\n'
    for owner,name in [('Materials','FileName'),('PatternsView','RootDir'),('PatternsView','RootExt'),('Locale','FileName'),('LocaleList','FileName'),('Wide','FileName'),('WideList','FileName')]:s+=f" PCard(@{owner}.{name})^:=0;{owner}.{name}:='table-seed';\n"
    s+='''DecalsView.Materials:=@Tokens[90];ButtonsView.Materials:=@Tokens[91];
 ControllerView.Controller:=@Tokens[92];MapView.DecalSets:=@Tokens[93];MapView.RiverDecals:=@Tokens[94];
 FontView.Font:=@Tokens[95];FontValue:=FontView.Font;UIView.ControlA:=Controls[0];UIView.ControlB:=Controls[1];UIView.ControlC:=Controls[2];
 OwnerView.SoundManager:=@Tokens[96];OwnerView.Castles:=CastleView;CastleView.TypesLibrary:=@Tokens[97];OwnerView.Generator:=GeneratorView;
 GeneratorView.GlobalParams:=@Tokens[98];GeneratorView.LocalParams:=@Tokens[99];GeneratorView.MapCover:=@Tokens[100];OwnerView.GlobalMapSettings:=@Tokens[101];
 RuntimeView.WaterLibrary:=@Tokens[102];RuntimeView.CoverManager:=@Tokens[103];RuntimeView.BloomCollection:=@Tokens[104];
 RuntimeView.LoadProgress:=nil;RuntimeView.SaveProgress:=nil;Wide.AnsiFont:=@Tokens[105];Wide.WideFont:=@Tokens[106];WideFontView.AnsiFont:=nil;WideFontView.WideFont:=nil;
 RuntimeContext:=RuntimeView;ControllerContext:=ControllerView;WorldContext:=@Tokens[107];EnvironmentContext:=@Tokens[108];MapContext:=MapView;UIContext:=UIView;FontEntry:=FontView;SeasonValue:=@Tokens[109];ScriptRoot:=@Tokens[110];
 ExpectedSelf:=V;ExpectedValues:=Values;RuntimeEnabled:=Mode<>2;ActiveDefinitionValues:=nil;
 DefaultPatternRootDir:='  ';DefaultPatternRootExt:='  ';
 for I:=0 to 3 do DisplayModeNames[I]:='mode-'+IntToStr(I);
 Values.Clear;FieldValues.Clear;SetValues.Clear;Stored.Clear;FileCount:=0;LastScript:='';
'''
    path=lambda *parts:'.'+chr(92)+chr(92).join(parts)
    fallback={'GenTerrainGlobalParamsFileName':path('data','generator','globalparams.cfg'),'GenTerrainLocalParamsFileName':path('data','generator','localparams.cfg'),'MapCoverCollectionFileName':path('data','generator','mapcover.cfg'),'PatternCollectionFileName':path('data','pattern','pattern.cfg'),'PatternRootDir':path('data','pattern')+chr(92),'PatternRootExt':'.pattern','TileSeasonLibraryFileName':path('data','tileseason','tileseason.cfg')}
    for number,f in enumerate(fields):
        name=f['name'];typ=f['type'];off=f['offset']
        if typ=='AnsiString':
            seed="'  '"if name in fallback else f"Seed('{name}')"
            s+=f" PCard(@Buffer[{off}])^:=0;V.{name}:={seed};UniqueString(V.{name});\n"
        elif typ=='Byte':s+=f' V.{name}:=2;\n'
        else:s+=f" V.{name}:="+(child_fields[name]if name in child_fields else f'@Tokens[{number}]')+';\n'
    s+='FontsOwner:=V.Fonts;\n'
    # Populate independent parser inputs; only the two presence scenarios differ.
    keys=sorted({q['key']for q in source_ops if 'key'in q}|{'GUITextureLibraryFileName'})
    for key in keys:s+=f" if Mode=1 then Values.Values['{key}']:='cfg:{key}';\n"
    s+="if Mode=1 then Values.Values['DisplayMode']:='mode-2';\n"
    for key in ['MapStateMachineStore','MapStackStore','MapStateMachineReset','MapInfoStructStore','MapInfoStructReset']:s+=f" if Mode=1 then Values.Values['{key}']:=IntToStr(Ord(not InitialBoolean('{key}')));\n"
    direct={}
    for op in source_ops:
        match=re.fullmatch(r" (\w+):=ReadText\(Values,'([^']*)',(.+)\);",op['source'])
        if match:direct[match[1]]=(match[2],match[3])
    for name,(key,default)in direct.items():
        default=f'V.{name}'if default==name else default
        if name=='Name':default="(V.Name)";s+=" if Edited then FieldValues.Values['Name']:=ValueText('Name',V.ProfileName)else FieldValues.Values['Name']:=ValueText('Name',V.Name);\n";continue
        s+=f" FieldValues.Values['{name}']:=ValueText('{key}',{default});\n"
    for name,value in fallback.items():s+=f" if Trim(FieldValues.Values['{name}'])=''then FieldValues.Values['{name}']:='{value}';\n"
    getter_names=['BrushMaterialLibraryFileName','PFXMaterialLibraryFileName','UserStateMachineFileName','PHDRMaterialLibraryFileName','PHDRShaderLibFileName','MapStateMachineFileName','MapInitState','MapSaveState','MapLoadState','MapLoadFullState']
    setter_defaults={name:f"InitialProperty('{name}')"for name in getter_names}
    setter_defaults.update({name:f'V.{name}'for name in ['SelectionBrushFileName','StretchBrushFileName','ArrowBrushFileName','CameraElasticFileName']})
    setter_defaults.update(dict(LocaleTableFileName='Locale.FileName',LocaleTableListFileName='LocaleList.FileName',WideTableFileName='Wide.FileName',WideTableListFileName='WideList.FileName',LightShaderFileName="''"))
    for key,default in setter_defaults.items():s+=f" SetValues.Add('Set{key}='+ValueText('{key}',{default}));\n"
    for label,key in [('SetAmbientSoundName','SoundLibraryAmbientName'),('SetVolumeSoundName','SoundLibraryVolumesName')]:s+=f" SetValues.Add('{label}='+ExpectedText('{key}'));\n"
    # Each file service gets an independently identified receiver and exact unnormalised path.
    files=[('LoadTileBlocks','Materials','TileBlockLibraryFileName'),('LoadCliffMaterials','V.CliffLibrary','CliffBlockSetLibraryMaterialsFileName'),('LoadCliffBlocks','V.CliffLibrary','CliffBlockSetLibraryFileName'),('LoadTerrainLibrary','V.TerrainLibrary','TerrainSetLibraryFileName'),('LoadSeasonLibrary','V.SeasonLibrary','SeasonSetLibraryFileName'),('LoadRaces','V.Races','RacesFileName'),('LoadMaterials','DecalsView.Materials','DecalCollectionMaterialFileName'),('LoadDecals','DecalsView','DecalCollectionFileName'),('LoadEnvironment','EnvironmentContext','EnvironmentFileName'),('LoadButtons','ButtonsView','ButtonCollectionFileName'),('LoadMaterials','ButtonsView.Materials','ButtonCollectionMaterialFileName'),('LoadCursors','V.Cursors','CursorsCollectionFileName'),('LoadFonts','V.Fonts','FontsCollectionFileName'),('LoadWideFonts','WideFontView','WideFontCollectionFileName'),('LoadProgressBars','V.ProgressBars','ProgressBarCollectionFileName'),('LoadSoundLibraries','V.SoundLibraries','SoundLibraryCollectionFileName'),('LoadParticles','V.Particles','PFXCollectionFileName'),('LoadParticleSources','V.ParticleSources','PFXSourceLibraryFileName'),('LoadInterfaceMaterials','V.InterfaceMaterials','MaterialLibraryInterfaceCollectionFileName'),('LoadActorRules','V.ActorLibrary','LODActorAnimationGroupsRuleFileName'),('LoadActorLibrary','V.ActorLibrary','LODActorLibraryFileName'),('LoadMinimap','V.Minimap','MiniMapFileName'),('LoadBaseControl','V.BaseControl','BaseControlFileName'),('LoadTileCollision','V.TileCollision','TileCollisionTagCollectionFileName'),('LoadAngleCollision','V.AngleCollision','AngleCollisionTagCollectionFileName'),('LoadPatterns','PatternsView','PatternCollectionFileName'),('LoadTileSeasons','V.TileSeasons','TileSeasonLibraryFileName'),('LoadDecalSets','MapView.DecalSets','DecalSetListFileName'),('LoadRiverDecals','MapView.RiverDecals','RiverDecalManagerFileName'),('LoadCastleTypes','CastleView.TypesLibrary','CastleTypesFileName'),('LoadCastleVariations','CastleView.TypesLibrary','CastleVariationsFileName'),('LoadGeneratorGlobal','GeneratorView.GlobalParams','GenTerrainGlobalParamsFileName'),('LoadGeneratorLocal','GeneratorView.LocalParams','GenTerrainLocalParamsFileName'),('LoadGeneratorCover','GeneratorView.MapCover','MapCoverCollectionFileName'),('LoadLightPatterns','V.LightPatterns','LightPatternsLibraryFileName'),('LoadGlobalMapSettings','OwnerView.GlobalMapSettings','GlobalMapSettingsFileName')]
    for label,owner,key in files:s+=f" AddFile('{label}',{owner},ExpectedText('DirPath')+ExpectedText('{key}'));\n"
    for label,owner,key in [('LoadWaterLibrary','RuntimeView.WaterLibrary','WaterLibraryFileName'),('LoadCoverManager','RuntimeView.CoverManager','CoverManagerFileName'),('LoadBloomCollection','RuntimeView.BloomCollection','BloomCollectionFileName')]:s+=f" if RuntimeEnabled then AddFile('{label}',{owner},ExpectedText('DirPath')+ExpectedText('{key}'));\n"
    s+=" AddFile('LoadSoundManager',OwnerView.SoundManager,ExpectedText('SoundManagerFileName'));\n AddFile('LoadGUITextureLibrary',V.GUITextureLibrary,ValueText('GUITextureLibraryFileName',''));\n AddFile('LoadTrackPoints',V.TrackPoints,ValueText('TrackPointLibraryFileName',''));\n AddFile('LoadAnimations',V.Animations,ValueText('AnimationsLibraryFileName',''));\n"
    for f in fields:s+=f" Check(Cardinal(@V.{f['name']})-Cardinal(V)={f['offset']});\n"
    s+=' Move(Buffer[0],Before,SizeOf(Before));Creates:=0;Frees:=0;Loads:=0;Items:=0;StreamFrees:=0;ScriptCalls:=0;FontCalls:=0;ArrayClears:=0;ClearSlots:=0;\nend;\nprocedure Test;\nbegin Prepare;\n if Mode=5 then Stream:=nil else Stream:=TCountingStream.Create;\n'
    s+=(' InvokeReader;\n'if mapped else' V.LoadFromDefinition(Stream,OwnStream);\n')
    s+=''' Check(Pointer(ActiveDefinitionValues)=nil);
 if Mode=5 then begin Check(Creates=0);Check(Frees=0);Check(Loads=0);Check(Items=0);end
 else begin Check(Creates=1);Check(Frees=1);Check(Loads=1);Check(Items=Ord(Mode<>4));end;
 if OwnStream and(Mode<>4)and(Mode<>5)then begin Check(StreamFrees=1);Stream:=nil;end else Check(StreamFrees=0);
 Stream.Free;
 if Mode in[3,4,5]then begin for I:=0 to High(Before)do Check(Buffer[I]=Before[I]);Check(ScriptCalls=0);Check(FontCalls=0);end
 else begin
 Check(ScriptCalls=1);Check(FontCalls=3);for I:=0 to FileCount-1 do Check(ExpectedFiles[I].Seen);
 Check(Materials.FileName=ExpectedText('DirPath')+ExpectedText('TileBlocksLibMatFileName'));
 Check(PatternsView.RootDir=ExpectedText('PatternRootDir'));Check(PatternsView.RootExt=ExpectedText('PatternRootExt'));
 Check(V.DisplayMode=Byte(Ord(Mode=1)*2));Check(WideFontView.AnsiFont=Wide.AnsiFont);Check(WideFontView.WideFont=Wide.WideFont);
 if RuntimeEnabled then begin Check(RuntimeView.LoadProgress=Pointer(1));Check(RuntimeView.SaveProgress=Pointer(2));Check(DecalsView.Controller=ControllerView.Controller);end;
'''
    for name in direct:s+=f" Check(V.{name}=ExpectedText('{name}'));\n"
    for name in setter_defaults:s+=f" Check(Stored.IndexOfName('Set{name}')>=0);\n"
    s+=' end;\nCheck(PCard(@Buffer[0])^=$51525354);for I:=-16 to -1 do Check(Buffer[I]=$A5);for I:=416 to 431 do Check(Buffer[I]=$A5);\n'
    known={i for f in fields for i in range(f['offset'],f['offset']+f['width'])}|set(range(4))
    for i in range(4,416):
        if i not in known:s+=f' Check(Buffer[{i}]=$A5);\n'
    for name,typ,size in children:s+=f' Check(PCard(@Raw{name}[0])^=$51525354);for I:=-16 to -1 do Check(Raw{name}[I]=$A5);for I:={size} to {size+15}do Check(Raw{name}[I]=$A5);\n'
    if mapped:s+=' Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);\n for I:=0 to High(Selected)do Check(PByte(Cardinal(ReaderAddress)+Cardinal(I))^=Selected[I]);\n Check(ArrayClears=2);Check(ClearSlots=149);\n'
    for f in fields:
        if f['type']=='AnsiString':s+=f" V.{f['name']}:='';\n"
    for owner,name in [('Materials','FileName'),('PatternsView','RootDir'),('PatternsView','RootExt'),('Locale','FileName'),('LocaleList','FileName'),('Wide','FileName'),('WideList','FileName')]:s+=f" {owner}.{name}:='';\n"
    s+='end;\nbegin\n NativeMode:='+('True'if mapped else'False')+';Edited:='+('ParamStr(2)=\'1\''if mapped else'False')+';\n'
    s+=' Values:=TStringList.Create;FieldValues:=TStringList.Create;SetValues:=TStringList.Create;Stored:=TStringList.Create;for I:=0 to 2 do Controls[I]:=TMockControl.Create;\n'
    if mapped:s+=' LoadOwnedImage;\n'
    s+=' for K:=0 to 2 do for Pass:=0 to 5 do for J:=0 to 1 do begin Trial:=K;Mode:=Pass;OwnStream:=J<>0;Test;end;\n'
    if mapped:s+=' Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;\n'
    s+=' for I:=0 to 2 do Controls[I].Free;Values.Free;FieldValues.Free;SetValues.Free;Stored.Free;\n WriteLn(\'{"checks":\',Checks,\',"resource_cases":36,"file_services_are_models":true}\');\nend.\n'
    assert max(map(len,s.splitlines()))<1000
    return s


def run(out,cfg,compiler):
    directory=out/'pascal-scene-resource-parameters'
    for name,value in models(directory).items():(directory/name).write_bytes(value.encode())
    (directory/'ResourceParameterChecks.dpr').write_bytes(program().encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='ResourceParameterChecks.dpr',output_image='ResourceParameterChecks.exe');compiler(out,settings)
    value=subprocess.run([str(directory/'build/ResourceParameterChecks.exe')],cwd=directory,capture_output=True,text=True,timeout=30)
    assert value.returncode==0,(value.stdout,value.stderr)
    return dict(**json.loads(value.stdout),scope='Actual resource reader in owned borrowed graph: nil/failed parse/empty document/defaults/overrides/optional contexts; stream/doc normal-path ownership, script visibility, exact resource receivers/paths, typed font virtual calls, managed fields and guards. All parser/script/engine/file services are explicit models. No real VFS, scripts, engine owning lifetime, exception unwinding, PE entry or game.')
