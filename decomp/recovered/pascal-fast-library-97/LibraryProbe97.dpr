library LibraryProbe97;
uses VectorLists97;
var V:TListView97;O:TPairedObjects97;I,J:Integer;M:TMatrix97;
procedure Keep;
begin FastSortA(I,J,V,O);FastSortB(I,J,V,O);V.DeleteRange(I,J);V.Exchange(I,J);V.Transform(M);end;
exports Keep;
begin end.
