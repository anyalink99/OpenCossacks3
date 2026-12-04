unit OSWTexture;

{ XObjectEffect revision companion: the OSW fork of GLScene's GLTexture as far as this layer needs it, the two
  enumerations of GLScene's GLTexture that TXLifeColorEffect stores (fields BlendingMode and FaceCulling). Both have
  TypeInfo in the image that names this unit and the elements: TBlendingMode 0x4E87CC (bmOpaque .. bmModulate, 6
  elements) and TFaceCulling 0x4E8844 (fcBufferDefault, fcCull, fcNoCull). }

interface

type
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);

  TFaceCulling = (fcBufferDefault, fcCull, fcNoCull);

implementation

end.
