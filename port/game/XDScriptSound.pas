unit XDScriptSound;
{$I oc3.inc}

{ Script API of the sound: ambient threads and their sounds, sound emitters of scene objects, the sound manager
  listener, volume group pause/mute modes, 3D factors and preloading of sound sources: the native unit
  XDScriptSound (code 0x006B8EB4..0x006BCC37). RegisterUnit (0x006B8EB4) registers 101 native functions with the
  script unit through TDSUnit slot $30 (Sub_0051A78C) with the original declaration strings in the original order;
  the script engine calls each DScript* function (stdcall). Translated from this repository's decomp/ recovery and
  the disassembly of the game binary.
  PORT: script handles are object references kept in a script Integer, exactly as in the 32-bit original. }

interface

uses Classes, SysUtils, dsUnit;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_006B8EB4(AUnit: TDSUnit): Boolean; inline;

implementation

uses OSWSerializer, OSWMisc, OSWScene, OSWCollection, OSWSound, XDMScript, XProject, XResource, XSound,
  XSoundLibrary;

function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Script: TXDMScript; inline;
begin
  Result := XDMScript.Sub_00705944;
end;

function Project: TXProject; inline;
begin
  Result := XDMScript.Sub_00705944.F4C;
end;

function AT(H: Integer): TXAmbientThreadItem; inline;
begin
  Result := TXAmbientThreadItem(PtrInt(H));
end;

function SI(H: Integer): TXSoundItem; inline;
begin
  Result := TXSoundItem(PtrInt(H));
end;

function EM(H: Integer): TOSWBSoundEmitter; inline;
begin
  Result := TOSWBSoundEmitter(PtrInt(H));
end;

{ the active sound manager of the project sound manager (Project +$88) }
function ActiveManager: TOSWSoundManager; inline;
begin
  Result := XDMScript.Sub_00705944.F4C.FSoundManager.GetActiveManager;
end;

{ the listener object of the render tree (TXRenderTree +$C0) }
function ListenerObject: TOSWBaseSceneObject; inline;
begin
  Result := XDMScript.Sub_00705944.F4C.GetRenderTree.FListener;
end;

{ volume group name -> group index of the sound manager (shared by the four pause/mute handlers);
  -1 if the name is none of the five groups }
function VolumeGroup(const Name: AnsiString): Integer;
begin
  if SameText(Name, 'svgMusic') then Result := 2
  else if SameText(Name, 'svgAmbient') then Result := 1
  else if SameText(Name, 'svgSFX') then Result := 0
  else if SameText(Name, 'svgVoice') then Result := 4
  else if SameText(Name, 'svgInterface') then Result := 3
  else Result := -1;
end;

{ preload a sample through the active manager unless it is already prepared (manager slots $44/$48) }
procedure PrepareSample(Sample: TOSWSoundSample); inline;
begin
  if not ActiveManager.Sub_005161CC(Sample.FDataSample) then
    ActiveManager.Sub_005165A4(Sample);
end;

{ sample of a sound item in the ambient sound library (ambient threads +$10 library, +$30 samples) }
function AmbientSample(Item: TXSoundItem): TOSWSoundSample; inline;
begin
  Result := Project.GetAmbientSound.FLibrary.Samples.Sub_00514D0C(Item.FSoundName);
end;

{ 0x006BB324 }
function DScriptSndGetOrCreateAmbientThread(const name: AnsiString): Integer; stdcall;
begin
  if Project = nil then
  begin
    Result := 0;
    Exit;
  end;
  Result := HandleOf(Project.GetAmbientSound.Sub_00836294(name));
  if Result = 0 then
    Result := HandleOf(Project.GetAmbientSound.Sub_008360E0(name));
end;

{ 0x006BB36C }
procedure DScriptAmbientThreadListImportFile(const afromfile: AnsiString); stdcall;
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  if Parser.Sub_008990CC(afromfile) and (Parser.Sub_0089909C > 0) then
    Project.GetAmbientSound.Sub_008363F4(Parser.Sub_008990A4(0));
  Parser.Free;
end;

{ 0x006BB3C0 }
procedure DScriptSetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer); stdcall;
begin
  if thread <> 0 then
    AT(thread).Sub_008364D0(value, False, 0);
end;

{ 0x006BB3DC }
procedure DScriptSetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean; fadetime: Single); stdcall;
begin
  if (Project <> nil) and (thread <> 0) then
    if fadetime > 0 then
      AT(thread).Sub_008364D0(playing, True, fadetime)
    else
      AT(thread).Sub_008364D0(playing, False, 0);
end;

{ 0x006BB430 }
procedure DScriptSetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Single; const fadewith: AnsiString; fadeout: Single); stdcall;
var
  Other: TXAmbientThreadItem;
begin
  if Project = nil then Exit;
  if thread <> 0 then
    if fadein > 0 then
      AT(thread).Sub_008364D0(True, True, fadein)
    else
      AT(thread).Sub_008364D0(True, False, 0);
  Other := Project.GetAmbientSound.Sub_00836294(fadewith);
  if Other <> nil then
    if fadeout > 0 then
      Other.Sub_008364D0(False, True, fadeout)
    else
      Other.Sub_008364D0(False, False, 0);
end;

{ 0x006BB4D0 }
function DScriptGetSndAmbientThreadSetPlaying(thread: Integer): Boolean; stdcall;
begin
  { PORT: the original returns an undefined register byte for a nil thread }
  if thread <> 0 then Result := AT(thread).FPlaying else Result := False;
end;

{ 0x006BB4E4 }
function DScriptGetSndAmbientThreadHandleByName(const name: AnsiString): Integer; stdcall;
begin
  if Project = nil then Result := 0
  else Result := HandleOf(Project.GetAmbientSound.Sub_00836294(name));
end;

