library LibraryProbe100;
uses VectorLists100;
var L,R:TListView100;I:Integer;A:TAffine100;M:TMatrix100;Q:TQuaternion100;F:Single;
procedure Keep;
begin I:=L.DataSize;L.Clear;L.TranslateList(R);L.CombineList(R,F);L.TranslateItem(I,A);L.CombineItem(I,A,F);L.Scale(A);M:=L.GetMatrix(I);Q:=L.GetQuaternion(I);L.PutQuaternion(I,Q);end;
exports Keep;
begin end.
