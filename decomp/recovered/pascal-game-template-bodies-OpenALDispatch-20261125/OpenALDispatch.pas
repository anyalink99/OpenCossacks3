unit OpenALDispatch;

interface

uses Windows;

type
  TExtensionResolver = function(Name: PAnsiChar): Pointer; cdecl;

var
  LoadedModule: HMODULE;
  ExtensionResolver: TExtensionResolver;
  EntryalEnable: Pointer;
  EntryalDisable: Pointer;
  EntryalIsEnabled: Pointer;
  EntryalHint: Pointer;
  EntryalGetBooleanv: Pointer;
  EntryalGetIntegerv: Pointer;
  EntryalGetFloatv: Pointer;
  EntryalGetDoublev: Pointer;
  EntryalGetString: Pointer;
  EntryalGetBoolean: Pointer;
  EntryalGetInteger: Pointer;
  EntryalGetFloat: Pointer;
  EntryalGetDouble: Pointer;
  EntryalGetError: Pointer;
  EntryalIsExtensionPresent: Pointer;
  EntryalGetEnumValue: Pointer;
  EntryalListenerf: Pointer;
  EntryalListener3f: Pointer;
  EntryalListenerfv: Pointer;
  EntryalListeneri: Pointer;
  EntryalListener3i: Pointer;
  EntryalListeneriv: Pointer;
  EntryalGetListeneriv: Pointer;
  EntryalGetListenerfv: Pointer;
  EntryalGenSources: Pointer;
  EntryalDeleteSources: Pointer;
  EntryalIsSource: Pointer;
  EntryalSourcei: Pointer;
  EntryalSource3i: Pointer;
  EntryalSourceiv: Pointer;
  EntryalSourcef: Pointer;
  EntryalSource3f: Pointer;
  EntryalSourcefv: Pointer;
  EntryalGetSourcei: Pointer;
  EntryalGetSource3i: Pointer;
  EntryalGetSourceiv: Pointer;
  EntryalGetSourcef: Pointer;
  EntryalGetSource3f: Pointer;
  EntryalGetSourcefv: Pointer;
  EntryalSourcePlay: Pointer;
  EntryalSourcePause: Pointer;
  EntryalSourceStop: Pointer;
  EntryalSourceRewind: Pointer;
  EntryalSourcePlayv: Pointer;
  EntryalSourceStopv: Pointer;
  EntryalSourceRewindv: Pointer;
  EntryalSourcePausev: Pointer;
  EntryalGenBuffers: Pointer;
  EntryalDeleteBuffers: Pointer;
  EntryalIsBuffer: Pointer;
  EntryalBufferData: Pointer;
  EntryalBufferi: Pointer;
  EntryalBuffer3i: Pointer;
  EntryalBufferiv: Pointer;
  EntryalBufferf: Pointer;
  EntryalBuffer3f: Pointer;
  EntryalBufferfv: Pointer;
  EntryalGetBufferi: Pointer;
  EntryalGetBuffer3i: Pointer;
  EntryalGetBufferiv: Pointer;
  EntryalGetBufferf: Pointer;
  EntryalGetBuffer3f: Pointer;
  EntryalGetBufferfv: Pointer;
  EntryalSourceQueueBuffers: Pointer;
  EntryalSourceUnqueueBuffers: Pointer;
  EntryalDistanceModel: Pointer;
  EntryalDopplerFactor: Pointer;
  EntryalDopplerVelocity: Pointer;
  EntryalSpeedOfSound: Pointer;
  EntryalcCreateContext: Pointer;
  EntryalcMakeContextCurrent: Pointer;
  EntryalcProcessContext: Pointer;
  EntryalcSuspendContext: Pointer;
  EntryalcDestroyContext: Pointer;
  EntryalcGetError: Pointer;
  EntryalcGetCurrentContext: Pointer;
  EntryalcOpenDevice: Pointer;
  EntryalcCloseDevice: Pointer;
  EntryalcIsExtensionPresent: Pointer;
  EntryalcGetProcAddress: Pointer;
  EntryalcGetEnumValue: Pointer;
  EntryalcGetContextsDevice: Pointer;
  EntryalcGetString: Pointer;
  EntryalcGetIntegerv: Pointer;
  EntryalcCaptureOpenDevice: Pointer;
  EntryalcCaptureCloseDevice: Pointer;
  EntryalcCaptureStart: Pointer;
  EntryalcCaptureStop: Pointer;
  EntryalcCaptureSamples: Pointer;

