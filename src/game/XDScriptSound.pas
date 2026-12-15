unit XDScriptSound;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XProject, XSound, OSWSound, SysUtils, XResource, XSoundLibrary;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6B8EB4

function DScriptSndGetOrCreateAmbientThread(const name: AnsiString): Integer; stdcall; // @addr $6BB324
procedure DScriptAmbientThreadListImportFile(const afromfile: AnsiString); stdcall; // @addr $6BB36C
procedure DScriptSetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer); stdcall; // @addr $6BB3C0
procedure DScriptSetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean; fadetime: Single); stdcall; // @addr $6BB3DC
procedure DScriptSetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Single; const fadewith: AnsiString; fadeout: Single); stdcall; // @addr $6BB430
function DScriptGetSndAmbientThreadSetPlaying(thread: Integer): Boolean; stdcall; // @addr $6BB4D0
function DScriptGetSndAmbientThreadHandleByName(const name: AnsiString): Integer; stdcall; // @addr $6BB4E4
function DScriptAddSndAmbientThreadSound(const name: AnsiString; thread: Integer): Integer; stdcall; // @addr $6BB510
function DScriptGetSndAmbientThreadSoundHandleByName(const name: AnsiString; thread: Integer): Integer; stdcall; // @addr $6BB530
function DScriptGetSndAmbientThreadSoundHandleByIndex(index: Integer; thread: Integer): Integer; stdcall; // @addr $6BB550
function DScriptSetSndAmbientThreadActiveSoundByName(const name: AnsiString; thread: Integer): Boolean; stdcall; // @addr $6BB570
procedure DScriptSetSndAmbientThreadPriority(value: Integer; thread: Integer); stdcall; // @addr $6BB5A8
function DScriptGetSndAmbientThreadPriority(thread: Integer): Integer; stdcall; // @addr $6BB5C0
procedure DScriptSetSndAmbientThreadPause(value: Boolean; thread: Integer); stdcall; // @addr $6BB5D8
function DScriptGetSndAmbientThreadPause(thread: Integer): Boolean; stdcall; // @addr $6BB5F0
procedure DScriptSetSndAmbientThreadMute(value: Boolean; thread: Integer); stdcall; // @addr $6BB608
function DScriptGetSndAmbientThreadMute(thread: Integer): Boolean; stdcall; // @addr $6BB620
procedure DScriptSetSndAmbientThreadLoop(value: Boolean; thread: Integer); stdcall; // @addr $6BB638
function DScriptGetSndAmbientThreadLoop(thread: Integer): Boolean; stdcall; // @addr $6BB650
procedure DScriptSetSndAmbientThreadSoundVolume(value: Single; threadsound: Integer); stdcall; // @addr $6BB668
function DScriptGetSndAmbientThreadSoundVolume(threadsound: Integer): Single; stdcall; // @addr $6BB680
procedure DScriptSetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer); stdcall; // @addr $6BB6A0
function DScriptGetSndAmbientThreadSoundFrequency(threadsound: Integer): Integer; stdcall; // @addr $6BB6B8
procedure DScriptSetSndAmbientThreadSoundDelay(value: Single; threadsound: Integer); stdcall; // @addr $6BB6D0
function DScriptGetSndAmbientThreadSoundDelay(threadsound: Integer): Single; stdcall; // @addr $6BB6E8
procedure DScriptSetSndAmbientThreadUseRanges(thread: Integer; use: Boolean); stdcall; // @addr $6BB708
function DScriptGetSndAmbientThreadUseRanges(thread: Integer): Boolean; stdcall; // @addr $6BB720
procedure DScriptSetSndAmbientThreadRanges(thread: Integer; low: Single; high: Single); stdcall; // @addr $6BB738
procedure DScriptGetSndAmbientThreadRanges(thread: Integer; var low: Single; var high: Single); stdcall; // @addr $6BB754
function DScriptGetSndAmbientThreadCurrentRange(thread: Integer): Integer; stdcall; // @addr $6BB774
procedure DScriptSetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer); stdcall; // @addr $6BB790
procedure DScriptSetSndSoundMute(value: Boolean; sound: Integer); stdcall; // @addr $6BB7A4
procedure DScriptSetSndAmbientThreadResetCurrentDelay(thread: Integer); stdcall; // @addr $6BB7BC
function DScriptSndGetOrCreateSound(emittertag: Integer; const libraryname: AnsiString; owner: Integer): Integer; stdcall; // @addr $6BB7D0
function DScriptSndRemoveSound(emittertag: Integer; owner: Integer): Integer; stdcall; // @addr $6BB854
procedure DScriptSetSndSoundVolume(value: Single; sound: Integer); stdcall; // @addr $6BB8B8
function DScriptGetSndSoundVolume(sound: Integer): Single; stdcall; // @addr $6BB8D4
procedure DScriptSetSndSoundFrequency(value: Integer; sound: Integer); stdcall; // @addr $6BB8F8
function DScriptGetSndSoundFrequency(sound: Integer): Integer; stdcall; // @addr $6BB914
procedure DScriptSetSndSoundSourceName(const value: AnsiString; sound: Integer); stdcall; // @addr $6BB92C
function DScriptGetSndSoundSourceName(sound: Integer): AnsiString; stdcall; // @addr $6BB964 @ida "void __stdcall $name(char **a_Result, int a_sound);"
procedure DScriptSetSndSoundFadePlaying(fadein: Boolean; fadetime: Single; sound: Integer); stdcall; // @addr $6BB990
procedure DScriptSetSndSoundPlaying(value: Boolean; sound: Integer); stdcall; // @addr $6BB9C0
function DScriptGetSndSoundPlaying(sound: Integer): Boolean; stdcall; // @addr $6BB9DC
function DScriptGetSndSoundMute(sound: Integer): Boolean; stdcall; // @addr $6BB9F4
procedure DScriptSetSndSoundPause(value: Boolean; sound: Integer); stdcall; // @addr $6BBA0C
function DScriptGetSndSoundPause(sound: Integer): Boolean; stdcall; // @addr $6BBA24
procedure DScriptSetSndSoundLoop(value: Boolean; sound: Integer); stdcall; // @addr $6BBA3C
function DScriptGetSndSoundLoop(sound: Integer): Boolean; stdcall; // @addr $6BBA6C
procedure DScriptSetSndSoundPriority(value: Integer; sound: Integer); stdcall; // @addr $6BBA88
function DScriptGetSndSoundPriority(sound: Integer): Integer; stdcall; // @addr $6BBAA4
procedure DScriptSetSndSoundGroup(value: Integer; sound: Integer); stdcall; // @addr $6BBABC
function DScriptGetSndSoundGroup(sound: Integer): Integer; stdcall; // @addr $6BBAD4
procedure DScriptSetSndSoundRadius(value: Single; sound: Integer); stdcall; // @addr $6BBAEC
procedure DScriptSetSndSoundMaxRadius(maxradius: Single; sound: Integer); stdcall; // @addr $6BBB08
procedure DScriptSetSndSoundRadiuses(rmaxvolume: Single; radius: Single; sound: Integer); stdcall; // @addr $6BBB24
function DScriptGetSndSoundRadius(sound: Integer): Single; stdcall; // @addr $6BBB4C
function DScriptGetSndSoundMaxRadius(sound: Integer): Single; stdcall; // @addr $6BBB70
procedure DScriptSetSndSoundMinDist(value: Single; sound: Integer); stdcall; // @addr $6BBB94
function DScriptGetSndSoundMinDist(sound: Integer): Single; stdcall; // @addr $6BBBB0
procedure DScriptSetSndSoundMaxDist(value: Single; sound: Integer); stdcall; // @addr $6BBBD4
function DScriptGetSndSoundMaxDist(sound: Integer): Single; stdcall; // @addr $6BBBF0
procedure DScriptSetSndSoundInsideConeAngle(value: Single; sound: Integer); stdcall; // @addr $6BBC14
function DScriptGetSndSoundInsideConeAngle(sound: Integer): Single; stdcall; // @addr $6BBC30
procedure DScriptSetSndSoundOutsideConeAngle(value: Single; sound: Integer); stdcall; // @addr $6BBC54
function DScriptGetSndSoundOutsideConeAngle(sound: Integer): Single; stdcall; // @addr $6BBC70
procedure DScriptSetSndSoundConeOutsideVolume(value: Single; sound: Integer); stdcall; // @addr $6BBC94
function DScriptGetSndSoundConeOutsideVolume(sound: Integer): Single; stdcall; // @addr $6BBCB0
procedure DScriptSetSndSoundKillSndOutRad(value: Boolean; sound: Integer); stdcall; // @addr $6BBCD4
function DScriptGetSndSoundKillSndOutRad(sound: Integer): Boolean; stdcall; // @addr $6BBCF0
procedure DScriptSetSndSoundRandomOffset(value: Integer; sound: Integer); stdcall; // @addr $6BBD08
function DScriptGetSndSoundRandomOffset(sound: Integer): Integer; stdcall; // @addr $6BBD24
function DScriptGetUseSoundManagerListenerAsCamera: Boolean; stdcall; // @addr $6BBD3C
procedure DScriptSetUseSoundManagerListenerAsCamera(const val: Boolean); stdcall; // @addr $6BBD68
function DScriptGetUseSoundManagerListenerAsObject: Boolean; stdcall; // @addr $6BBDC4
procedure DScriptSetUseSoundManagerListenerAsObject(const val: Boolean); stdcall; // @addr $6BBDF4
procedure DScriptGetPosSoundManagerListenerAsObject(var x: Single; var y: Single; var z: Single); stdcall; // @addr $6BBE50
procedure DScriptSetPosSoundManagerListenerAsObject(const x, y, z: Single); stdcall; // @addr $6BBEB4
function DScriptGetAbsSoundManagerListenerAsObject: Boolean; stdcall; // @addr $6BBEE0
procedure DScriptSetAbsSoundManagerListenerAsObject(const val: Boolean); stdcall; // @addr $6BBF0C
function DScriptGetSoundManagerListenerHandle: Integer; stdcall; // @addr $6BBF6C
procedure DScriptSetSoundManagerPauseMode(const svolumegroup: AnsiString; apause: Boolean); stdcall; // @addr $6BBF80
function DScriptGetSoundManagerPauseMode(const svolumegroup: AnsiString): Boolean; stdcall; // @addr $6BC10C
procedure DScriptSetSoundManagerMuteMode(const svolumegroup: AnsiString; amute: Boolean); stdcall; // @addr $6BC288
function DScriptGetSoundManagerMuteMode(const svolumegroup: AnsiString): Boolean; stdcall; // @addr $6BC414
procedure DScriptSetSoundManagerHeightFactor(afactor: Single); stdcall; // @addr $6BC59C
function DScriptGetSoundManagerHeightFactor: Single; stdcall; // @addr $6BC5BC
procedure DScriptSetSoundManagerScaleFactor(afactor: Single); stdcall; // @addr $6BC5DC
function DScriptGetSoundManagerScaleFactor: Single; stdcall; // @addr $6BC5FC
function DScriptSoundManagerPreloadSource(const slibrary, ssoundname: AnsiString): Boolean; stdcall; // @addr $6BC61C
procedure DScriptSoundManagerUnloadSource(const slibrary, ssoundname: AnsiString); stdcall; // @addr $6BC6D4
function DScriptSoundManagerPreloadLibrary(const slibrary: AnsiString): Boolean; stdcall; // @addr $6BC710
procedure DScriptSoundManagerUnloadLibrary(const slibrary: AnsiString); stdcall; // @addr $6BC7B8
function DScriptSoundManagerPreloadAmbientThreads: Boolean; stdcall; // @addr $6BC80C
function DScriptSoundManagerRequestAmbientThreads: Boolean; stdcall; // @addr $6BC8EC
function DScriptSoundManagerUnloadAmbientThreads: Boolean; stdcall; // @addr $6BC970
function DScriptPreloadAmbientThread(thread: Integer): Boolean; stdcall; // @addr $6BC9F8
function DScriptRequestAmbientThread(thread: Integer): Boolean; stdcall; // @addr $6BCA94
function DScriptUnloadAmbientThread(thread: Integer): Boolean; stdcall; // @addr $6BCAF4
procedure DScriptSetFullAmbientSoundVolume(value: Single); stdcall; // @addr $6BCB54
function DScriptSoundManagerRequestSource(const slibrary, ssoundname: AnsiString): Boolean; stdcall; // @addr $6BCBC0

