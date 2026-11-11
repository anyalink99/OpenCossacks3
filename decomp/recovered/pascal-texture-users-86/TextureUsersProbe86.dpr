library TextureUsersProbe86;
uses Classes,TextureUsers86;
var View:TTextureUsersView;KeepType:Pointer;
procedure Keep;
begin View.AddUser(nil);View.RemoveUser(nil);end;
exports Keep;
begin KeepType:=Pointer(TTextureUsersView);end.
