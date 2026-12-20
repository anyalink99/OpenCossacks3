unit OSWBaseMeshSilhouette;
{$I oc3.inc}

{ Classes of the native unit OSWBaseMeshSilhouette declared by the twenty-fourth class witness route (class-metadata-witness-24, META17).
  The mesh connectivity of the native unit OSWBaseMeshSilhouette (IDR segment _Unit111; unit name by the owner
  decision Q-META14-2 of 2026-12-05: GLScene's GLBaseMeshSilhouette with GL -> OSW, a free PACKAGEINFO unit name,
  whose TFaceGroupConnectivity / TGLBaseMeshConnectivity cover the segment); field names and types of GLScene's
  declarations, offsets and widths evidenced by the installed methods and (Q-META17-3) the segment's unit routines.
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWPersistentClasses, OSWScene, OSWSilhouette, OSWVectorFileObjects;

type
  TFaceGroupConnectivity = class(TConnectivity)
  private
    FMeshObject: TPersistentObject;              { 24 TMeshObject }
    FOwnsVertices: Boolean;                      { 28 }
  end;

  TOSWBaseMeshConnectivity = class(TBaseConnectivity)
  private
    FGLBaseMesh: TOSWBaseMesh;      { 08 TOSWBaseMesh }
    FFaceGroupConnectivityList: TList;           { 0C }
  end;

implementation

end.