implementation
uses OSWScene, OSWSerializer;


{ @routine $6B8EB4 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function SndGetOrCreateAmbientThread(const name: String): Integer', @DScriptSndGetOrCreateAmbientThread);
  ScriptUnit.CreateFunction('procedure AmbientThreadListImportFile(const afromfile: String)', @DScriptAmbientThreadListImportFile);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer)', @DScriptSetSndAmbientThreadSetPlaying);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean; fadetime: Float)', @DScriptSetSndAmbientThreadSetPlayingFade);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Float; const fadewith: String; fadeout: Float)', @DScriptSetSndAmbientThreadSetPlayingFade2);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadSetPlaying(thread: Integer): Boolean', @DScriptGetSndAmbientThreadSetPlaying);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadHandleByName(const name: String): Integer', @DScriptGetSndAmbientThreadHandleByName);
  ScriptUnit.CreateFunction(' function AddSndAmbientThreadSound(const name: String; thread: Integer): Integer', @DScriptAddSndAmbientThreadSound);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadSoundHandleByName(const name: String; thread: Integer): Integer', @DScriptGetSndAmbientThreadSoundHandleByName);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadSoundHandleByIndex(index: Integer; thread: Integer): Integer', @DScriptGetSndAmbientThreadSoundHandleByIndex);
  ScriptUnit.CreateFunction(' function SetSndAmbientThreadActiveSoundByName(const name: String; thread: Integer): Boolean', @DScriptSetSndAmbientThreadActiveSoundByName);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadPriority(value: Integer; thread: Integer)', @DScriptSetSndAmbientThreadPriority);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadPriority(thread: Integer): Integer', @DScriptGetSndAmbientThreadPriority);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadPause(value: Boolean; thread: Integer)', @DScriptSetSndAmbientThreadPause);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadPause(thread: Integer): Boolean', @DScriptGetSndAmbientThreadPause);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadMute(value: Boolean; thread: Integer)', @DScriptSetSndAmbientThreadMute);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadMute(thread: Integer): Boolean', @DScriptGetSndAmbientThreadMute);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadLoop(value: Boolean; thread: Integer)', @DScriptSetSndAmbientThreadLoop);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadLoop(thread: Integer): Boolean', @DScriptGetSndAmbientThreadLoop);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadSoundVolume(value: Float; threadsound: Integer)', @DScriptSetSndAmbientThreadSoundVolume);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadSoundVolume(threadsound: Integer): Float', @DScriptGetSndAmbientThreadSoundVolume);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer)', @DScriptSetSndAmbientThreadSoundFrequency);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadSoundFrequency(threadsound: Integer): Integer', @DScriptGetSndAmbientThreadSoundFrequency);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadSoundDelay(value: Float; threadsound: Integer)', @DScriptSetSndAmbientThreadSoundDelay);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadSoundDelay(threadsound: Integer): Float', @DScriptGetSndAmbientThreadSoundDelay);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadUseRanges(thread: Integer; use: Boolean)', @DScriptSetSndAmbientThreadUseRanges);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadUseRanges(thread: Integer): Boolean', @DScriptGetSndAmbientThreadUseRanges);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadRanges(thread: Integer; low: Float; high: Float)', @DScriptSetSndAmbientThreadRanges);
  ScriptUnit.CreateFunction('procedure GetSndAmbientThreadRanges(thread: Integer; var low: Float; var high: Float)', @DScriptGetSndAmbientThreadRanges);
  ScriptUnit.CreateFunction(' function GetSndAmbientThreadCurrentRange(thread: Integer): Integer', @DScriptGetSndAmbientThreadCurrentRange);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer)', @DScriptSetSndAmbientThreadCurrentRange);
  ScriptUnit.CreateFunction('procedure SetSndSoundMute(value: Boolean; sound: Integer)', @DScriptSetSndSoundMute);
  ScriptUnit.CreateFunction('procedure SetSndAmbientThreadResetCurrentDelay(thread: Integer)', @DScriptSetSndAmbientThreadResetCurrentDelay);
  ScriptUnit.CreateFunction(' function SndGetOrCreateSound(emittertag: Integer; const libraryname: String; owner: Integer): Integer', @DScriptSndGetOrCreateSound);
  ScriptUnit.CreateFunction(' function SndRemoveSound(emittertag: Integer; owner: Integer): Integer', @DScriptSndRemoveSound);
  ScriptUnit.CreateFunction('procedure SetSndSoundVolume(value: Float; sound: Integer)', @DScriptSetSndSoundVolume);
  ScriptUnit.CreateFunction(' function GetSndSoundVolume(sound: Integer): Float', @DScriptGetSndSoundVolume);
  ScriptUnit.CreateFunction('procedure SetSndSoundFrequency(value: Integer; sound: Integer)', @DScriptSetSndSoundFrequency);
  ScriptUnit.CreateFunction(' function GetSndSoundFrequency(sound: Integer): Integer', @DScriptGetSndSoundFrequency);
  ScriptUnit.CreateFunction('procedure SetSndSoundSourceName(const value: String; sound: Integer)', @DScriptSetSndSoundSourceName);
  ScriptUnit.CreateFunction(' function GetSndSoundSourceName(sound: Integer): String', @DScriptGetSndSoundSourceName);
  ScriptUnit.CreateFunction('procedure SetSndSoundFadePlaying(fadein: Boolean; fadetime: Float; sound: Integer)', @DScriptSetSndSoundFadePlaying);
  ScriptUnit.CreateFunction('procedure SetSndSoundPlaying(value: Boolean; sound: Integer)', @DScriptSetSndSoundPlaying);
  ScriptUnit.CreateFunction(' function GetSndSoundPlaying(sound: Integer): Boolean', @DScriptGetSndSoundPlaying);
  ScriptUnit.CreateFunction(' function GetSndSoundMute(sound: Integer): Boolean', @DScriptGetSndSoundMute);
  ScriptUnit.CreateFunction('procedure SetSndSoundPause(value: Boolean; sound: Integer)', @DScriptSetSndSoundPause);
  ScriptUnit.CreateFunction(' function GetSndSoundPause(sound: Integer): Boolean', @DScriptGetSndSoundPause);
  ScriptUnit.CreateFunction('procedure SetSndSoundLoop(value: Boolean; sound: Integer)', @DScriptSetSndSoundLoop);
  ScriptUnit.CreateFunction(' function GetSndSoundLoop(sound: Integer): Boolean', @DScriptGetSndSoundLoop);
  ScriptUnit.CreateFunction('procedure SetSndSoundPriority(value: Integer; sound: Integer)', @DScriptSetSndSoundPriority);
  ScriptUnit.CreateFunction(' function GetSndSoundPriority(sound: Integer): Integer', @DScriptGetSndSoundPriority);
  ScriptUnit.CreateFunction('procedure SetSndSoundGroup(value: Integer; sound: Integer)', @DScriptSetSndSoundGroup);
  ScriptUnit.CreateFunction(' function GetSndSoundGroup(sound: Integer): Integer', @DScriptGetSndSoundGroup);
  ScriptUnit.CreateFunction('procedure SetSndSoundRadius(value: Float; sound: Integer)', @DScriptSetSndSoundRadius);
  ScriptUnit.CreateFunction('procedure SetSndSoundMaxRadius(maxradius: Float; sound: Integer)', @DScriptSetSndSoundMaxRadius);
  ScriptUnit.CreateFunction('procedure SetSndSoundRadiuses(rmaxvolume: Float; radius: Float; sound: Integer)', @DScriptSetSndSoundRadiuses);
  ScriptUnit.CreateFunction(' function GetSndSoundRadius(sound: Integer): Float', @DScriptGetSndSoundRadius);
  ScriptUnit.CreateFunction(' function GetSndSoundMaxRadius(sound: Integer): Float', @DScriptGetSndSoundMaxRadius);
  ScriptUnit.CreateFunction('procedure SetSndSoundMinDist(value: Float; sound: Integer)', @DScriptSetSndSoundMinDist);
  ScriptUnit.CreateFunction(' function GetSndSoundMinDist(sound: Integer): Float', @DScriptGetSndSoundMinDist);
  ScriptUnit.CreateFunction('procedure SetSndSoundMaxDist(value: Float; sound: Integer)', @DScriptSetSndSoundMaxDist);
  ScriptUnit.CreateFunction(' function GetSndSoundMaxDist(sound: Integer): Float', @DScriptGetSndSoundMaxDist);
  ScriptUnit.CreateFunction('procedure SetSndSoundInsideConeAngle(value: Float; sound: Integer)', @DScriptSetSndSoundInsideConeAngle);
  ScriptUnit.CreateFunction(' function GetSndSoundInsideConeAngle(sound: Integer): Float', @DScriptGetSndSoundInsideConeAngle);
  ScriptUnit.CreateFunction('procedure SetSndSoundOutsideConeAngle(value: Float; sound: Integer)', @DScriptSetSndSoundOutsideConeAngle);
  ScriptUnit.CreateFunction(' function GetSndSoundOutsideConeAngle(sound: Integer): Float', @DScriptGetSndSoundOutsideConeAngle);
  ScriptUnit.CreateFunction('procedure SetSndSoundConeOutsideVolume(value: Float; sound: Integer)', @DScriptSetSndSoundConeOutsideVolume);
  ScriptUnit.CreateFunction(' function GetSndSoundConeOutsideVolume(sound: Integer): Float', @DScriptGetSndSoundConeOutsideVolume);
  ScriptUnit.CreateFunction('procedure SetSndSoundKillSndOutRad(value: Boolean; sound: Integer)', @DScriptSetSndSoundKillSndOutRad);
  ScriptUnit.CreateFunction(' function GetSndSoundKillSndOutRad(sound: Integer): Boolean', @DScriptGetSndSoundKillSndOutRad);
  ScriptUnit.CreateFunction('procedure SetSndSoundRandomOffset(value: Integer; sound: Integer)', @DScriptSetSndSoundRandomOffset);
  ScriptUnit.CreateFunction(' function GetSndSoundRandomOffset(sound: Integer): Integer', @DScriptGetSndSoundRandomOffset);
  ScriptUnit.CreateFunction(' function GetUseSoundManagerListenerAsCamera : Boolean', @DScriptGetUseSoundManagerListenerAsCamera);
  ScriptUnit.CreateFunction('procedure SetUseSoundManagerListenerAsCamera(const val : Boolean)', @DScriptSetUseSoundManagerListenerAsCamera);
  ScriptUnit.CreateFunction(' function GetUseSoundManagerListenerAsObject : Boolean', @DScriptGetUseSoundManagerListenerAsObject);
  ScriptUnit.CreateFunction('procedure SetUseSoundManagerListenerAsObject(const val : Boolean)', @DScriptSetUseSoundManagerListenerAsObject);
  ScriptUnit.CreateFunction('procedure GetPosSoundManagerListenerAsObject(var x : Float; var y : Float; var z : Float)', @DScriptGetPosSoundManagerListenerAsObject);
  ScriptUnit.CreateFunction('procedure SetPosSoundManagerListenerAsObject(const x, y, z : Float)', @DScriptSetPosSoundManagerListenerAsObject);
  ScriptUnit.CreateFunction(' function GetAbsSoundManagerListenerAsObject : Boolean', @DScriptGetAbsSoundManagerListenerAsObject);
  ScriptUnit.CreateFunction('procedure SetAbsSoundManagerListenerAsObject(const val : Boolean)', @DScriptSetAbsSoundManagerListenerAsObject);
  ScriptUnit.CreateFunction(' function GetSoundManagerListenerHandle : Integer', @DScriptGetSoundManagerListenerHandle);
  ScriptUnit.CreateFunction('procedure SetSoundManagerPauseMode(const svolumegroup: String; apause: Boolean)', @DScriptSetSoundManagerPauseMode);
  ScriptUnit.CreateFunction(' function GetSoundManagerPauseMode(const svolumegroup: String): Boolean', @DScriptGetSoundManagerPauseMode);
  ScriptUnit.CreateFunction('procedure SetSoundManagerMuteMode(const svolumegroup: String; amute: Boolean)', @DScriptSetSoundManagerMuteMode);
  ScriptUnit.CreateFunction(' function GetSoundManagerMuteMode(const svolumegroup: String): Boolean', @DScriptGetSoundManagerMuteMode);
  ScriptUnit.CreateFunction('procedure SetSoundManagerHeightFactor(afactor: Float)', @DScriptSetSoundManagerHeightFactor);
  ScriptUnit.CreateFunction(' function GetSoundManagerHeightFactor: Float', @DScriptGetSoundManagerHeightFactor);
  ScriptUnit.CreateFunction('procedure SetSoundManagerScaleFactor(afactor: Float)', @DScriptSetSoundManagerScaleFactor);
  ScriptUnit.CreateFunction(' function GetSoundManagerScaleFactor: Float', @DScriptGetSoundManagerScaleFactor);
  ScriptUnit.CreateFunction(' function SoundManagerPreloadSource(const slibrary, ssoundname: String): Boolean', @DScriptSoundManagerPreloadSource);
  ScriptUnit.CreateFunction('procedure SoundManagerUnloadSource(const slibrary, ssoundname: String)', @DScriptSoundManagerUnloadSource);
  ScriptUnit.CreateFunction(' function SoundManagerPreloadLibrary(const slibrary: String): Boolean', @DScriptSoundManagerPreloadLibrary);
  ScriptUnit.CreateFunction('procedure SoundManagerUnloadLibrary(const slibrary: String)', @DScriptSoundManagerUnloadLibrary);
  ScriptUnit.CreateFunction(' function SoundManagerPreloadAmbientThreads: Boolean', @DScriptSoundManagerPreloadAmbientThreads);
  ScriptUnit.CreateFunction(' function SoundManagerRequestAmbientThreads(): Boolean', @DScriptSoundManagerRequestAmbientThreads);
  ScriptUnit.CreateFunction(' function SoundManagerUnloadAmbientThreads(): Boolean', @DScriptSoundManagerUnloadAmbientThreads);
  ScriptUnit.CreateFunction(' function PreloadAmbientThread(thread: Integer): Boolean', @DScriptPreloadAmbientThread);
  ScriptUnit.CreateFunction(' function RequestAmbientThread(thread: Integer): Boolean', @DScriptRequestAmbientThread);
  ScriptUnit.CreateFunction(' function UnloadAmbientThread(thread: Integer): Boolean', @DScriptUnloadAmbientThread);
  ScriptUnit.CreateFunction('procedure SetFullAmbientSoundVolume(value: Float)', @DScriptSetFullAmbientSoundVolume);
  ScriptUnit.CreateFunction(' function SoundManagerRequestSource(const slibrary, ssoundname: String): Boolean', @DScriptSoundManagerRequestSource);
  Result := True;
