library CursorScalarsProbe;
uses CursorScalars,CursorRuntime;
var View:TCursorView;X,Y:Integer;Flag:Boolean;
 Runtime:TCursorRuntimeView;Catalog:TCursorCatalogView;Host:TCursorHostView;Item:TCursorItemView;
procedure Keep;
begin
 View.SetCoordinates(X,Y);View.SetCursorIndex(X);View.SetCursorFlag(Flag);
 Runtime.AttachCatalog(Catalog);Runtime.AttachHost(Host);Runtime.Refresh;
 Item:=Catalog.CursorAt(X);Item:=Catalog.FindByID(X);
end;
exports Keep;
begin end.
