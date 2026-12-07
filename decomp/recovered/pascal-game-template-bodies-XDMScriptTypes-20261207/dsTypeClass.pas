unit dsTypeClass;

{ TDSTypeClass (VMT 0x51D7A4, parent dsBase.TDSTypeCompileBase, size 0x6C) in its unit dsTypeClass. The unit name
  comes from the PACKAGEINFO name match only: the image's PACKAGEINFO lists dsTypeClass (index 247), no IDR-named or
  otherwise evidenced segment carries it, and the class name is T + the unit name (coordinator decision 2026-12-07 on
  LIT15/COORD.md). The order check of Q-ANONJ2-1 does NOT hold here: PACKAGEINFO has dsTypeString 246 < dsTypeClass
  247 < dsProgram 248, while the image has the VMTs of TDSProgram 0x51CAFC < TDSTypeClass 0x51D7A4 < TDSTypeString
  0x51DD8C (IDR: TDSTypeClass.Create in _Unit178, TDSProgram.Create in _Unit186). The name does not reach the image
  (no RTTI). The class reference binds by the TC<VMT-76 slot> name (0x51D758). Own fields (60..6B) and the other
  methods are outside this description (member-less type stub, owner decision Q-META6-1 A, with the constructor as a
  boundary, owner decision V1): the constructor 0x51D888 takes the name, the flags (a 4-byte set), the owner, the
  kind byte and the parent type (ds-scope-factories CreateClass). }

interface

uses dsBase;

type
  TDSFunctionFlags = set of 0..31;

  TC0051D758 = class(TDSTypeCompileBase)
  public
    constructor dep_0051D888(const Name: string; Flags: TDSFunctionFlags; AOwner: TDSBaseObject; Kind: Byte;
      Parent: TDSTypeBase);
  end;
  TDSTypeClass = TC0051D758;

implementation

constructor TC0051D758.dep_0051D888(const Name: string; Flags: TDSFunctionFlags; AOwner: TDSBaseObject; Kind: Byte;
  Parent: TDSTypeBase); begin end;

end.