end;
{ @end $6B8EB4 }

{ @routine $6BB324 DScriptSndGetOrCreateAmbientThread }
function DScriptSndGetOrCreateAmbientThread(const name: AnsiString): Integer; stdcall;
var
  Thread: TXAmbientThreadItem;
begin
  if DMScript.FProject = nil then
  begin
    Result := 0;
    Exit;
  end;
  Thread := DMScript.FProject.GetAmbientSound.GetItemByName(name);
  if Thread <> nil then
    Result := PtrInt(Thread)
  else
    Result := PtrInt(DMScript.FProject.GetAmbientSound.AddThread(name));
end;
{ @end $6BB324 }

{ @routine $6BB36C DScriptAmbientThreadListImportFile }
procedure DScriptAmbientThreadListImportFile(const afromfile: AnsiString); stdcall;
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(afromfile) and (Parser.GetCount > 0) then
    DMScript.FProject.GetAmbientSound.LoadFromStruct(Parser.GetSection(0));
  Parser.Free;
end;
{ @end $6BB36C }

{ @routine $6BB3C0 DScriptSetSndAmbientThreadSetPlaying }
procedure DScriptSetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    TXAmbientThreadItem(PtrInt(thread)).SetPlaying(value, False, 0);
end;
{ @end $6BB3C0 }

