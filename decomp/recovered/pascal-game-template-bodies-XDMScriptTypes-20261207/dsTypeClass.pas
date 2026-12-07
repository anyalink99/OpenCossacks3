unit dsTypeClass;

{ TDSTypeClass (VMT 0x51D7A4, parent dsBase.TDSTypeCompileBase, size 0x6C) in its unit dsTypeClass: the image's
  PACKAGEINFO lists dsTypeClass (index 247), no IDR-named or otherwise evidenced segment carries it, and the class name
  is T + the unit name (coordinator decision Q-ANONJ2-1 applied to a fourth unit; IDR places the constructor 0x51D888
  in _Unit178). The class reference binds by the TC<VMT-76 slot> name (0x51D758). Own fields (60..6B) and the other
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
