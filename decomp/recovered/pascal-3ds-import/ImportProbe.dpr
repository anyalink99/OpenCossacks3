library ImportProbe;
uses
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
 C3MeshGeometry in '..\pascal-mesh-geometry\C3MeshGeometry.pas',
 C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
 C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',
 C3MeshDerived in '..\pascal-mesh-geometry\C3MeshDerived.pas',
 C3ImportNative,
 C3ImportSlots,
 C3Import3DS;
var Keep:array[0..4]of Pointer;
procedure Retain;
begin Keep[0]:=@TOSW3DSVectorFile.LoadFromStream;Keep[1]:=Pointer(TOSW3DSVectorFile);Keep[2]:=@TOSW3DSVectorFile.Capabilities;Keep[3]:=Pointer(TImportOwner);Keep[4]:=Pointer(TImportNormalizer);end;
exports Retain;
begin Retain;end.
