unit OSWSilhouette;
{$I oc3.inc}

{ Classes of the native unit OSWSilhouette declared by the twenty-fourth class witness route (class-metadata-witness-24, META17).
  The silhouette connectivity of the native unit OSWSilhouette (IDR segment _Unit103; unit name by the owner decision
  Q-META14-2 of 2026-12-05: GLScene's GLSilhouette with GL -> OSW, a free PACKAGEINFO unit name, whose TGLSilhouette
  / TBaseConnectivity / TConnectivity cover the segment); field names and types of GLScene's declarations, offsets
  and widths evidenced by the installed methods.
  Only the layout is described: the methods stay native. }

interface

uses OSWVectorLists;

type
  TBaseConnectivity = class(TObject)
  private
    FPrecomputeFaceNormal: Boolean;              { 04 }
  end;

  TConnectivity = class(TBaseConnectivity)
  private
    FEdgeVertices: TIntegerList;                 { 08 }
    FEdgeFaces: TIntegerList;                    { 0C }
    FFaceVisible: TByteList;                     { 10 }
    FFaceVertexIndex: TIntegerList;              { 14 }
    FFaceNormal: TAffineVectorList;              { 18 }
    FVertexMemory: TIntegerList;                 { 1C }
    FVertices: TAffineVectorList;                { 20 }
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): GLScene counterpart unit. }
  TOSWSilhouette = class(TObject)
  private
    FVertices: TBaseVectorList; { 04 }
    FIndices: TIntegerList; { 08 }
    FCapIndices: TIntegerList; { 0C }
    FParameters: array[0..6] of Integer; { 10 }
  end;



implementation

end.