{ @routine $6BB3DC DScriptSetSndAmbientThreadSetPlayingFade }
procedure DScriptSetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean; fadetime: Single); stdcall;
var
  ThreadItem: TXAmbientThreadItem;
  Time: Single;
begin
  if DMScript.FProject = nil then Exit;
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
    {$IFDEF LINUX}
    if IsValidObject(ThreadItem, TXAmbientThreadItem) then
    {$ELSE}
    if ThreadItem <> nil then
    {$ENDIF}
    begin
      Time := fadetime;
      if Time > 0 then
        ThreadItem.SetPlaying(playing, True, Time)
      else
        ThreadItem.SetPlaying(playing, False, 0);
    end;
end;
{ @end $6BB3DC }

{ @routine $6BB430 DScriptSetSndAmbientThreadSetPlayingFade2 }
procedure DScriptSetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Single; const fadewith: AnsiString; fadeout: Single); stdcall;
var
  ThreadItem: TXAmbientThreadItem;
  Time: Single;
  Other: TXAmbientThreadItem;
begin
  if DMScript.FProject <> nil then
  begin
    ThreadItem := TXAmbientThreadItem(PtrInt(thread));
    {$IFDEF LINUX}
    if IsValidObject(ThreadItem, TXAmbientThreadItem) then
    {$ELSE}
    if ThreadItem <> nil then
    {$ENDIF}
    begin
      Time := fadein;
      if Time > 0 then
        ThreadItem.SetPlaying(True, True, Time)
      else
        ThreadItem.SetPlaying(True, False, 0);
    end;
    Other := DMScript.FProject.GetAmbientSound.GetItemByName(fadewith);
    {$IFDEF LINUX}
    if IsValidObject(Other, TXAmbientThreadItem) then
    {$ELSE}
    if Other <> nil then
    {$ENDIF}
    begin
      Time := fadeout;
      if Time > 0 then
        Other.SetPlaying(False, True, Time)
      else
        Other.SetPlaying(False, False, 0);
    end;
  end;
end;
{ @end $6BB430 }

{ @routine $6BB4D0 DScriptGetSndAmbientThreadSetPlaying }
function DScriptGetSndAmbientThreadSetPlaying(thread: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    Result := TXAmbientThreadItem(PtrInt(thread)).FPlaying;
end;
{ @end $6BB4D0 }

{ @routine $6BB4E4 DScriptGetSndAmbientThreadHandleByName }
function DScriptGetSndAmbientThreadHandleByName(const name: AnsiString): Integer; stdcall;
begin
  if DMScript.FProject = nil then
    Result := 0
  else
    Result := PtrInt(DMScript.FProject.GetAmbientSound.GetItemByName(name));
end;
{ @end $6BB4E4 }

{ @routine $6BB510 DScriptAddSndAmbientThreadSound }
function DScriptAddSndAmbientThreadSound(const name: AnsiString; thread: Integer): Integer; stdcall;
var
  ThreadItem: TXAmbientThreadItem;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
    Result := PtrInt(ThreadItem.FSounds.Add(name))
  else
    Result := 0;
end;
{ @end $6BB510 }

{ @routine $6BB530 DScriptGetSndAmbientThreadSoundHandleByName }
function DScriptGetSndAmbientThreadSoundHandleByName(const name: AnsiString; thread: Integer): Integer; stdcall;
var
  ThreadItem: TXAmbientThreadItem;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
    Result := PtrInt(ThreadItem.FSounds.GetItemByName(name))
  else
    Result := 0;
end;
{ @end $6BB530 }

{ @routine $6BB550 DScriptGetSndAmbientThreadSoundHandleByIndex }
function DScriptGetSndAmbientThreadSoundHandleByIndex(index: Integer; thread: Integer): Integer; stdcall;
var
  ThreadItem: TXAmbientThreadItem;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
    Result := PtrInt(ThreadItem.FSounds.GetItems(index))
  else
    Result := 0;
end;
{ @end $6BB550 }

{ @routine $6BB570 DScriptSetSndAmbientThreadActiveSoundByName }
function DScriptSetSndAmbientThreadActiveSoundByName(const name: AnsiString; thread: Integer): Boolean; stdcall;
var
  ThreadItem: TXAmbientThreadItem;
  Item: TXSoundItem;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
  begin
    Item := ThreadItem.FSounds.GetItemByName(name);
    if Item = nil then
      Result := False
    else
    begin
      Result := True;
      ThreadItem.SetActiveSound(Item);
    end;
  end
  else
    Result := False;
end;
{ @end $6BB570 }

{ @routine $6BB5A8 DScriptSetSndAmbientThreadPriority }
procedure DScriptSetSndAmbientThreadPriority(value: Integer; thread: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    TXAmbientThreadItem(PtrInt(thread)).SetPriority(value);
end;
{ @end $6BB5A8 }

{ @routine $6BB5C0 DScriptGetSndAmbientThreadPriority }
function DScriptGetSndAmbientThreadPriority(thread: Integer): Integer; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    Result := TXAmbientThreadItem(PtrInt(thread)).FPriority
  else
    Result := 0;
end;
{ @end $6BB5C0 }

{ @routine $6BB5D8 DScriptSetSndAmbientThreadPause }
procedure DScriptSetSndAmbientThreadPause(value: Boolean; thread: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    TXAmbientThreadItem(PtrInt(thread)).SetPause(value);
end;
{ @end $6BB5D8 }

{ @routine $6BB5F0 DScriptGetSndAmbientThreadPause }
function DScriptGetSndAmbientThreadPause(thread: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    Result := TXAmbientThreadItem(PtrInt(thread)).FPause
  else
    Result := False;
end;
{ @end $6BB5F0 }

{ @routine $6BB608 DScriptSetSndAmbientThreadMute }
procedure DScriptSetSndAmbientThreadMute(value: Boolean; thread: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    TXAmbientThreadItem(PtrInt(thread)).SetMute(value);
end;
{ @end $6BB608 }

{ @routine $6BB620 DScriptGetSndAmbientThreadMute }
function DScriptGetSndAmbientThreadMute(thread: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    Result := TXAmbientThreadItem(PtrInt(thread)).FMute
  else
    Result := False;
end;
{ @end $6BB620 }

{ @routine $6BB638 DScriptSetSndAmbientThreadLoop }
procedure DScriptSetSndAmbientThreadLoop(value: Boolean; thread: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    TXAmbientThreadItem(PtrInt(thread)).SetLoops(value);
end;
{ @end $6BB638 }

{ @routine $6BB650 DScriptGetSndAmbientThreadLoop }
function DScriptGetSndAmbientThreadLoop(thread: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    Result := TXAmbientThreadItem(PtrInt(thread)).FLoop
  else
    Result := False;
end;
{ @end $6BB650 }

{ @routine $6BB668 DScriptSetSndAmbientThreadSoundVolume }
procedure DScriptSetSndAmbientThreadSoundVolume(value: Single; threadsound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(threadsound)), TXSoundItem) then
  {$ELSE}
  if threadsound <> 0 then
  {$ENDIF}
    TXSoundItem(PtrInt(threadsound)).SetVolume(value);
end;
{ @end $6BB668 }

{ @routine $6BB680 DScriptGetSndAmbientThreadSoundVolume }
function DScriptGetSndAmbientThreadSoundVolume(threadsound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(threadsound)), TXSoundItem) then
  {$ELSE}
  if threadsound <> 0 then
  {$ENDIF}
    Result := TXSoundItem(PtrInt(threadsound)).FVolume
  else
    Result := 0;
end;
{ @end $6BB680 }

{ @routine $6BB6A0 DScriptSetSndAmbientThreadSoundFrequency }
procedure DScriptSetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(threadsound)), TXSoundItem) then
  {$ELSE}
  if threadsound <> 0 then
  {$ENDIF}
    TXSoundItem(PtrInt(threadsound)).SetFrequency(value);
end;
{ @end $6BB6A0 }

{ @routine $6BB6B8 DScriptGetSndAmbientThreadSoundFrequency }
function DScriptGetSndAmbientThreadSoundFrequency(threadsound: Integer): Integer; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(threadsound)), TXSoundItem) then
  {$ELSE}
  if threadsound <> 0 then
  {$ENDIF}
    Result := TXSoundItem(PtrInt(threadsound)).FFrequency
  else
    Result := 0;
end;
{ @end $6BB6B8 }

{ @routine $6BB6D0 DScriptSetSndAmbientThreadSoundDelay }
procedure DScriptSetSndAmbientThreadSoundDelay(value: Single; threadsound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(threadsound)), TXSoundItem) then
  {$ELSE}
  if threadsound <> 0 then
  {$ENDIF}
    TXSoundItem(PtrInt(threadsound)).SetDelay(value);
end;
{ @end $6BB6D0 }

{ @routine $6BB6E8 DScriptGetSndAmbientThreadSoundDelay }
function DScriptGetSndAmbientThreadSoundDelay(threadsound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(threadsound)), TXSoundItem) then
  {$ELSE}
  if threadsound <> 0 then
  {$ENDIF}
    Result := TXSoundItem(PtrInt(threadsound)).FDelay
  else
    Result := 0;
