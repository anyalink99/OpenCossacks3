unit ScriptMapTypes81;
interface
type TMapVector3=record X,Y,Z:Single end;
 TMapVector4=record X,Y,Z,W:Single end;PMapVector4=^TMapVector4;
 TMapTerrainCell=packed record case Integer of
 0:(TileIndex:Byte);
 1:(Tiles:array[0..1,0..1]of Byte;Variant:Byte;Reserved:array[0..2]of Byte;Color:TMapVector4);
 end;
implementation
end.