{ 0x006BB510 }
function DScriptAddSndAmbientThreadSound(const name: AnsiString; thread: Integer): Integer; stdcall;
begin
  if thread <> 0 then Result := HandleOf(AT(thread).FSounds.Sub_00834F70(name)) else Result := 0;
end;

{ 0x006BB530 }
function DScriptGetSndAmbientThreadSoundHandleByName(const name: AnsiString; thread: Integer): Integer; stdcall;
begin
  if thread <> 0 then Result := HandleOf(AT(thread).FSounds.Sub_00834E34(name)) else Result := 0;
end;

{ 0x006BB550 }
function DScriptGetSndAmbientThreadSoundHandleByIndex(index: Integer; thread: Integer): Integer; stdcall;
begin
  if thread <> 0 then Result := HandleOf(AT(thread).FSounds.Sub_00834E0C(index)) else Result := 0;
end;

{ 0x006BB570 }
function DScriptSetSndAmbientThreadActiveSoundByName(const name: AnsiString; thread: Integer): Boolean; stdcall;
var
  Item: TXSoundItem;
begin
  Result := False;
  if thread = 0 then Exit;
  Item := AT(thread).FSounds.Sub_00834E34(name);
  if Item = nil then Exit;
  Result := True;
  AT(thread).Sub_00835F0C(Item);
end;

{ 0x006BB5A8 }
procedure DScriptSetSndAmbientThreadPriority(value: Integer; thread: Integer); stdcall;
begin
  if thread <> 0 then AT(thread).Sub_00835DB4(value);
end;

{ 0x006BB5C0 }
function DScriptGetSndAmbientThreadPriority(thread: Integer): Integer; stdcall;
begin
  if thread <> 0 then Result := AT(thread).FPriority else Result := 0;
end;

{ 0x006BB5D8 }
procedure DScriptSetSndAmbientThreadPause(value: Boolean; thread: Integer); stdcall;
begin
  if thread <> 0 then AT(thread).Sub_00835D9C(value);
end;

{ 0x006BB5F0 }
function DScriptGetSndAmbientThreadPause(thread: Integer): Boolean; stdcall;
begin
  if thread <> 0 then Result := AT(thread).FPause else Result := False;
end;

{ 0x006BB608 }
procedure DScriptSetSndAmbientThreadMute(value: Boolean; thread: Integer); stdcall;
begin
  if thread <> 0 then AT(thread).Sub_00835D10(value);
end;

{ 0x006BB620 }
function DScriptGetSndAmbientThreadMute(thread: Integer): Boolean; stdcall;
begin
  if thread <> 0 then Result := AT(thread).FMute else Result := False;
end;

{ 0x006BB638 }
procedure DScriptSetSndAmbientThreadLoop(value: Boolean; thread: Integer); stdcall;
begin
  if thread <> 0 then AT(thread).Sub_00835D28(value);
end;

{ 0x006BB650 }
function DScriptGetSndAmbientThreadLoop(thread: Integer): Boolean; stdcall;
begin
  if thread <> 0 then Result := AT(thread).FLoop else Result := False;
end;

{ 0x006BB668 }
procedure DScriptSetSndAmbientThreadSoundVolume(value: Single; threadsound: Integer); stdcall;
begin
  if threadsound <> 0 then SI(threadsound).dep_00834BFC(value);
end;

{ 0x006BB680 }
function DScriptGetSndAmbientThreadSoundVolume(threadsound: Integer): Single; stdcall;
begin
  if threadsound <> 0 then Result := SI(threadsound).FVolume else Result := 0;
end;

{ 0x006BB6A0 }
procedure DScriptSetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer); stdcall;
begin
  if threadsound <> 0 then SI(threadsound).dep_00834BAC(value);
end;

{ 0x006BB6B8 }
function DScriptGetSndAmbientThreadSoundFrequency(threadsound: Integer): Integer; stdcall;
begin
  if threadsound <> 0 then Result := SI(threadsound).FFrequency else Result := 0;
end;

{ 0x006BB6D0 }
procedure DScriptSetSndAmbientThreadSoundDelay(value: Single; threadsound: Integer); stdcall;
begin
  if threadsound <> 0 then SI(threadsound).dep_00834B68(value);
end;

{ 0x006BB6E8 }
function DScriptGetSndAmbientThreadSoundDelay(threadsound: Integer): Single; stdcall;
begin
  if threadsound <> 0 then Result := SI(threadsound).FDelay else Result := 0;
end;

{ 0x006BB708 }
procedure DScriptSetSndAmbientThreadUseRanges(thread: Integer; use: Boolean); stdcall;
begin
  if thread <> 0 then AT(thread).Sub_00836AC4(use);
end;

{ 0x006BB720 }
function DScriptGetSndAmbientThreadUseRanges(thread: Integer): Boolean; stdcall;
begin
  if thread <> 0 then Result := AT(thread).FUseRanges else Result := False;
end;

{ 0x006BB738 }
procedure DScriptSetSndAmbientThreadRanges(thread: Integer; low: Single; high: Single); stdcall;
begin
  if thread <> 0 then
  begin
    AT(thread).FRangeLow := low;
    AT(thread).FRangeHigh := high;
  end;
end;

{ 0x006BB754 }
procedure DScriptGetSndAmbientThreadRanges(thread: Integer; var low: Single; var high: Single); stdcall;
begin
  if thread <> 0 then
  begin
    low := AT(thread).FRangeLow;
    high := AT(thread).FRangeHigh;
  end;
end;

{ 0x006BB774 }
function DScriptGetSndAmbientThreadCurrentRange(thread: Integer): Integer; stdcall;
begin
  if thread <> 0 then Result := AT(thread).FCurrentRange else Result := $FF;
end;

{ 0x006BB790 }
procedure DScriptSetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer); stdcall;
begin
  if thread <> 0 then AT(thread).FCurrentRange := Byte(arange);
end;

{ 0x006BB7A4 }
procedure DScriptSetSndSoundMute(value: Boolean; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).Sub_00516C54(value);
end;