function ResolveExport(Name: PAnsiChar): Pointer;
function LoadOpenAL(FileName: AnsiString): Boolean;

implementation

function ResolveExport(Name: PAnsiChar): Pointer;
begin
  Result := nil;
  if Assigned(ExtensionResolver) then
    Result := ExtensionResolver(Name);
  if Result = nil then
    Result := Windows.GetProcAddress(LoadedModule, Name);
end;

function LoadOpenAL(FileName: AnsiString): Boolean;
begin
  try
    Result := False;
    if LoadedModule <> 0 then
      Windows.FreeLibrary(LoadedModule);
    LoadedModule := Windows.LoadLibraryA(PAnsiChar(FileName));
    @ExtensionResolver := Windows.GetProcAddress(LoadedModule, 'alGetProcAddress');
    if LoadedModule <> 0 then
    begin
      EntryalEnable := ResolveExport('alEnable');
      EntryalDisable := ResolveExport('alDisable');
      EntryalIsEnabled := ResolveExport('alIsEnabled');
      EntryalHint := ResolveExport('alHint');
      EntryalGetBooleanv := ResolveExport('alGetBooleanv');
      EntryalGetIntegerv := ResolveExport('alGetIntegerv');
      EntryalGetFloatv := ResolveExport('alGetFloatv');
      EntryalGetDoublev := ResolveExport('alGetDoublev');
      EntryalGetString := ResolveExport('alGetString');
      EntryalGetBoolean := ResolveExport('alGetBoolean');
      EntryalGetInteger := ResolveExport('alGetInteger');
      EntryalGetFloat := ResolveExport('alGetFloat');
      EntryalGetDouble := ResolveExport('alGetDouble');
      EntryalGetError := ResolveExport('alGetError');
      EntryalIsExtensionPresent := ResolveExport('alIsExtensionPresent');
      EntryalGetEnumValue := ResolveExport('alGetEnumValue');
      EntryalListenerf := ResolveExport('alListenerf');
      EntryalListener3f := ResolveExport('alListener3f');
      EntryalListenerfv := ResolveExport('alListenerfv');
      EntryalListeneri := ResolveExport('alListeneri');
      EntryalListener3i := ResolveExport('alListener3i');
      EntryalListeneriv := ResolveExport('alListeneriv');
      EntryalGetListeneriv := ResolveExport('alGetListeneriv');
      EntryalGetListenerfv := ResolveExport('alGetListenerfv');
      EntryalGenSources := ResolveExport('alGenSources');
      EntryalDeleteSources := ResolveExport('alDeleteSources');
      EntryalIsSource := ResolveExport('alIsSource');
      EntryalSourcei := ResolveExport('alSourcei');
      EntryalSource3i := ResolveExport('alSource3i');
      EntryalSourceiv := ResolveExport('alSourceiv');
      EntryalSourcef := ResolveExport('alSourcef');
      EntryalSource3f := ResolveExport('alSource3f');
      EntryalSourcefv := ResolveExport('alSourcefv');
      EntryalGetSourcei := ResolveExport('alGetSourcei');
      EntryalGetSource3i := ResolveExport('alGetSource3i');
      EntryalGetSourceiv := ResolveExport('alGetSourceiv');
      EntryalGetSourcef := ResolveExport('alGetSourcef');
      EntryalGetSource3f := ResolveExport('alGetSource3f');
      EntryalGetSourcefv := ResolveExport('alGetSourcefv');
      EntryalSourcePlay := ResolveExport('alSourcePlay');
      EntryalSourcePause := ResolveExport('alSourcePause');
      EntryalSourceStop := ResolveExport('alSourceStop');
      EntryalSourceRewind := ResolveExport('alSourceRewind');
      EntryalSourcePlayv := ResolveExport('alSourcePlayv');
      EntryalSourceStopv := ResolveExport('alSourceStopv');
      EntryalSourceRewindv := ResolveExport('alSourceRewindv');
      EntryalSourcePausev := ResolveExport('alSourcePausev');
      EntryalGenBuffers := ResolveExport('alGenBuffers');
      EntryalDeleteBuffers := ResolveExport('alDeleteBuffers');
      EntryalIsBuffer := ResolveExport('alIsBuffer');
      EntryalBufferData := ResolveExport('alBufferData');
      EntryalBufferi := ResolveExport('alBufferi');
      EntryalBuffer3i := ResolveExport('alBuffer3i');
      EntryalBufferiv := ResolveExport('alBufferiv');
      EntryalBufferf := ResolveExport('alBufferf');
      EntryalBuffer3f := ResolveExport('alBuffer3f');
      EntryalBufferfv := ResolveExport('alBufferfv');
      EntryalGetBufferi := ResolveExport('alGetBufferi');
      EntryalGetBuffer3i := ResolveExport('alGetBuffer3i');
      EntryalGetBufferiv := ResolveExport('alGetBufferiv');
      EntryalGetBufferf := ResolveExport('alGetBufferf');
      EntryalGetBuffer3f := ResolveExport('alGetBuffer3f');
      EntryalGetBufferfv := ResolveExport('alGetBufferfv');
      EntryalSourceQueueBuffers := ResolveExport('alSourceQueueBuffers');
      EntryalSourceUnqueueBuffers := ResolveExport('alSourceUnqueueBuffers');
      EntryalDistanceModel := ResolveExport('alDistanceModel');
      EntryalDopplerFactor := ResolveExport('alDopplerFactor');
      EntryalDopplerVelocity := ResolveExport('alDopplerVelocity');
      EntryalSpeedOfSound := ResolveExport('alSpeedOfSound');
      EntryalcCreateContext := ResolveExport('alcCreateContext');
      EntryalcMakeContextCurrent := ResolveExport('alcMakeContextCurrent');
      EntryalcProcessContext := ResolveExport('alcProcessContext');
      EntryalcSuspendContext := ResolveExport('alcSuspendContext');
      EntryalcDestroyContext := ResolveExport('alcDestroyContext');
      EntryalcGetError := ResolveExport('alcGetError');
      EntryalcGetCurrentContext := ResolveExport('alcGetCurrentContext');
      EntryalcOpenDevice := ResolveExport('alcOpenDevice');
      EntryalcCloseDevice := ResolveExport('alcCloseDevice');
      EntryalcIsExtensionPresent := ResolveExport('alcIsExtensionPresent');
      EntryalcGetProcAddress := ResolveExport('alcGetProcAddress');
      EntryalcGetEnumValue := ResolveExport('alcGetEnumValue');
      EntryalcGetContextsDevice := ResolveExport('alcGetContextsDevice');
      EntryalcGetString := ResolveExport('alcGetString');
      EntryalcGetIntegerv := ResolveExport('alcGetIntegerv');
      EntryalcCaptureOpenDevice := ResolveExport('alcCaptureOpenDevice');
      EntryalcCaptureCloseDevice := ResolveExport('alcCaptureCloseDevice');
      EntryalcCaptureStart := ResolveExport('alcCaptureStart');
      EntryalcCaptureStop := ResolveExport('alcCaptureStop');
      EntryalcCaptureSamples := ResolveExport('alcCaptureSamples');
      Result := True;
    end;
  except
  end;
end;

end.
