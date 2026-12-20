unit x64_Library;
{$I oc3.inc}

{ Classes of the native unit x64_Library declared by the twentieth class witness route (class-metadata-witness-20, META14).
  TX64_Library: the PACKAGEINFO unit x64_Library of its name (segment _Unit369, no other unit evidence);
  TX64_LibMnemonics: a segment mate of TX64_Library.
  The unit name is the PACKAGEINFO unit of the class name (extension of Q-ANONJ2-1). Own fields are evidenced by
  installed game code (declarations.json); the methods stay native. }

interface

uses dsCommon;

type
  TX64_Library = class(TObject)
  private
    FLibMnemonics: TDSList;                      { 04 }
  end;

  TX64_LibMnemonics = class(TObject)
  private
    FName: string;                               { 04 }
    FMnemonics: TDSList;                         { 08 }
  end;

  TX64_ModRM_Type = (x64modrm_TypeNone, x64modrm_Type0, x64modrm_Type1, x64modrm_Type2, x64modrm_Type3,
    x64modrm_Type4, x64modrm_Type5, x64modrm_Type6, x64modrm_Type7, x64modrm_TypeR, x64modrm_TypeAdd);
  TX64_Prefix = (
    x64pref_OperSize, x64pref_AddrSize, x64pref_CS, x64pref_DS, x64pref_ES,
    x64pref_FS, x64pref_GS, x64pref_SS, x64pref_Lock, x64pref_Rep, x64pref_RepEq,
    x64pref_RepNEq, x64Pref_RexW, x64Pref_RexR, x64Pref_RexX, x64Pref_RexB);
  TX64_Prefixes = set of TX64_Prefix;

  TX64_ArgInfo = packed record
    Kind: Byte;
    DataType: Byte;
    Member1185: Byte;
    Sign: Byte;
    Member1127: Byte;
    Registers: Byte;
  end;

  TX64_Mnemonic = class(TObject)
  private
    FParent: TX64_LibMnemonics;                  { 04 }
    FModRM: TX64_ModRM_Type;                     { 08 }
    FPrefixes: TX64_Prefixes;                    { 09 }
    FEscapeByte: Byte;                           { 0B }
    FOpcode: Byte;                               { 0C }
    FFirstOperand: TX64_ArgInfo;                 { 0D }
    FSecondOperand: TX64_ArgInfo;                { 13 }
  end;

implementation

end.
