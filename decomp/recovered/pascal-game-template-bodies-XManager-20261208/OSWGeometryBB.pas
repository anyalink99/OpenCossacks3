unit OSWGeometryBB;
{ XManager revision companion (wave 14 ANON17): the homogeneous bounding box type of the OSW fork's geometry unit, as
  the legacy recovered unit decomp/recovered/pascal/OSWGeometryBB.pas declares it (GLScene GeometryBB's
  THmgBoundingBox, eight TVector corners, 128 B). It is the type of TXBrushPickInfo.FBox (XBrush): the native brush
  copies the 128-B corner block filled by its pick iterator 0x743ED8 (OSW bounding box routines 0x4C4E40, 0x4C5304,
  0x4C4DD8) into the record whole (rep movsd 32 dwords at 0x742FBF and its siblings). The rest of the unit is outside
  this description; nothing of it is installed from this layer. }
interface
uses OSWVectorTypes;
type
  THmgBoundingBox = array[0..7] of TVector;
implementation
end.
