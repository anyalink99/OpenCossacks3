unit x64_ModRm;

interface

uses x64_Registers;

type
  TX64_ModRM_Type = (x64modrm_TypeNone, x64modrm_Type0, x64modrm_Type1, x64modrm_Type2, x64modrm_Type3,
    x64modrm_Type4, x64modrm_Type5, x64modrm_Type6, x64modrm_Type7, x64modrm_TypeR, x64modrm_TypeAdd); // @size $01
  TX64_ModRM_Mod = (x64modrm_Mod0, x64modrm_Mod1, x64modrm_Mod2, x64modrm_Mod3); // @size $01
  TX64_ModRM = packed object // @size $03
    Mode: TX64_ModRM_Mod; // @offset $00
    RegisterCode: TX64_RegisterCode; // @offset $01
    AddressCode: TX64_RegisterCode; // @offset $02
    procedure Reset; // @addr $52137C
    function AsByte: Byte; // @addr $521388
  end;

implementation

{ @routine $52137C TX64_ModRM_Reset }
procedure TX64_ModRM.Reset;
begin
  Mode := x64modrm_Mod0;
  RegisterCode := x64reg_Code0;
  AddressCode := x64reg_Code0;
end;
{ @end $52137C }

{ @routine $521388 TX64_ModRM_AsByte }
function TX64_ModRM.AsByte: Byte;
begin
  Result := (Ord(Mode) shl 6) or (Ord(RegisterCode) shl 3) or Ord(AddressCode);
end;
{ @end $521388 }

// @unit-initialization $5213D0
// @unit-finalization $5213A0
initialization
finalization
end.
