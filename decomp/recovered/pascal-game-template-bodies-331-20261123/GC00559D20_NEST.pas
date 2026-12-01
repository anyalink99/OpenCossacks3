unit GC00559D20_NEST;
{ OSWTexture colour constants (GLScene GLTexture clrGray20/clrGray80/clrTransparent), read by the OSW units
  through imported-data cells ($G+: 0x8FCAC0, 0x8FBD2C, 0x8FCC94) }
interface
type
  TColorVector = array[0..3] of Single;
var
  dep_008F58BC: TColorVector;   { clrTransparent }
  dep_008F58DC: TColorVector;   { clrGray20 }
  dep_008F58FC: TColorVector;   { clrGray80 }
implementation
end.
