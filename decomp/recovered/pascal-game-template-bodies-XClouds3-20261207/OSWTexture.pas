unit OSWTexture;

{ TOSWMaterial (VMT 0x4E8AC4, parent OSWMisc.TOSWUpdateAbleObject) of the native unit OSWTexture (IDR unit name), the
  port of GLScene TGLMaterial, as far as the XClouds v3 revision needs it: the setters of FaceCulling (0x4EF2A0) and
  MaterialOptions (0x4EF140), installed boundaries (owner decision V1; GLScene names, round 315's reading of the
  methods in MAP order). The enumerations are GLScene's (TFaceCulling, TMaterialOption); they have no TypeInfo in the
  game image and only their values reach it (fcNoCull = 2, [moNoLighting] = the byte 02). Own fields and the other
  methods are outside this description. }

interface

uses OSWMisc;

type
  TFaceCulling = (fcBufferDefault, fcCull, fcNoCull);
  TMaterialOption = (moIgnoreFog, moNoLighting);
  TMaterialOptions = set of TMaterialOption;

  TOSWMaterial = class(TOSWUpdateAbleObject)
  public
    procedure dep_004EF140(const Val: TMaterialOptions);   { SetMaterialOptions }
    procedure dep_004EF2A0(const Val: TFaceCulling);       { SetFaceCulling }
    property MaterialOptions: TMaterialOptions write dep_004EF140;
    property FaceCulling: TFaceCulling write dep_004EF2A0;
  end;

implementation

procedure TOSWMaterial.dep_004EF140(const Val: TMaterialOptions); begin end;
procedure TOSWMaterial.dep_004EF2A0(const Val: TFaceCulling); begin end;

end.
