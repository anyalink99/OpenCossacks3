unit C3TerrainTypes;
interface
type
 TVec4=record X,Y,Z,W:Single;end;
 TCell=packed record A,B,C:Integer;Dirty:Boolean;end;PCell=^TCell;
 TTile=record Material:Integer;Flag:Byte;Extra:TVec4;end;PTile=^TTile;
 TBlock=record A,B:Integer;Valid:Boolean;end;
 TLegacyTile=packed record Material:Integer;Flag:Byte;end;
 TCells=array of array of TCell;
 TTiles=array of array of TTile;
 THeights=array of array of Single;
 TBlocks=array of array of TBlock;
 TXCliffProxy=class end;
 TXWaterProxy=class end;
 TExtraA=array of array of TXCliffProxy;
 TExtraB=array of array of TXWaterProxy;
implementation
end.
