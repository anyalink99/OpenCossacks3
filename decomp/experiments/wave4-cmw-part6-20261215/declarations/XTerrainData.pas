unit XTerrainData;

interface

uses Classes, OSWParents, XCliff;

type
  TXTerrainData = class(TObject)
  public
    Width: Integer;
    Height: Integer;
    BlockSize: Integer;
    FReserved10: Cardinal;
    Surfaces: array of array of TXTileInf;
    Heights: array of array of Single;
    Member0034: array of array of TXMinMaxQuadInf;
    Cliffs: array of array of TXCliffInf;
    MinHeight: Single;
    MaxHeight: Single;
    BoundsValid: Boolean;
    Objects: array of array of TXCliffProxy;
    Member1094: array of array of TXWaterProxy;
    OnChange: TNotifyEvent;
    OnCellChange: TTerrainDataChangeQuadEvent;
    Member1036: Pointer;
    Member1216: Boolean;
    TextureTarget: Cardinal;
    TextureMode: TXHMapGenTex;
    Member1038: TObject;
    TextureWidth: Integer;
    TextureHeight: Integer;
    TextureSize: Integer;
  end;

implementation

end.