{ 0x006BB7BC }
procedure DScriptSetSndAmbientThreadResetCurrentDelay(thread: Integer); stdcall;
begin
  if thread <> 0 then AT(thread).Sub_00836AEC;
end;

{ 0x006BB7D0 }
function DScriptSndGetOrCreateSound(emittertag: Integer; const libraryname: AnsiString; owner: Integer): Integer; stdcall;
var
  Item: TXSoundLibraryItem;
  Emitter: TOSWBSoundEmitter;
  Sample: TOSWSoundSample;
begin
  Result := 0;
  if Project = nil then Exit;
  if not (TObject(PtrInt(owner)) is TOSWBaseSceneObject) then Exit;
  Item := Project.FResource.FSoundLibraryCollection.Sub_00862030(libraryname);
  if Item = nil then Exit;
  Emitter := OSWSound.Sub_005149B0(emittertag, TOSWBaseSceneObject(PtrInt(owner)));
  if Emitter <> nil then
    Emitter.FSource.SoundLibrary := Item.SoundLibrary;
  { 0x6BB82E: the sample is fetched without a nil check of the emitter (as in the original) }
  Sample := Emitter.FSource.Sub_005151E8;
  if Sample <> nil then
    Emitter.FSource.Assign(Sample);
  Result := HandleOf(Emitter);
end;

{ 0x006BB854 }
function DScriptSndRemoveSound(emittertag: Integer; owner: Integer): Integer; stdcall;
var
  Owner: TOSWImmaterialSceneObject;
  B: TOSWBehaviour;
  I: Integer;
begin
  { PORT: the original returns an uninitialised local; 0 here }
  Result := 0;
  if owner = 0 then Exit;
  Owner := TOSWImmaterialSceneObject(PtrInt(owner));
  for I := Owner.GetBehaviours.Count - 1 downto 0 do
  begin
    B := Owner.GetBehaviours.Sub_004CC8BC(I);
    { +$0C of the behaviour: the emitter tag (TOSWBSoundEmitter.FID) }
    if (B <> nil) and (TOSWBSoundEmitter(B).FID = emittertag) then
    begin
      OSWCollection.Sub_004C4AB0(Owner.GetBehaviours, I);
      B.Free;
      Break;
    end;
  end;
end;

