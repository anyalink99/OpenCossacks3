library GraphProbe;
uses Classes, C3CastleGraph;
procedure Retain(Stream:TStream;Root:TXWallConstructor;C:TXCastleCollection;B:TXWallBlockCollection;M:TXMainWallBlockCollection;V:TXBlockVariationCollection;Wall:TXCastleWall);
begin
 Root.ReadFromStream(Stream);Root.WriteToStream(Stream);Root.FindBlock('');
 C.WriteToStream(Stream);C.ReadFromStream(Stream);C.Find('');C.FindBlock('');C.FindGameObject('');C.Assign(C);
 B.WriteToStream(Stream);B.ReadFromStream(Stream);B.FindRecursive('');B.Assign(B);
 M.WriteMains(Stream);M.ReadMains(Stream);M.FindBase('');M.AddCopy(nil);
 V.Find('');Wall.Cell(0,0);Wall.RowCount;Wall.Count;
 B.Item(0).Child(0);B.Item(0).FindChild('');M.MainItem(0).ClearChildren;
 C.Item(0).Block(0);C.Item(0).CopyIdentity(C.Item(0));C.Item(0).LastBlock;
end;
exports Retain,ParseBlockType;
begin end.