end;
{ @end $6BB6E8 }

{ @routine $6BB708 DScriptSetSndAmbientThreadUseRanges }
procedure DScriptSetSndAmbientThreadUseRanges(thread: Integer; use: Boolean); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    TXAmbientThreadItem(PtrInt(thread)).SetUseRange(use);
end;
{ @end $6BB708 }

{ @routine $6BB720 DScriptGetSndAmbientThreadUseRanges }
function DScriptGetSndAmbientThreadUseRanges(thread: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    Result := TXAmbientThreadItem(PtrInt(thread)).FUseRanges
  else
    Result := False;
end;
{ @end $6BB720 }

{ @routine $6BB738 DScriptSetSndAmbientThreadRanges }
procedure DScriptSetSndAmbientThreadRanges(thread: Integer; low: Single; high: Single); stdcall;
var
  ThreadItem: TXAmbientThreadItem;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
  begin
    ThreadItem.FLowRange := low;
    ThreadItem.FHighRange := high;
  end;
end;
{ @end $6BB738 }

{ @routine $6BB754 DScriptGetSndAmbientThreadRanges }
procedure DScriptGetSndAmbientThreadRanges(thread: Integer; var low: Single; var high: Single); stdcall;
var
  ThreadItem: TXAmbientThreadItem;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
  begin
    low := ThreadItem.FLowRange;
    high := ThreadItem.FHighRange;
  end;
end;
{ @end $6BB754 }

{ @routine $6BB774 DScriptGetSndAmbientThreadCurrentRange }
function DScriptGetSndAmbientThreadCurrentRange(thread: Integer): Integer; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    Result := TXAmbientThreadItem(PtrInt(thread)).FCurrentRange
  else
    Result := 255;
end;
{ @end $6BB774 }

{ @routine $6BB790 DScriptSetSndAmbientThreadCurrentRange }
procedure DScriptSetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    TXAmbientThreadItem(PtrInt(thread)).FCurrentRange := arange;
end;
{ @end $6BB790 }

{ @routine $6BB7A4 DScriptSetSndSoundMute }
procedure DScriptSetSndSoundMute(value: Boolean; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).SetMute(value);
end;
{ @end $6BB7A4 }

{ @routine $6BB7BC DScriptSetSndAmbientThreadResetCurrentDelay }
procedure DScriptSetSndAmbientThreadResetCurrentDelay(thread: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(thread)), TXAmbientThreadItem) then
  {$ELSE}
  if thread <> 0 then
  {$ENDIF}
    TXAmbientThreadItem(PtrInt(thread)).ResetDelay;
end;
{ @end $6BB7BC }

{ @routine $6BB7D0 DScriptSndGetOrCreateSound }
function DScriptSndGetOrCreateSound(emittertag: Integer; const libraryname: AnsiString; owner: Integer): Integer; stdcall;
var
  SceneObject: TOSWBaseSceneObject;
  LibraryItem: TXSoundLibraryItem;
  Emitter: TOSWBSoundEmitter;
  Sample: TOSWSoundSample;
begin
  Result := 0;
  if DMScript.FProject = nil then Exit;
  SceneObject := TOSWBaseSceneObject(PtrInt(owner));
  {$IFDEF LINUX}
  if IsValidObject(SceneObject, TOSWBaseSceneObject) then
  {$ELSE}
  if TObject(SceneObject) is TOSWBaseSceneObject then
  {$ENDIF}
  begin
    LibraryItem := DMScript.FProject.Resources.FSoundLibraryCollection.FindName(libraryname);
    if LibraryItem <> nil then
    begin
      Emitter := GetOrCreateSoundEmitter(emittertag, SceneObject);
      if Emitter <> nil then Emitter.FSource.SetSoundLibrary(LibraryItem.FSoundLibrary);
      Sample := Emitter.FSource.Sample;
      if Sample <> nil then Emitter.FSource.Assign(Sample);
      Result := PtrInt(Emitter);
    end;
  end;
end;
{ @end $6BB7D0 }

{ @routine $6BB854 DScriptSndRemoveSound }
function DScriptSndRemoveSound(emittertag: Integer; owner: Integer): Integer; stdcall;
var
  I: Integer;
  Emitter: TOSWBSoundEmitter;
begin
  if owner <> 0 then
    for I := TOSWBaseSceneObject(PtrInt(owner)).Behaviours.FCount - 1 downto 0 do
    begin
      Emitter := TOSWBSoundEmitter(TOSWBaseSceneObject(PtrInt(owner)).Behaviours.GetBehaviour(I));
      if (Emitter is TOSWBSoundEmitter) and (Emitter.FEmitterID = emittertag) then
      begin
        TOSWBaseSceneObject(PtrInt(owner)).Behaviours.Delete(I);
        Emitter.Free;
        Break;
      end;
    end;
end;
{ @end $6BB854 }