{ 0x006BB8B8 }
procedure DScriptSetSndSoundVolume(value: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.Volume := value;
end;

{ 0x006BB8D4 }
function DScriptGetSndSoundVolume(sound: Integer): Single; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FVolume else Result := 0;
end;

{ 0x006BB8F8 }
procedure DScriptSetSndSoundFrequency(value: Integer; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.Frequency := value;
end;

{ 0x006BB914 }
function DScriptGetSndSoundFrequency(sound: Integer): Integer; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FFrequency else Result := 0;
end;

{ 0x006BB92C }
procedure DScriptSetSndSoundSourceName(const value: AnsiString; sound: Integer); stdcall;
var
  Sample: TOSWSoundSample;
begin
  if sound = 0 then Exit;
  EM(sound).FSource.SoundName := value;
  Sample := EM(sound).FSource.Sub_005151E8;
  if Sample <> nil then
    EM(sound).FSource.Assign(Sample);
end;

{ 0x006BB964 }
function DScriptGetSndSoundSourceName(sound: Integer): AnsiString; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FSoundName else Result := '';
end;

{ 0x006BB990 }
procedure DScriptSetSndSoundFadePlaying(fadein: Boolean; fadetime: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then
    if fadein then
      EM(sound).Sub_00516B70(True, True, fadetime)
    else
      EM(sound).Sub_00516B70(False, True, fadetime);
end;

{ 0x006BB9C0 }
procedure DScriptSetSndSoundPlaying(value: Boolean; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).Sub_00516B70(value, False, 0);
end;

{ 0x006BB9DC }
function DScriptGetSndSoundPlaying(sound: Integer): Boolean; stdcall;
begin
  if sound <> 0 then Result := EM(sound).Sub_00516980 else Result := False;
end;

{ 0x006BB9F4 }
function DScriptGetSndSoundMute(sound: Integer): Boolean; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FMute else Result := False;
end;

{ 0x006BBA0C }
procedure DScriptSetSndSoundPause(value: Boolean; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).Sub_00516C78(value);
end;

{ 0x006BBA24 }
function DScriptGetSndSoundPause(sound: Integer): Boolean; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FPause else Result := False;
end;

{ 0x006BBA3C }
procedure DScriptSetSndSoundLoop(value: Boolean; sound: Integer); stdcall;
begin
  if sound <> 0 then
    if value then
      EM(sound).FSource.NbLoops := 2
    else
      EM(sound).FSource.NbLoops := 1;
end;

{ 0x006BBA6C }
function DScriptGetSndSoundLoop(sound: Integer): Boolean; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FNbLoops > 1 else Result := False;
end;

{ 0x006BBA88 }
procedure DScriptSetSndSoundPriority(value: Integer; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.Priority := value;
end;

{ 0x006BBAA4 }
function DScriptGetSndSoundPriority(sound: Integer): Integer; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FPriority else Result := 0;
end;

{ 0x006BBABC }
procedure DScriptSetSndSoundGroup(value: Integer; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.FSoundGroup := value;
end;

{ 0x006BBAD4 }
function DScriptGetSndSoundGroup(sound: Integer): Integer; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FSoundGroup else Result := 0;
end;

{ 0x006BBAEC }
procedure DScriptSetSndSoundRadius(value: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.VolumeRadius := value;
end;

{ 0x006BBB08 }
procedure DScriptSetSndSoundMaxRadius(maxradius: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.MaxVolumeRadius := maxradius;
end;

{ 0x006BBB24 }
procedure DScriptSetSndSoundRadiuses(rmaxvolume: Single; radius: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then
  begin
    EM(sound).FSource.MaxVolumeRadius := rmaxvolume;
    EM(sound).FSource.VolumeRadius := radius;
  end;
end;

{ 0x006BBB4C }
function DScriptGetSndSoundRadius(sound: Integer): Single; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FVolumeRadius else Result := 0;
end;

{ 0x006BBB70 }
function DScriptGetSndSoundMaxRadius(sound: Integer): Single; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FMaxVolumeRadius else Result := 0;
end;

{ 0x006BBB94 }
procedure DScriptSetSndSoundMinDist(value: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.MinDistance := value;
end;

{ 0x006BBBB0 }
function DScriptGetSndSoundMinDist(sound: Integer): Single; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FMinDistance else Result := 0;
end;

{ 0x006BBBD4 }
procedure DScriptSetSndSoundMaxDist(value: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.MaxDistance := value;
end;

{ 0x006BBBF0 }
function DScriptGetSndSoundMaxDist(sound: Integer): Single; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FMaxDistance else Result := 0;
end;

{ 0x006BBC14 }
procedure DScriptSetSndSoundInsideConeAngle(value: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.InsideConeAngle := value;
end;

{ 0x006BBC30 }
function DScriptGetSndSoundInsideConeAngle(sound: Integer): Single; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FInsideConeAngle else Result := 0;
end;

{ 0x006BBC54 }
procedure DScriptSetSndSoundOutsideConeAngle(value: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.OutsideConeAngle := value;
end;

{ 0x006BBC70 }
function DScriptGetSndSoundOutsideConeAngle(sound: Integer): Single; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FOutsideConeAngle else Result := 0;
end;

{ 0x006BBC94 }
procedure DScriptSetSndSoundConeOutsideVolume(value: Single; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.ConeOutsideVolume := value;
end;

{ 0x006BBCB0 }
function DScriptGetSndSoundConeOutsideVolume(sound: Integer): Single; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FConeOutsideVolume else Result := 0;
end;

{ 0x006BBCD4 }
procedure DScriptSetSndSoundKillSndOutRad(value: Boolean; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.KillSndOutOfRad := value;
end;

{ 0x006BBCF0 }
function DScriptGetSndSoundKillSndOutRad(sound: Integer): Boolean; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FKillSndOutOfRad else Result := False;
end;

{ 0x006BBD08 }
procedure DScriptSetSndSoundRandomOffset(value: Integer; sound: Integer); stdcall;
begin
  if sound <> 0 then EM(sound).FSource.RandomOffset := value;
end;

{ 0x006BBD24 }
function DScriptGetSndSoundRandomOffset(sound: Integer): Integer; stdcall;
begin
  if sound <> 0 then Result := EM(sound).FSource.FRandomOffset else Result := 0;
end;

{ 0x006BBD3C }
function DScriptGetUseSoundManagerListenerAsCamera: Boolean; stdcall;
begin
  Result := TObject(Project.FSoundManager.GetListener) = TObject(Project.GetCamera);
end;

{ 0x006BBD68 }
procedure DScriptSetUseSoundManagerListenerAsCamera(const val: Boolean); stdcall;
begin
  if val then
    Project.FSoundManager.SetListener(TOSWBaseSceneObject(Project.GetCamera))
  else
    Project.FSoundManager.SetListener(ListenerObject);
end;

{ 0x006BBDC4 }
function DScriptGetUseSoundManagerListenerAsObject: Boolean; stdcall;
begin
  Result := Project.FSoundManager.GetListener = ListenerObject;
end;

{ 0x006BBDF4 }
procedure DScriptSetUseSoundManagerListenerAsObject(const val: Boolean); stdcall;
begin
  if val then
    Project.FSoundManager.SetListener(ListenerObject)
  else
    Project.FSoundManager.SetListener(TOSWBaseSceneObject(Project.GetCamera));
end;

{ 0x006BBE50 }
procedure DScriptGetPosSoundManagerListenerAsObject(var x: Single; var y: Single; var z: Single); stdcall;
begin
  x := ListenerObject.FPosition.FCoords[0];
  y := ListenerObject.FPosition.FCoords[1];
  z := ListenerObject.FPosition.FCoords[2];
end;

{ 0x006BBEB4 }
procedure DScriptSetPosSoundManagerListenerAsObject(const x, y, z: Single); stdcall;
begin
  ListenerObject.FPosition.Sub_00890CA4(x, y, z);
end;

{ 0x006BBEE0 }
function DScriptGetAbsSoundManagerListenerAsObject: Boolean; stdcall;
begin
  Result := TObject(ListenerObject.FParent) = TObject(Project.GetRenderTree);
end;

{ 0x006BBF0C }
procedure DScriptSetAbsSoundManagerListenerAsObject(const val: Boolean); stdcall;
begin
  if val then
    ListenerObject.Sub_004CB720(TOSWBaseSceneObject(Project.GetRenderTree))
  else
    ListenerObject.Sub_004CB720(TOSWBaseSceneObject(Project.GetCamera));
end;

{ 0x006BBF6C }
function DScriptGetSoundManagerListenerHandle: Integer; stdcall;
begin
  Result := HandleOf(Project.FSoundManager.GetListener);
end;

{ 0x006BBF80 }
procedure DScriptSetSoundManagerPauseMode(const svolumegroup: AnsiString; apause: Boolean); stdcall;
var
  G: Integer;
begin
  if ActiveManager = nil then Exit;
  G := VolumeGroup(svolumegroup);
  if G >= 0 then
    ActiveManager.Sub_005167D8(Byte(G), 1, apause);
end;

{ 0x006BC10C }
function DScriptGetSoundManagerPauseMode(const svolumegroup: AnsiString): Boolean; stdcall;
var
  G: Integer;
begin
  Result := False;
  if ActiveManager = nil then Exit;
  G := VolumeGroup(svolumegroup);
  if G >= 0 then
    Result := ActiveManager.Sub_005167B8(Byte(G), 1);
end;

{ 0x006BC288 }
procedure DScriptSetSoundManagerMuteMode(const svolumegroup: AnsiString; amute: Boolean); stdcall;
var
  G: Integer;
begin
  if ActiveManager = nil then Exit;
  G := VolumeGroup(svolumegroup);
  if G >= 0 then
    ActiveManager.Sub_005167D8(Byte(G), 0, amute);
end;

{ 0x006BC414 }
function DScriptGetSoundManagerMuteMode(const svolumegroup: AnsiString): Boolean; stdcall;
var
  G: Integer;
begin
  Result := False;
  if ActiveManager = nil then Exit;
  G := VolumeGroup(svolumegroup);
  if G >= 0 then
    Result := ActiveManager.Sub_005167B8(Byte(G), 0);
end;

{ 0x006BC59C }
procedure DScriptSetSoundManagerHeightFactor(afactor: Single); stdcall;
begin
  Project.FSoundManager.SetHeightFactor(afactor);
end;

{ 0x006BC5BC }
function DScriptGetSoundManagerHeightFactor: Single; stdcall;
begin
  Result := Project.FSoundManager.GetHeightFactor;
end;

{ 0x006BC5DC }
procedure DScriptSetSoundManagerScaleFactor(afactor: Single); stdcall;
begin
  Project.FSoundManager.SetScaleFactor(afactor);
end;

{ 0x006BC5FC }
function DScriptGetSoundManagerScaleFactor: Single; stdcall;
begin
  Result := Project.FSoundManager.GetScaleFactor;
end;

{ 0x006BC61C }
function DScriptSoundManagerPreloadSource(const slibrary, ssoundname: AnsiString): Boolean; stdcall;
var
  Item: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
begin
  Result := False;
  Item := Project.FResource.FSoundLibraryCollection.Sub_00862030(slibrary);
  if Item = nil then Exit;
  if ActiveManager = nil then Exit;
  Sample := Item.SoundLibrary.Samples.Sub_00514D0C(ssoundname);
  if Sample = nil then Exit;
  PrepareSample(Sample);
  Result := ActiveManager.Sub_005161CC(Sample.FDataSample);
  Sample.FRequested := True;
end;

{ 0x006BC6D4 }
procedure DScriptSoundManagerUnloadSource(const slibrary, ssoundname: AnsiString); stdcall;
var
  Item: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
begin
  Item := Project.FResource.FSoundLibraryCollection.Sub_00862030(slibrary);
  if Item = nil then Exit;
  Sample := Item.SoundLibrary.Samples.Sub_00514D0C(ssoundname);
  if Sample <> nil then
    Sample.DataSample := nil;
end;

{ 0x006BC710 }
function DScriptSoundManagerPreloadLibrary(const slibrary: AnsiString): Boolean; stdcall;
var
  Item: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
  I: Integer;
begin
  Result := True;
  Item := Project.FResource.FSoundLibraryCollection.Sub_00862030(slibrary);
  if Item = nil then Exit;
  if ActiveManager = nil then Exit;
  for I := Item.SoundLibrary.Sub_00861964 - 1 downto 0 do
  begin
    Sample := Item.SoundLibrary.Sub_008618DC(I);
    if Sample <> nil then
      if not ActiveManager.Sub_005161CC(Sample.FDataSample) then
      begin
        ActiveManager.Sub_005165A4(Sample);
        Sample.FRequested := True;
      end;
  end;
end;

{ 0x006BC7B8 }
procedure DScriptSoundManagerUnloadLibrary(const slibrary: AnsiString); stdcall;
var
  Item: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
  I: Integer;
begin
  Item := Project.FResource.FSoundLibraryCollection.Sub_00862030(slibrary);
  if Item = nil then Exit;
  for I := Item.SoundLibrary.Sub_00861964 - 1 downto 0 do
  begin
    Sample := Item.SoundLibrary.Sub_008618DC(I);
    if Sample <> nil then
      Sample.DataSample := nil;
  end;
end;

{ 0x006BC80C }
function DScriptSoundManagerPreloadAmbientThreads: Boolean; stdcall;
var
  T: TXAmbientThreadItem;
  Sample: TOSWSoundSample;
  I, J: Integer;
begin
  Result := True;
  if ActiveManager = nil then Exit;
  for I := Project.GetAmbientSound.Sub_008364A4 - 1 downto 0 do
  begin
    T := Project.GetAmbientSound.Sub_00836280(I);
    for J := T.FSounds.Count - 1 downto 0 do
    begin
      Sample := AmbientSample(T.FSounds.Sub_00834E0C(J));
      if Sample <> nil then
        PrepareSample(Sample);
    end;
  end;
end;

{ 0x006BC8EC }
function DScriptSoundManagerRequestAmbientThreads: Boolean; stdcall;
var
  T: TXAmbientThreadItem;
  Sample: TOSWSoundSample;
  I, J: Integer;
begin
  for I := Project.GetAmbientSound.Sub_008364A4 - 1 downto 0 do
  begin
    T := Project.GetAmbientSound.Sub_00836280(I);
    for J := T.FSounds.Count - 1 downto 0 do
    begin
      Sample := AmbientSample(T.FSounds.Sub_00834E0C(J));
      if Sample <> nil then
        Sample.FRequested := True;
    end;
  end;
  Result := True;
end;

{ 0x006BC970 }
function DScriptSoundManagerUnloadAmbientThreads: Boolean; stdcall;
var
  T: TXAmbientThreadItem;
  Sample: TOSWSoundSample;
  I, J: Integer;
begin
  for I := Project.GetAmbientSound.Sub_008364A4 - 1 downto 0 do
  begin
    T := Project.GetAmbientSound.Sub_00836280(I);
    for J := T.FSounds.Count - 1 downto 0 do
    begin
      Sample := AmbientSample(T.FSounds.Sub_00834E0C(J));
      if Sample <> nil then
        Sample.DataSample := nil;
    end;
  end;
  Result := True;
end;

{ 0x006BC9F8 }
function DScriptPreloadAmbientThread(thread: Integer): Boolean; stdcall;
var
  Sample: TOSWSoundSample;
  J: Integer;
begin
  Result := False;
  if thread = 0 then Exit;
  for J := AT(thread).FSounds.Count - 1 downto 0 do
  begin
    Sample := AmbientSample(AT(thread).FSounds.Sub_00834E0C(J));
    if Sample <> nil then
      PrepareSample(Sample);
  end;
  Result := True;
end;

{ 0x006BCA94 }
function DScriptRequestAmbientThread(thread: Integer): Boolean; stdcall;
var
  Sample: TOSWSoundSample;
  J: Integer;
begin
  Result := False;
  if thread = 0 then Exit;
  for J := AT(thread).FSounds.Count - 1 downto 0 do
  begin
    Sample := AmbientSample(AT(thread).FSounds.Sub_00834E0C(J));
    if Sample <> nil then
      Sample.FRequested := True;
  end;
  Result := True;
end;

{ 0x006BCAF4 }
function DScriptUnloadAmbientThread(thread: Integer): Boolean; stdcall;
var
  Sample: TOSWSoundSample;
  J: Integer;
begin
  Result := False;
  if thread = 0 then Exit;
  for J := AT(thread).FSounds.Count - 1 downto 0 do
  begin
    Sample := AmbientSample(AT(thread).FSounds.Sub_00834E0C(J));
    if Sample <> nil then
      Sample.DataSample := nil;
  end;
  Result := True;
end;

{ 0x006BCB54 }
procedure DScriptSetFullAmbientSoundVolume(value: Single); stdcall;
var
  T: TXAmbientThreadItem;
  I, J: Integer;
begin
  for I := Project.GetAmbientSound.Sub_008364A4 - 1 downto 0 do
  begin
    T := Project.GetAmbientSound.Sub_00836280(I);
    for J := T.FSounds.Count - 1 downto 0 do
      T.FSounds.Sub_00834E0C(J).dep_00834BFC(value);
  end;
end;

{ 0x006BCBC0 }
function DScriptSoundManagerRequestSource(const slibrary, ssoundname: AnsiString): Boolean; stdcall;
var
  Item: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
begin
  Result := False;
  Item := Project.FResource.FSoundLibraryCollection.Sub_00862030(slibrary);
  if Item = nil then Exit;
  Sample := Item.SoundLibrary.Samples.Sub_00514D0C(ssoundname);
  if Sample <> nil then
    Sample.FRequested := True;
end;


{ 0x006B8EB4 }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C(' function SndGetOrCreateAmbientThread(const name: String): Integer', @DScriptSndGetOrCreateAmbientThread);
  AUnit.Sub_0051A78C('procedure AmbientThreadListImportFile(const afromfile: String)', @DScriptAmbientThreadListImportFile);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer)', @DScriptSetSndAmbientThreadSetPlaying);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean; fadetime: Float)', @DScriptSetSndAmbientThreadSetPlayingFade);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Float; const fadewith: String; fadeout: Float)', @DScriptSetSndAmbientThreadSetPlayingFade2);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadSetPlaying(thread: Integer): Boolean', @DScriptGetSndAmbientThreadSetPlaying);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadHandleByName(const name: String): Integer', @DScriptGetSndAmbientThreadHandleByName);
  AUnit.Sub_0051A78C(' function AddSndAmbientThreadSound(const name: String; thread: Integer): Integer', @DScriptAddSndAmbientThreadSound);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadSoundHandleByName(const name: String; thread: Integer): Integer', @DScriptGetSndAmbientThreadSoundHandleByName);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadSoundHandleByIndex(index: Integer; thread: Integer): Integer', @DScriptGetSndAmbientThreadSoundHandleByIndex);
  AUnit.Sub_0051A78C(' function SetSndAmbientThreadActiveSoundByName(const name: String; thread: Integer): Boolean', @DScriptSetSndAmbientThreadActiveSoundByName);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadPriority(value: Integer; thread: Integer)', @DScriptSetSndAmbientThreadPriority);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadPriority(thread: Integer): Integer', @DScriptGetSndAmbientThreadPriority);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadPause(value: Boolean; thread: Integer)', @DScriptSetSndAmbientThreadPause);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadPause(thread: Integer): Boolean', @DScriptGetSndAmbientThreadPause);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadMute(value: Boolean; thread: Integer)', @DScriptSetSndAmbientThreadMute);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadMute(thread: Integer): Boolean', @DScriptGetSndAmbientThreadMute);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadLoop(value: Boolean; thread: Integer)', @DScriptSetSndAmbientThreadLoop);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadLoop(thread: Integer): Boolean', @DScriptGetSndAmbientThreadLoop);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadSoundVolume(value: Float; threadsound: Integer)', @DScriptSetSndAmbientThreadSoundVolume);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadSoundVolume(threadsound: Integer): Float', @DScriptGetSndAmbientThreadSoundVolume);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer)', @DScriptSetSndAmbientThreadSoundFrequency);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadSoundFrequency(threadsound: Integer): Integer', @DScriptGetSndAmbientThreadSoundFrequency);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadSoundDelay(value: Float; threadsound: Integer)', @DScriptSetSndAmbientThreadSoundDelay);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadSoundDelay(threadsound: Integer): Float', @DScriptGetSndAmbientThreadSoundDelay);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadUseRanges(thread: Integer; use: Boolean)', @DScriptSetSndAmbientThreadUseRanges);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadUseRanges(thread: Integer): Boolean', @DScriptGetSndAmbientThreadUseRanges);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadRanges(thread: Integer; low: Float; high: Float)', @DScriptSetSndAmbientThreadRanges);
  AUnit.Sub_0051A78C('procedure GetSndAmbientThreadRanges(thread: Integer; var low: Float; var high: Float)', @DScriptGetSndAmbientThreadRanges);
  AUnit.Sub_0051A78C(' function GetSndAmbientThreadCurrentRange(thread: Integer): Integer', @DScriptGetSndAmbientThreadCurrentRange);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer)', @DScriptSetSndAmbientThreadCurrentRange);
  AUnit.Sub_0051A78C('procedure SetSndSoundMute(value: Boolean; sound: Integer)', @DScriptSetSndSoundMute);
  AUnit.Sub_0051A78C('procedure SetSndAmbientThreadResetCurrentDelay(thread: Integer)', @DScriptSetSndAmbientThreadResetCurrentDelay);
  AUnit.Sub_0051A78C(' function SndGetOrCreateSound(emittertag: Integer; const libraryname: String; owner: Integer): Integer', @DScriptSndGetOrCreateSound);
  AUnit.Sub_0051A78C(' function SndRemoveSound(emittertag: Integer; owner: Integer): Integer', @DScriptSndRemoveSound);
  AUnit.Sub_0051A78C('procedure SetSndSoundVolume(value: Float; sound: Integer)', @DScriptSetSndSoundVolume);
  AUnit.Sub_0051A78C(' function GetSndSoundVolume(sound: Integer): Float', @DScriptGetSndSoundVolume);
  AUnit.Sub_0051A78C('procedure SetSndSoundFrequency(value: Integer; sound: Integer)', @DScriptSetSndSoundFrequency);
  AUnit.Sub_0051A78C(' function GetSndSoundFrequency(sound: Integer): Integer', @DScriptGetSndSoundFrequency);
  AUnit.Sub_0051A78C('procedure SetSndSoundSourceName(const value: String; sound: Integer)', @DScriptSetSndSoundSourceName);
  AUnit.Sub_0051A78C(' function GetSndSoundSourceName(sound: Integer): String', @DScriptGetSndSoundSourceName);
  AUnit.Sub_0051A78C('procedure SetSndSoundFadePlaying(fadein: Boolean; fadetime: Float; sound: Integer)', @DScriptSetSndSoundFadePlaying);
  AUnit.Sub_0051A78C('procedure SetSndSoundPlaying(value: Boolean; sound: Integer)', @DScriptSetSndSoundPlaying);
  AUnit.Sub_0051A78C(' function GetSndSoundPlaying(sound: Integer): Boolean', @DScriptGetSndSoundPlaying);
  AUnit.Sub_0051A78C(' function GetSndSoundMute(sound: Integer): Boolean', @DScriptGetSndSoundMute);
  AUnit.Sub_0051A78C('procedure SetSndSoundPause(value: Boolean; sound: Integer)', @DScriptSetSndSoundPause);
  AUnit.Sub_0051A78C(' function GetSndSoundPause(sound: Integer): Boolean', @DScriptGetSndSoundPause);
  AUnit.Sub_0051A78C('procedure SetSndSoundLoop(value: Boolean; sound: Integer)', @DScriptSetSndSoundLoop);
  AUnit.Sub_0051A78C(' function GetSndSoundLoop(sound: Integer): Boolean', @DScriptGetSndSoundLoop);
  AUnit.Sub_0051A78C('procedure SetSndSoundPriority(value: Integer; sound: Integer)', @DScriptSetSndSoundPriority);
  AUnit.Sub_0051A78C(' function GetSndSoundPriority(sound: Integer): Integer', @DScriptGetSndSoundPriority);
  AUnit.Sub_0051A78C('procedure SetSndSoundGroup(value: Integer; sound: Integer)', @DScriptSetSndSoundGroup);
  AUnit.Sub_0051A78C(' function GetSndSoundGroup(sound: Integer): Integer', @DScriptGetSndSoundGroup);
  AUnit.Sub_0051A78C('procedure SetSndSoundRadius(value: Float; sound: Integer)', @DScriptSetSndSoundRadius);
  AUnit.Sub_0051A78C('procedure SetSndSoundMaxRadius(maxradius: Float; sound: Integer)', @DScriptSetSndSoundMaxRadius);
  AUnit.Sub_0051A78C('procedure SetSndSoundRadiuses(rmaxvolume: Float; radius: Float; sound: Integer)', @DScriptSetSndSoundRadiuses);
  AUnit.Sub_0051A78C(' function GetSndSoundRadius(sound: Integer): Float', @DScriptGetSndSoundRadius);
  AUnit.Sub_0051A78C(' function GetSndSoundMaxRadius(sound: Integer): Float', @DScriptGetSndSoundMaxRadius);
  AUnit.Sub_0051A78C('procedure SetSndSoundMinDist(value: Float; sound: Integer)', @DScriptSetSndSoundMinDist);
  AUnit.Sub_0051A78C(' function GetSndSoundMinDist(sound: Integer): Float', @DScriptGetSndSoundMinDist);
  AUnit.Sub_0051A78C('procedure SetSndSoundMaxDist(value: Float; sound: Integer)', @DScriptSetSndSoundMaxDist);
  AUnit.Sub_0051A78C(' function GetSndSoundMaxDist(sound: Integer): Float', @DScriptGetSndSoundMaxDist);
  AUnit.Sub_0051A78C('procedure SetSndSoundInsideConeAngle(value: Float; sound: Integer)', @DScriptSetSndSoundInsideConeAngle);
  AUnit.Sub_0051A78C(' function GetSndSoundInsideConeAngle(sound: Integer): Float', @DScriptGetSndSoundInsideConeAngle);
  AUnit.Sub_0051A78C('procedure SetSndSoundOutsideConeAngle(value: Float; sound: Integer)', @DScriptSetSndSoundOutsideConeAngle);
  AUnit.Sub_0051A78C(' function GetSndSoundOutsideConeAngle(sound: Integer): Float', @DScriptGetSndSoundOutsideConeAngle);
  AUnit.Sub_0051A78C('procedure SetSndSoundConeOutsideVolume(value: Float; sound: Integer)', @DScriptSetSndSoundConeOutsideVolume);
  AUnit.Sub_0051A78C(' function GetSndSoundConeOutsideVolume(sound: Integer): Float', @DScriptGetSndSoundConeOutsideVolume);
  AUnit.Sub_0051A78C('procedure SetSndSoundKillSndOutRad(value: Boolean; sound: Integer)', @DScriptSetSndSoundKillSndOutRad);
  AUnit.Sub_0051A78C(' function GetSndSoundKillSndOutRad(sound: Integer): Boolean', @DScriptGetSndSoundKillSndOutRad);
  AUnit.Sub_0051A78C('procedure SetSndSoundRandomOffset(value: Integer; sound: Integer)', @DScriptSetSndSoundRandomOffset);
  AUnit.Sub_0051A78C(' function GetSndSoundRandomOffset(sound: Integer): Integer', @DScriptGetSndSoundRandomOffset);
  AUnit.Sub_0051A78C(' function GetUseSoundManagerListenerAsCamera : Boolean', @DScriptGetUseSoundManagerListenerAsCamera);
  AUnit.Sub_0051A78C('procedure SetUseSoundManagerListenerAsCamera(const val : Boolean)', @DScriptSetUseSoundManagerListenerAsCamera);
  AUnit.Sub_0051A78C(' function GetUseSoundManagerListenerAsObject : Boolean', @DScriptGetUseSoundManagerListenerAsObject);
  AUnit.Sub_0051A78C('procedure SetUseSoundManagerListenerAsObject(const val : Boolean)', @DScriptSetUseSoundManagerListenerAsObject);
  AUnit.Sub_0051A78C('procedure GetPosSoundManagerListenerAsObject(var x : Float; var y : Float; var z : Float)', @DScriptGetPosSoundManagerListenerAsObject);
  AUnit.Sub_0051A78C('procedure SetPosSoundManagerListenerAsObject(const x, y, z : Float)', @DScriptSetPosSoundManagerListenerAsObject);
  AUnit.Sub_0051A78C(' function GetAbsSoundManagerListenerAsObject : Boolean', @DScriptGetAbsSoundManagerListenerAsObject);
  AUnit.Sub_0051A78C('procedure SetAbsSoundManagerListenerAsObject(const val : Boolean)', @DScriptSetAbsSoundManagerListenerAsObject);
  AUnit.Sub_0051A78C(' function GetSoundManagerListenerHandle : Integer', @DScriptGetSoundManagerListenerHandle);
  AUnit.Sub_0051A78C('procedure SetSoundManagerPauseMode(const svolumegroup: String; apause: Boolean)', @DScriptSetSoundManagerPauseMode);
  AUnit.Sub_0051A78C(' function GetSoundManagerPauseMode(const svolumegroup: String): Boolean', @DScriptGetSoundManagerPauseMode);
  AUnit.Sub_0051A78C('procedure SetSoundManagerMuteMode(const svolumegroup: String; amute: Boolean)', @DScriptSetSoundManagerMuteMode);
  AUnit.Sub_0051A78C(' function GetSoundManagerMuteMode(const svolumegroup: String): Boolean', @DScriptGetSoundManagerMuteMode);
  AUnit.Sub_0051A78C('procedure SetSoundManagerHeightFactor(afactor: Float)', @DScriptSetSoundManagerHeightFactor);
  AUnit.Sub_0051A78C(' function GetSoundManagerHeightFactor: Float', @DScriptGetSoundManagerHeightFactor);
  AUnit.Sub_0051A78C('procedure SetSoundManagerScaleFactor(afactor: Float)', @DScriptSetSoundManagerScaleFactor);
  AUnit.Sub_0051A78C(' function GetSoundManagerScaleFactor: Float', @DScriptGetSoundManagerScaleFactor);
  AUnit.Sub_0051A78C(' function SoundManagerPreloadSource(const slibrary, ssoundname: String): Boolean', @DScriptSoundManagerPreloadSource);
  AUnit.Sub_0051A78C('procedure SoundManagerUnloadSource(const slibrary, ssoundname: String)', @DScriptSoundManagerUnloadSource);
  AUnit.Sub_0051A78C(' function SoundManagerPreloadLibrary(const slibrary: String): Boolean', @DScriptSoundManagerPreloadLibrary);
  AUnit.Sub_0051A78C('procedure SoundManagerUnloadLibrary(const slibrary: String)', @DScriptSoundManagerUnloadLibrary);
  AUnit.Sub_0051A78C(' function SoundManagerPreloadAmbientThreads: Boolean', @DScriptSoundManagerPreloadAmbientThreads);
  AUnit.Sub_0051A78C(' function SoundManagerRequestAmbientThreads(): Boolean', @DScriptSoundManagerRequestAmbientThreads);
  AUnit.Sub_0051A78C(' function SoundManagerUnloadAmbientThreads(): Boolean', @DScriptSoundManagerUnloadAmbientThreads);
  AUnit.Sub_0051A78C(' function PreloadAmbientThread(thread: Integer): Boolean', @DScriptPreloadAmbientThread);
  AUnit.Sub_0051A78C(' function RequestAmbientThread(thread: Integer): Boolean', @DScriptRequestAmbientThread);
  AUnit.Sub_0051A78C(' function UnloadAmbientThread(thread: Integer): Boolean', @DScriptUnloadAmbientThread);
  AUnit.Sub_0051A78C('procedure SetFullAmbientSoundVolume(value: Float)', @DScriptSetFullAmbientSoundVolume);
  AUnit.Sub_0051A78C(' function SoundManagerRequestSource(const slibrary, ssoundname: String): Boolean', @DScriptSoundManagerRequestSource);
  Result := True;
end;

function Sub_006B8EB4(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

end.
