unit TextureUsers86;
interface
uses Classes;
type
 { Partial borrowed view. Native owners retain construction and destruction. }
 TTextureUsersView=class(TCollectionItem)
 public
  Users:TList;
  procedure AddUser(User:Pointer);
  procedure RemoveUser(User:Pointer);
 end;
implementation
procedure TTextureUsersView.AddUser(User:Pointer);
begin Users.Add(User);end;
procedure TTextureUsersView.RemoveUser(User:Pointer);
begin Users.Remove(User);end;
end.