{ @routine $6BB8B8 DScriptSetSndSoundVolume }
procedure DScriptSetSndSoundVolume(value: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.SetVolume(value);
end;
{ @end $6BB8B8 }

{ @routine $6BB8D4 DScriptGetSndSoundVolume }
function DScriptGetSndSoundVolume(sound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FVolume
  else
    Result := 0;
end;
{ @end $6BB8D4 }

{ @routine $6BB8F8 DScriptSetSndSoundFrequency }
procedure DScriptSetSndSoundFrequency(value: Integer; sound: Integer); stdcall;
var
  Emitter: TOSWBSoundEmitter;
begin
  Emitter := TOSWBSoundEmitter(PtrInt(sound));
  {$IFDEF LINUX}
  if IsValidObject(Emitter, TOSWBSoundEmitter) then
  {$ELSE}
  if Emitter <> nil then
  {$ENDIF}
    Emitter.FSource.SetFrequency(value);
end;
{ @end $6BB8F8 }

{ @routine $6BB914 DScriptGetSndSoundFrequency }
function DScriptGetSndSoundFrequency(sound: Integer): Integer; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FFrequency
  else
    Result := 0;
end;
{ @end $6BB914 }

{ @routine $6BB92C DScriptSetSndSoundSourceName }
procedure DScriptSetSndSoundSourceName(const value: AnsiString; sound: Integer); stdcall;
var
  Emitter: TOSWBSoundEmitter;
  Sample: TOSWSoundSample;
begin
  Emitter := TOSWBSoundEmitter(PtrInt(sound));
  {$IFDEF LINUX}
  if IsValidObject(Emitter, TOSWBSoundEmitter) then
  {$ELSE}
  if Emitter <> nil then
  {$ENDIF}
  begin
    Emitter.FSource.SetSoundName(value);
    Sample := Emitter.FSource.Sample;
    if Sample <> nil then Emitter.FSource.Assign(Sample);
  end;
end;
{ @end $6BB92C }

{ @routine $6BB964 DScriptGetSndSoundSourceName }
function DScriptGetSndSoundSourceName(sound: Integer): AnsiString; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FSourceName
  else
    Result := '';
end;
{ @end $6BB964 }

{ @routine $6BB990 DScriptSetSndSoundFadePlaying }
procedure DScriptSetSndSoundFadePlaying(fadein: Boolean; fadetime: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    if fadein then
      TOSWBSoundEmitter(PtrInt(sound)).SetPlaying(True, True, fadetime)
    else
      TOSWBSoundEmitter(PtrInt(sound)).SetPlaying(False, True, fadetime);
end;
{ @end $6BB990 }

{ @routine $6BB9C0 DScriptSetSndSoundPlaying }
procedure DScriptSetSndSoundPlaying(value: Boolean; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).SetPlaying(value, False, 0);
end;
{ @end $6BB9C0 }

{ @routine $6BB9DC DScriptGetSndSoundPlaying }
function DScriptGetSndSoundPlaying(sound: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).GetPlaying
  else
    Result := False;
end;
{ @end $6BB9DC }

{ @routine $6BB9F4 DScriptGetSndSoundMute }
function DScriptGetSndSoundMute(sound: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FMute
  else
    Result := False;
end;
{ @end $6BB9F4 }

{ @routine $6BBA0C DScriptSetSndSoundPause }
procedure DScriptSetSndSoundPause(value: Boolean; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).SetPause(value);
end;
{ @end $6BBA0C }

{ @routine $6BBA24 DScriptGetSndSoundPause }
function DScriptGetSndSoundPause(sound: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FPause
  else
    Result := False;
end;
{ @end $6BBA24 }

{ @routine $6BBA3C DScriptSetSndSoundLoop }
procedure DScriptSetSndSoundLoop(value: Boolean; sound: Integer); stdcall;
var
  Emitter: TOSWBSoundEmitter;
begin
  Emitter := TOSWBSoundEmitter(PtrInt(sound));
  {$IFDEF LINUX}
  if IsValidObject(Emitter, TOSWBSoundEmitter) then
  {$ELSE}
  if Emitter <> nil then
  {$ENDIF}
    if value then
      Emitter.FSource.SetNbLoops(2)
    else
      Emitter.FSource.SetNbLoops(1);
end;
{ @end $6BBA3C }

{ @routine $6BBA6C DScriptGetSndSoundLoop }
function DScriptGetSndSoundLoop(sound: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FLoops > 1
  else
    Result := False;
end;
{ @end $6BBA6C }

{ @routine $6BBA88 DScriptSetSndSoundPriority }
procedure DScriptSetSndSoundPriority(value: Integer; sound: Integer); stdcall;
var
  Emitter: TOSWBSoundEmitter;
begin
  Emitter := TOSWBSoundEmitter(PtrInt(sound));
  {$IFDEF LINUX}
  if IsValidObject(Emitter, TOSWBSoundEmitter) then
  {$ELSE}
  if Emitter <> nil then
  {$ENDIF}
    Emitter.FSource.SetPriority(value);
end;
{ @end $6BBA88 }

{ @routine $6BBAA4 DScriptGetSndSoundPriority }
function DScriptGetSndSoundPriority(sound: Integer): Integer; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FPriority
  else
    Result := 0;
end;
{ @end $6BBAA4 }

{ @routine $6BBABC DScriptSetSndSoundGroup }
procedure DScriptSetSndSoundGroup(value: Integer; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.FGroup := value;
end;
{ @end $6BBABC }

{ @routine $6BBAD4 DScriptGetSndSoundGroup }
function DScriptGetSndSoundGroup(sound: Integer): Integer; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FGroup
  else
    Result := 0;
end;
{ @end $6BBAD4 }

{ @routine $6BBAEC DScriptSetSndSoundRadius }
procedure DScriptSetSndSoundRadius(value: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.SetVolumeRadius(value);
end;
{ @end $6BBAEC }

{ @routine $6BBB08 DScriptSetSndSoundMaxRadius }
procedure DScriptSetSndSoundMaxRadius(maxradius: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.SetMaxVolumeRadius(maxradius);
end;
{ @end $6BBB08 }

{ @routine $6BBB24 DScriptSetSndSoundRadiuses }
procedure DScriptSetSndSoundRadiuses(rmaxvolume: Single; radius: Single; sound: Integer); stdcall;
var
  Emitter: TOSWBSoundEmitter;
begin
  Emitter := TOSWBSoundEmitter(PtrInt(sound));
  {$IFDEF LINUX}
  if IsValidObject(Emitter, TOSWBSoundEmitter) then
  {$ELSE}
  if Emitter <> nil then
  {$ENDIF}
  begin
    Emitter.FSource.SetMaxVolumeRadius(rmaxvolume);
    Emitter.FSource.SetVolumeRadius(radius);
  end;
end;
{ @end $6BBB24 }

{ @routine $6BBB4C DScriptGetSndSoundRadius }
function DScriptGetSndSoundRadius(sound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FRadius
  else
    Result := 0;
end;
{ @end $6BBB4C }

{ @routine $6BBB70 DScriptGetSndSoundMaxRadius }
function DScriptGetSndSoundMaxRadius(sound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FMaxRadius
  else
    Result := 0;
end;
{ @end $6BBB70 }

{ @routine $6BBB94 DScriptSetSndSoundMinDist }
procedure DScriptSetSndSoundMinDist(value: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.SetMinDistance(value);
end;
{ @end $6BBB94 }

{ @routine $6BBBB0 DScriptGetSndSoundMinDist }
function DScriptGetSndSoundMinDist(sound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FMinDist
  else
    Result := 0;
end;
{ @end $6BBBB0 }

{ @routine $6BBBD4 DScriptSetSndSoundMaxDist }
procedure DScriptSetSndSoundMaxDist(value: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.SetMaxDistance(value);
end;
{ @end $6BBBD4 }

{ @routine $6BBBF0 DScriptGetSndSoundMaxDist }
function DScriptGetSndSoundMaxDist(sound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FMaxDist
  else
    Result := 0;
end;
{ @end $6BBBF0 }

{ @routine $6BBC14 DScriptSetSndSoundInsideConeAngle }
procedure DScriptSetSndSoundInsideConeAngle(value: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.SetInsideConeAngle(value);
end;
{ @end $6BBC14 }

{ @routine $6BBC30 DScriptGetSndSoundInsideConeAngle }
function DScriptGetSndSoundInsideConeAngle(sound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FInsideConeAngle
  else
    Result := 0;
end;
{ @end $6BBC30 }

{ @routine $6BBC54 DScriptSetSndSoundOutsideConeAngle }
procedure DScriptSetSndSoundOutsideConeAngle(value: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.SetOutsideConeAngle(value);
end;
{ @end $6BBC54 }

{ @routine $6BBC70 DScriptGetSndSoundOutsideConeAngle }
function DScriptGetSndSoundOutsideConeAngle(sound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FOutsideConeAngle
  else
    Result := 0;
end;
{ @end $6BBC70 }

{ @routine $6BBC94 DScriptSetSndSoundConeOutsideVolume }
procedure DScriptSetSndSoundConeOutsideVolume(value: Single; sound: Integer); stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    TOSWBSoundEmitter(PtrInt(sound)).FSource.SetConeOutsideVolume(value);
end;
{ @end $6BBC94 }

{ @routine $6BBCB0 DScriptGetSndSoundConeOutsideVolume }
function DScriptGetSndSoundConeOutsideVolume(sound: Integer): Single; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FConeOutsideVolume
  else
    Result := 0;
end;
{ @end $6BBCB0 }

{ @routine $6BBCD4 DScriptSetSndSoundKillSndOutRad }
procedure DScriptSetSndSoundKillSndOutRad(value: Boolean; sound: Integer); stdcall;
var
  Emitter: TOSWBSoundEmitter;
begin
  Emitter := TOSWBSoundEmitter(PtrInt(sound));
  {$IFDEF LINUX}
  if IsValidObject(Emitter, TOSWBSoundEmitter) then
  {$ELSE}
  if Emitter <> nil then
  {$ENDIF}
    Emitter.FSource.SetKillSndOutOfRad(value);
end;
{ @end $6BBCD4 }

{ @routine $6BBCF0 DScriptGetSndSoundKillSndOutRad }
function DScriptGetSndSoundKillSndOutRad(sound: Integer): Boolean; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FKillSndOutRad
  else
    Result := False;
end;
{ @end $6BBCF0 }

{ @routine $6BBD08 DScriptSetSndSoundRandomOffset }
procedure DScriptSetSndSoundRandomOffset(value: Integer; sound: Integer); stdcall;
var
  Emitter: TOSWBSoundEmitter;
begin
  Emitter := TOSWBSoundEmitter(PtrInt(sound));
  {$IFDEF LINUX}
  if IsValidObject(Emitter, TOSWBSoundEmitter) then
  {$ELSE}
  if Emitter <> nil then
  {$ENDIF}
    Emitter.FSource.SetRandomOffset(value);
end;
{ @end $6BBD08 }

{ @routine $6BBD24 DScriptGetSndSoundRandomOffset }
function DScriptGetSndSoundRandomOffset(sound: Integer): Integer; stdcall;
begin
  {$IFDEF LINUX}
  if IsValidObject(Pointer(PtrInt(sound)), TOSWBSoundEmitter) then
  {$ELSE}
  if sound <> 0 then
  {$ENDIF}
    Result := TOSWBSoundEmitter(PtrInt(sound)).FSource.FRandomOffset
  else
    Result := 0;
end;
{ @end $6BBD24 }

{ @routine $6BBD3C DScriptGetUseSoundManagerListenerAsCamera }
function DScriptGetUseSoundManagerListenerAsCamera: Boolean; stdcall;
begin
  Result := DMScript.FProject.FSoundManager.GetListener = DMScript.FProject.Camera;
end;
{ @end $6BBD3C }

{ @routine $6BBD68 DScriptSetUseSoundManagerListenerAsCamera }
procedure DScriptSetUseSoundManagerListenerAsCamera(const val: Boolean); stdcall;
begin
  if val then
    DMScript.FProject.FSoundManager.SetListener(DMScript.FProject.Camera)
  else
    DMScript.FProject.FSoundManager.SetListener(DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject);
end;
{ @end $6BBD68 }

{ @routine $6BBDC4 DScriptGetUseSoundManagerListenerAsObject }
function DScriptGetUseSoundManagerListenerAsObject: Boolean; stdcall;
begin
  Result := DMScript.FProject.FSoundManager.GetListener = DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject;
end;
{ @end $6BBDC4 }

{ @routine $6BBDF4 DScriptSetUseSoundManagerListenerAsObject }
procedure DScriptSetUseSoundManagerListenerAsObject(const val: Boolean); stdcall;
begin
  if val then
    DMScript.FProject.FSoundManager.SetListener(DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject)
  else
    DMScript.FProject.FSoundManager.SetListener(DMScript.FProject.Camera);
end;
{ @end $6BBDF4 }

{ @routine $6BBE50 DScriptGetPosSoundManagerListenerAsObject }
procedure DScriptGetPosSoundManagerListenerAsObject(var x: Single; var y: Single; var z: Single); stdcall;
begin
  x := DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject.FPosition.FCoords[0];
  y := DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject.FPosition.FCoords[1];
  z := DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject.FPosition.FCoords[2];
end;
{ @end $6BBE50 }

{ @routine $6BBEB4 DScriptSetPosSoundManagerListenerAsObject }
procedure DScriptSetPosSoundManagerListenerAsObject(const x, y, z: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject.FPosition.SetPoint(x, y, z);
end;
{ @end $6BBEB4 }

{ @routine $6BBEE0 DScriptGetAbsSoundManagerListenerAsObject }
function DScriptGetAbsSoundManagerListenerAsObject: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject.FParent = DMScript.FProject.RenderTree;
end;
{ @end $6BBEE0 }

{ @routine $6BBF0C DScriptSetAbsSoundManagerListenerAsObject }
procedure DScriptSetAbsSoundManagerListenerAsObject(const val: Boolean); stdcall;
begin
  if val then
    DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject.SetParent(DMScript.FProject.RenderTree)
  else
    DMScript.FProject.RenderTree.FUseSoundManagerListenerAsObject.SetParent(DMScript.FProject.Camera);
end;
{ @end $6BBF0C }

{ @routine $6BBF6C DScriptGetSoundManagerListenerHandle }
function DScriptGetSoundManagerListenerHandle: Integer; stdcall;
begin
  Result := PtrInt(DMScript.FProject.FSoundManager.GetListener);
end;
{ @end $6BBF6C }

{ @routine $6BBF80 DScriptSetSoundManagerPauseMode }
procedure DScriptSetSoundManagerPauseMode(const svolumegroup: AnsiString; apause: Boolean); stdcall;
begin
  if DMScript.FProject.FSoundManager.GetActiveManager = nil then
    Exit;
  if SameText(svolumegroup, 'svgMusic') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgMusic, spmPause, apause)
  else if SameText(svolumegroup, 'svgAmbient') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgAmbient, spmPause, apause)
  else if SameText(svolumegroup, 'svgSFX') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgSFX, spmPause, apause)
  else if SameText(svolumegroup, 'svgVoice') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgVoice, spmPause, apause)
  else if SameText(svolumegroup, 'svgInterface') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgInterface, spmPause, apause);
end;
{ @end $6BBF80 }

{ @routine $6BC10C DScriptGetSoundManagerPauseMode }
function DScriptGetSoundManagerPauseMode(const svolumegroup: AnsiString): Boolean; stdcall;
begin
  if DMScript.FProject.FSoundManager.GetActiveManager = nil then
    Result := False
  else if SameText(svolumegroup, 'svgMusic') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgMusic, spmPause)
  else if SameText(svolumegroup, 'svgAmbient') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgAmbient, spmPause)
  else if SameText(svolumegroup, 'svgSFX') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgSFX, spmPause)
  else if SameText(svolumegroup, 'svgVoice') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgVoice, spmPause)
  else if SameText(svolumegroup, 'svgInterface') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgInterface, spmPause)
  else
    Result := False;
end;
{ @end $6BC10C }

{ @routine $6BC288 DScriptSetSoundManagerMuteMode }
procedure DScriptSetSoundManagerMuteMode(const svolumegroup: AnsiString; amute: Boolean); stdcall;
begin
  if DMScript.FProject.FSoundManager.GetActiveManager = nil then
    Exit;
  if SameText(svolumegroup, 'svgMusic') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgMusic, spmMute, amute)
  else if SameText(svolumegroup, 'svgAmbient') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgAmbient, spmMute, amute)
  else if SameText(svolumegroup, 'svgSFX') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgSFX, spmMute, amute)
  else if SameText(svolumegroup, 'svgVoice') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgVoice, spmMute, amute)
  else if SameText(svolumegroup, 'svgInterface') then
    DMScript.FProject.FSoundManager.GetActiveManager.SetPlayingMode(svgInterface, spmMute, amute);
end;
{ @end $6BC288 }

{ @routine $6BC414 DScriptGetSoundManagerMuteMode }
function DScriptGetSoundManagerMuteMode(const svolumegroup: AnsiString): Boolean; stdcall;
begin
  if DMScript.FProject.FSoundManager.GetActiveManager = nil then
    Result := False
  else if SameText(svolumegroup, 'svgMusic') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgMusic, spmMute)
  else if SameText(svolumegroup, 'svgAmbient') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgAmbient, spmMute)
  else if SameText(svolumegroup, 'svgSFX') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgSFX, spmMute)
  else if SameText(svolumegroup, 'svgVoice') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgVoice, spmMute)
  else if SameText(svolumegroup, 'svgInterface') then
    Result := DMScript.FProject.FSoundManager.GetActiveManager.GetPlayingMode(svgInterface, spmMute);
end;
{ @end $6BC414 }

{ @routine $6BC59C DScriptSetSoundManagerHeightFactor }
procedure DScriptSetSoundManagerHeightFactor(afactor: Single); stdcall;
begin
  DMScript.FProject.FSoundManager.SetHeightFactor(afactor);
end;
{ @end $6BC59C }

{ @routine $6BC5BC DScriptGetSoundManagerHeightFactor }
function DScriptGetSoundManagerHeightFactor: Single; stdcall;
begin
  Result := DMScript.FProject.FSoundManager.GetHeightFactor;
end;
{ @end $6BC5BC }

{ @routine $6BC5DC DScriptSetSoundManagerScaleFactor }
procedure DScriptSetSoundManagerScaleFactor(afactor: Single); stdcall;
begin
  DMScript.FProject.FSoundManager.SetScaleFactor(afactor);
end;
{ @end $6BC5DC }

{ @routine $6BC5FC DScriptGetSoundManagerScaleFactor }
function DScriptGetSoundManagerScaleFactor: Single; stdcall;
begin
  Result := DMScript.FProject.FSoundManager.GetScaleFactor;
end;
{ @end $6BC5FC }

{ @routine $6BC61C DScriptSoundManagerPreloadSource }
function DScriptSoundManagerPreloadSource(const slibrary, ssoundname: AnsiString): Boolean; stdcall;
var
  LibraryItem: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
begin
  Result := False;
  LibraryItem := DMScript.FProject.Resources.FSoundLibraryCollection.FindName(slibrary);
  if (LibraryItem <> nil) and (DMScript.FProject.FSoundManager.GetActiveManager <> nil) then
  begin
    Sample := LibraryItem.FSoundLibrary.FSamples.GetByName(ssoundname);
    if Sample <> nil then
    begin
      if not DMScript.FProject.FSoundManager.GetActiveManager.IsValidSample(Sample.FDataSample) then
        DMScript.FProject.FSoundManager.GetActiveManager.InitializeSample(Sample);
      Result := DMScript.FProject.FSoundManager.GetActiveManager.IsValidSample(Sample.FDataSample);
      Sample.FRequested := True;
    end;
  end;
end;
{ @end $6BC61C }

{ @routine $6BC6D4 DScriptSoundManagerUnloadSource }
procedure DScriptSoundManagerUnloadSource(const slibrary, ssoundname: AnsiString); stdcall;
var
  LibraryItem: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
begin
  LibraryItem := DMScript.FProject.Resources.FSoundLibraryCollection.FindName(slibrary);
  if LibraryItem <> nil then
  begin
    Sample := LibraryItem.FSoundLibrary.FSamples.GetByName(ssoundname);
    if Sample <> nil then
      Sample.SetDataSample(nil);
  end;
end;
{ @end $6BC6D4 }

{ @routine $6BC710 DScriptSoundManagerPreloadLibrary }
function DScriptSoundManagerPreloadLibrary(const slibrary: AnsiString): Boolean; stdcall;
var
  LibraryItem: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
  Index: Integer;
begin
  LibraryItem := DMScript.FProject.Resources.FSoundLibraryCollection.FindName(slibrary);
  if (LibraryItem <> nil) and (DMScript.FProject.FSoundManager.GetActiveManager <> nil) then
    for Index := LibraryItem.FSoundLibrary.Count - 1 downto 0 do
    begin
      Sample := LibraryItem.FSoundLibrary.GetSoundSample(Index);
      if Sample <> nil then
        if not DMScript.FProject.FSoundManager.GetActiveManager.IsValidSample(Sample.FDataSample) then
        begin
          DMScript.FProject.FSoundManager.GetActiveManager.InitializeSample(Sample);
          Sample.FRequested := True;
        end;
    end;
  Result := True;
end;
{ @end $6BC710 }

{ @routine $6BC7B8 DScriptSoundManagerUnloadLibrary }
procedure DScriptSoundManagerUnloadLibrary(const slibrary: AnsiString); stdcall;
var
  LibraryItem: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
  Index: Integer;
begin
  LibraryItem := DMScript.FProject.Resources.FSoundLibraryCollection.FindName(slibrary);
  if LibraryItem <> nil then
    for Index := LibraryItem.FSoundLibrary.Count - 1 downto 0 do
    begin
      Sample := LibraryItem.FSoundLibrary.GetSoundSample(Index);
      if Sample <> nil then
        Sample.SetDataSample(nil);
    end;
end;
{ @end $6BC7B8 }

{ @routine $6BC80C DScriptSoundManagerPreloadAmbientThreads }
function DScriptSoundManagerPreloadAmbientThreads: Boolean; stdcall;
var
  ThreadIndex: Integer;
  ThreadItem: TXAmbientThreadItem;
  Sample: TOSWSoundSample;
  SoundIndex: Integer;
begin
  if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
    for ThreadIndex := DMScript.FProject.GetAmbientSound.GetCount - 1 downto 0 do
    begin
      ThreadItem := DMScript.FProject.GetAmbientSound.GetItem(ThreadIndex);
      for SoundIndex := ThreadItem.FSounds.Count - 1 downto 0 do
      begin
        Sample := DMScript.FProject.GetAmbientSound.FLibrary.FSamples.GetByName(ThreadItem.FSounds.GetItems(SoundIndex).FName);
        if (Sample <> nil) and
          (not DMScript.FProject.FSoundManager.GetActiveManager.IsValidSample(Sample.FDataSample)) then
            DMScript.FProject.FSoundManager.GetActiveManager.InitializeSample(Sample);
      end;
    end;
  Result := True;
end;
{ @end $6BC80C }

{ @routine $6BC8EC DScriptSoundManagerRequestAmbientThreads }
function DScriptSoundManagerRequestAmbientThreads: Boolean; stdcall;
var
  ThreadIndex: Integer;
  ThreadItem: TXAmbientThreadItem;
  SoundIndex: Integer;
  Sample: TOSWSoundSample;
begin
  for ThreadIndex := DMScript.FProject.GetAmbientSound.GetCount - 1 downto 0 do
  begin
    ThreadItem := DMScript.FProject.GetAmbientSound.GetItem(ThreadIndex);
    for SoundIndex := ThreadItem.FSounds.Count - 1 downto 0 do
    begin
      Sample := DMScript.FProject.GetAmbientSound.FLibrary.FSamples.GetByName(ThreadItem.FSounds.GetItems(SoundIndex).FName);
      if Sample <> nil then
        Sample.FRequested := True;
    end;
  end;
  Result := True;
end;
{ @end $6BC8EC }

{ @routine $6BC970 DScriptSoundManagerUnloadAmbientThreads }
function DScriptSoundManagerUnloadAmbientThreads: Boolean; stdcall;
var
  ThreadIndex: Integer;
  ThreadItem: TXAmbientThreadItem;
  SoundIndex: Integer;
  Sample: TOSWSoundSample;
begin
  for ThreadIndex := DMScript.FProject.GetAmbientSound.GetCount - 1 downto 0 do
  begin
    ThreadItem := DMScript.FProject.GetAmbientSound.GetItem(ThreadIndex);
    for SoundIndex := ThreadItem.FSounds.Count - 1 downto 0 do
    begin
      Sample := DMScript.FProject.GetAmbientSound.FLibrary.FSamples.GetByName(ThreadItem.FSounds.GetItems(SoundIndex).FName);
      if Sample <> nil then
        Sample.SetDataSample(nil);
    end;
  end;
  Result := True;
end;
{ @end $6BC970 }

{ @routine $6BC9F8 DScriptPreloadAmbientThread }
function DScriptPreloadAmbientThread(thread: Integer): Boolean; stdcall;
var
  ThreadItem: TXAmbientThreadItem;
  Sample: TOSWSoundSample;
  SoundIndex: Integer;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
  begin
    for SoundIndex := ThreadItem.FSounds.Count - 1 downto 0 do
    begin
      Sample := DMScript.FProject.GetAmbientSound.FLibrary.FSamples.GetByName(ThreadItem.FSounds.GetItems(SoundIndex).FName);
      if (Sample <> nil) and
        (not DMScript.FProject.FSoundManager.GetActiveManager.IsValidSample(Sample.FDataSample)) then
          DMScript.FProject.FSoundManager.GetActiveManager.InitializeSample(Sample);
    end;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $6BC9F8 }

{ @routine $6BCA94 DScriptRequestAmbientThread }
function DScriptRequestAmbientThread(thread: Integer): Boolean; stdcall;
var
  ThreadItem: TXAmbientThreadItem;
  SoundIndex: Integer;
  Sample: TOSWSoundSample;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
  begin
    for SoundIndex := ThreadItem.FSounds.Count - 1 downto 0 do
    begin
      Sample := DMScript.FProject.GetAmbientSound.FLibrary.FSamples.GetByName(ThreadItem.FSounds.GetItems(SoundIndex).FName);
      if Sample <> nil then
        Sample.FRequested := True;
    end;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $6BCA94 }

