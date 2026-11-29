unit GB0056EE64;
interface
type
TGPA = function(P: PChar): Pointer; cdecl;
TB1 = function(P: PChar): Boolean; cdecl;
TF1 = function: Pointer; cdecl;
TF2 = function(P: Pointer): Pointer; cdecl;
TB2 = function(P: Pointer; S: PChar): Boolean; cdecl;
var
  dep_008F6F60: Integer;
  dep_009034A8: TB1;
  dep_009034AC: TGPA;
  dep_009034B0: TGPA;
  dep_0090359C: TF1;
  dep_009035A0: TF2;
  dep_009035B0: TB2;
  dep_009035D8: Pointer;
  dep_009035DC: Pointer;
  dep_009035E0: Pointer;
  dep_009035E4: Pointer;
  dep_009035E8: Pointer;
  dep_009035EC: Pointer;
  dep_009035F0: Pointer;
  dep_009035F4: Pointer;
  dep_009035F8: Pointer;
  dep_009035FC: Pointer;
  dep_00903600: Pointer;
  dep_00903604: Pointer;
  dep_00903608: Pointer;
  dep_0090360C: Pointer;
  dep_00903610: Pointer;
  dep_00903614: Pointer;
  dep_00903618: Pointer;
  dep_0090361C: Pointer;
  dep_00903620: Pointer;
  dep_00903624: Pointer;
  dep_00903628: Pointer;
  dep_0090362C: Pointer;
  dep_00903630: Pointer;
  dep_00903634: Pointer;
  dep_00903638: Pointer;
  dep_0090363C: Pointer;
  dep_00903640: Pointer;
  dep_00903644: Pointer;
  dep_00903648: Pointer;
  dep_0090364C: Pointer;
  dep_00903650: Pointer;
  dep_00903654: Pointer;
  dep_00903658: Pointer;
  dep_0090365C: Pointer;
  dep_00903660: Pointer;
  dep_00903664: Pointer;
  dep_00903668: Pointer;
  dep_0090366C: Pointer;
  dep_00903670: Pointer;
  dep_00903674: Pointer;
  dep_00903678: Pointer;
  dep_0090367C: Pointer;
function dep_0056E2AC(P: PChar): Pointer;
procedure sub_0056EE64;
implementation
function dep_0056E2AC(P: PChar): Pointer; begin Result := nil; end;
procedure sub_0056EE64;
begin
  try
    if dep_008F6F60 <> 0 then
    begin
      if dep_009034A8('EAX2.0') then
      begin
        dep_009035D8 := dep_0056E2AC('EAXSet');
        dep_009035DC := dep_0056E2AC('EAXGet');
      end;
      if dep_009034A8('EAX-RAM') then
      begin
        dep_009035F4 := dep_009034AC('EAXSetBufferMode');
        dep_009035F8 := dep_009034AC('EAXGetBufferMode');
        dep_009035E0 := dep_009034B0('AL_EAX_RAM_SIZE');
        dep_009035E4 := dep_009034B0('AL_EAX_RAM_FREE');
        dep_009035E8 := dep_009034B0('AL_STORAGE_AUTOMATIC');
        dep_009035EC := dep_009034B0('AL_STORAGE_HARDWARE');
        dep_009035F0 := dep_009034B0('AL_STORAGE_ACCESSIBLE');
      end;
      if dep_009035B0(dep_009035A0(dep_0090359C), 'ALC_EXT_EFX') then
      begin
        dep_009035FC := dep_009034AC('alGenEffects');
        dep_00903600 := dep_009034AC('alDeleteEffects');
        dep_00903604 := dep_009034AC('alIsEffect');
        dep_00903608 := dep_009034AC('alEffecti');
        dep_0090360C := dep_009034AC('alEffectiv');
        dep_00903610 := dep_009034AC('alEffectf');
        dep_00903614 := dep_009034AC('alEffectfv');
        dep_00903618 := dep_009034AC('alGetEffecti');
        dep_0090361C := dep_009034AC('alGetEffectiv');
        dep_00903620 := dep_009034AC('alGetEffectf');
        dep_00903624 := dep_009034AC('alGetEffectfv');
        dep_00903628 := dep_009034AC('alGenFilters');
        dep_0090362C := dep_009034AC('alDeleteFilters');
        dep_00903630 := dep_009034AC('alIsFilter');
        dep_00903634 := dep_009034AC('alFilteri');
        dep_00903638 := dep_009034AC('alFilteriv');
        dep_0090363C := dep_009034AC('alFilterf');
        dep_00903640 := dep_009034AC('alFilterfv');
        dep_00903644 := dep_009034AC('alGetFilteri');
        dep_00903648 := dep_009034AC('alGetFilteriv');
        dep_0090364C := dep_009034AC('alGetFilterf');
        dep_00903650 := dep_009034AC('alGetFilterfv');
        dep_00903654 := dep_009034AC('alGenAuxiliaryEffectSlots');
        dep_00903658 := dep_009034AC('alDeleteAuxiliaryEffectSlots');
        dep_0090365C := dep_009034AC('alIsAuxiliaryEffectSlot');
        dep_00903660 := dep_009034AC('alAuxiliaryEffectSloti');
        dep_00903664 := dep_009034AC('alAuxiliaryEffectSlotiv');
        dep_00903668 := dep_009034AC('alAuxiliaryEffectSlotf');
        dep_0090366C := dep_009034AC('alAuxiliaryEffectSlotfv');
        dep_00903670 := dep_009034AC('alGetAuxiliaryEffectSloti');
        dep_00903674 := dep_009034AC('alGetAuxiliaryEffectSlotiv');
        dep_00903678 := dep_009034AC('alGetAuxiliaryEffectSlotf');
        dep_0090367C := dep_009034AC('alGetAuxiliaryEffectSlotfv');
      end;
    end;
  except
  end;
end;
end.
