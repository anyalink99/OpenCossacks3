unit XSpacePartition;

interface

uses Wave4Part4Base;

type
  TXSpacePartitionAxis = (spaX, spaY, spaZ);
  TXSpacePartitionRenderMode = (
    sprmNoVisibilityCulling, sprmVisibilityCulling, sprmObjectBasedVisibilityCulling
  );
  TXSpacePartitionProgressMode = (sppmNone, sppmFullList, sppmVisibledList);
  TDeclType1228 = procedure of object;
  TXSpaceChange = procedure(child: TObject; oldMinX, oldMinY, oldMaxX, oldMaxY: Integer) of object;

  TXSpacePartition = class;

  TXSpaceSector = class(TPersistentObjectList)
  public
    FPartition: TXSpacePartition;
    FCellX: Integer;
    FCellY: Integer;
    FField0393: Boolean;
    FProgressEnabled: Boolean;
    FCollisionCount: Integer;
    FField0394: Integer;
    FRenderStamp: Integer;
    FCachedX: Single;
    FCachedY: Single;
    FRect: TXFloatRect;
    FField0263: TXFloatRect;
  end;

  TXSpacePartition = class(TOSWBaseSceneObject)
  public
    FProject: TObject;
    FColumns: Integer;
    FRows: Integer;
    FWidth: Single;
    FHeight: Single;
    FCellWidth: Single;
    FCellHeight: Single;
    FSectors: array of array of TXSpaceSector;
    FField0787: TPersistentObjectList;
    FPending: TPersistentObjectList;
    FMinColumn: Integer;
    FMinRow: Integer;
    FMaxColumn: Integer;
    FMaxRow: Integer;
    FField0282: Integer;
    FField0283: Integer;
    FField0280: Integer;
    FField0281: Integer;
    FField1009: TQuad;
    FField0285: TQuad;
    FProgressMode: TXSpacePartitionProgressMode;
    FVisibilityCulling: TXSpacePartitionRenderMode;
    FShowGrid: Boolean;
    FField0382: TXSpacePartitionAxis;
    FField0998: TXSpacePartitionAxis;
    FAxisX: Byte;
    FAxisY: Byte;
    FRenderStamp: Integer;
    FField0976: Integer;
    FField0784: TPersistentObjectList;
    FField0783: TObject;
    FSorting: Boolean;
    FField0254: TDeclType1228;
    FField0255: TDeclType1228;
    FRenderEvent: TDirectRenderEvent;
    FField0256: TDeclType1228;
    FField0552: TXSpaceChange;
    FUniqueObjects: TPersistentObjectList;
    FField0970: Integer;
    FField0971: Integer;
    FField0989: Boolean;
    FField0527: TObject;
    FField0284: TObject;
    FField0770: TObject;
    FField0264: TObject;
    FField0265: TObject;
    FField1007: TPersistentObjectList;
    FField1008: TObject;
    FField0170: Integer;
    FRenderChildren: TPersistentObjectList;
    FField0565: TObject;
    FField0685: TObject;
    FField0214: TObject;
    FField0213: TObject;
    FField1006: Single;
    FField0668: TPersistentObjectList;
    FField0224: TPersistentObjectList;
  end;

implementation

end.