{ @routine $6BCAF4 DScriptUnloadAmbientThread }
function DScriptUnloadAmbientThread(thread: Integer): Boolean; stdcall;
var
  ThreadItem: TXAmbientThreadItem;
  SoundIndex: Integer;
  Sample: TOSWSoundSample;
begin
  ThreadItem := TXAmbientThreadItem(PtrInt(thread));
  {$IFDEF LINUX}
  if IsValidObject(ThreadItem, TXAmbientThreadItem) then
  {$ELSE}
  if ThreadItem <> nil then
  {$ENDIF}
  begin
    for SoundIndex := ThreadItem.FSounds.Count - 1 downto 0 do
    begin
      Sample := DMScript.FProject.GetAmbientSound.FLibrary.FSamples.GetByName(ThreadItem.FSounds.GetItems(SoundIndex).FName);
      if Sample <> nil then
        Sample.SetDataSample(nil);
    end;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $6BCAF4 }

{ @routine $6BCB54 DScriptSetFullAmbientSoundVolume }
procedure DScriptSetFullAmbientSoundVolume(value: Single); stdcall;
var
  ThreadIndex: Integer;
  ThreadItem: TXAmbientThreadItem;
  SoundIndex: Integer;
begin
  for ThreadIndex := DMScript.FProject.GetAmbientSound.GetCount - 1 downto 0 do
  begin
    ThreadItem := DMScript.FProject.GetAmbientSound.GetItem(ThreadIndex);
    for SoundIndex := ThreadItem.FSounds.Count - 1 downto 0 do
      ThreadItem.FSounds.GetItems(SoundIndex).SetVolume(value);
  end;
end;
{ @end $6BCB54 }

{ @routine $6BCBC0 DScriptSoundManagerRequestSource }
function DScriptSoundManagerRequestSource(const slibrary, ssoundname: AnsiString): Boolean; stdcall;
var
  LibraryItem: TXSoundLibraryItem;
  Sample: TOSWSoundSample;
begin
  Result := False;
  LibraryItem := DMScript.FProject.Resources.FSoundLibraryCollection.FindName(slibrary);
  if LibraryItem <> nil then
  begin
    Sample := LibraryItem.FSoundLibrary.FSamples.GetByName(ssoundname);
    if Sample <> nil then
      Sample.FRequested := True;
  end;
end;
{ @end $6BCBC0 }

// @unit-initialization $6BCC30
// @unit-finalization $6BCC00
initialization
finalization
end.
