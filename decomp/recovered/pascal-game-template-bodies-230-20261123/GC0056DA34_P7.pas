unit GC0056DA34_P7;
interface
type
  { FMOD 3 FSOUND_REVERB_PROPERTIES (30 dwords, 120 bytes) }
  TFSoundReverbProperties = record
    Environment: Cardinal;
    EnvSize, EnvDiffusion: Single;
    Room, RoomHF, RoomLF: Integer;
    DecayTime, DecayHFRatio, DecayLFRatio: Single;
    Reflections: Integer;
    ReflectionsDelay: Single;
    ReflectionsPan: array[0..2] of Single;
    Reverb: Integer;
    ReverbDelay: Single;
    ReverbPan: array[0..2] of Single;
    EchoTime, EchoDepth, ModulationTime, ModulationDepth, AirAbsorptionHF: Single;
    HFReference, LFReference, RoomRolloffFactor, Diffusion, Density: Single;
    Flags: Cardinal;
  end;
var
  { FSOUND_Reverb_SetProperties, loaded from fmod.dll }
  dep_00903388: function(const Prop: TFSoundReverbProperties): ByteBool; stdcall;
  { the FSOUND_PRESET_* environment presets, in TOSWSMFMOD.Environment order }
  dep_008F6330: TFSoundReverbProperties;
  dep_008F63A8: TFSoundReverbProperties;
  dep_008F6420: TFSoundReverbProperties;
  dep_008F6498: TFSoundReverbProperties;
  dep_008F6510: TFSoundReverbProperties;
  dep_008F6588: TFSoundReverbProperties;
  dep_008F6600: TFSoundReverbProperties;
  dep_008F6678: TFSoundReverbProperties;
  dep_008F66F0: TFSoundReverbProperties;
  dep_008F6768: TFSoundReverbProperties;
  dep_008F67E0: TFSoundReverbProperties;
  dep_008F6858: TFSoundReverbProperties;
  dep_008F68D0: TFSoundReverbProperties;
  dep_008F6948: TFSoundReverbProperties;
  dep_008F69C0: TFSoundReverbProperties;
  dep_008F6A38: TFSoundReverbProperties;
  dep_008F6AB0: TFSoundReverbProperties;
  dep_008F6B28: TFSoundReverbProperties;
  dep_008F6BA0: TFSoundReverbProperties;
  dep_008F6C18: TFSoundReverbProperties;
  dep_008F6C90: TFSoundReverbProperties;
  dep_008F6D08: TFSoundReverbProperties;
  dep_008F6D80: TFSoundReverbProperties;
  dep_008F6DF8: TFSoundReverbProperties;
  dep_008F6E70: TFSoundReverbProperties;
  dep_008F6EE8: TFSoundReverbProperties;
implementation
end.
