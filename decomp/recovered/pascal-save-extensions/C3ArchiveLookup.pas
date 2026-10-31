unit C3ArchiveLookup;
interface
uses Classes,SysUtils,C3ScriptArchive,C3CameraArchive;
type
 TNameLookup=class
 function FindCore(const Name:AnsiString):Pointer;function Find(Name:AnsiString):Pointer;
 end;
 TPaletteItem=class(TCollectionItem)
 public
 Name:AnsiString;Value:Integer;
 end;
 TNamePalette=class(TCollection)
 public
 function Find(Name:AnsiString):Integer;
 end;
 TAngleItem=class(TCollectionItem)
 public
 Low,High:Single;Tag:Integer;
 end;
 TAnglePalette=class(TCollection)
 public
 function Contains(Tag:Integer):Boolean;function Find(Angle:Single):Integer;
 end;
 TPointerArray=array[0..$FFFFFF]of Pointer;PPointerArray=^TPointerArray;
 TBoundedSlots=class
 Gap004:Integer;Data:PPointerArray;Count:Integer;Gap010:array[0..11]of Byte;Fallback:Pointer;
 function Item(Index:Integer):Pointer;
 end;
 TResetItem=class
 procedure Reset;
 end;
 TTextureItem=class
 procedure AddUser(User:Pointer);procedure RemoveUser(User:Pointer);
 end;
 TTextureLibrary=class
 function Find(const Name:AnsiString):TTextureItem;
 end;
 TTextureOwner=class
 Gap004:array[0..$2F]of Byte;LibraryItems:TTextureLibrary;
 end;
 TMaterialArchive=class
 Gap004:array[0..$33]of Byte;Owner:TTextureOwner;FileName:AnsiString;Unknown40:Integer;Current:TTextureItem;Registered,Notify:Boolean;
 procedure Changed(Sender:Pointer);procedure SetFileName(const Value:AnsiString);
 end;
procedure ClearList(List:TListView);
implementation
procedure Boundary;begin raise Exception.Create('Retained native archive lookup boundary');end;
function TNameLookup.FindCore(const Name:AnsiString):Pointer;begin Boundary;Result:=nil;end;
function TNameLookup.Find(Name:AnsiString):Pointer;begin Result:=FindCore(Name);end;
function TNamePalette.Find(Name:AnsiString):Integer;
var I:Integer;
begin Result:=0;for I:=0 to Count-1 do if NameEquals(TPaletteItem(Items[I]).Name,Name)then begin Result:=TPaletteItem(Items[I]).Value;Break;end;end;
function TAnglePalette.Contains(Tag:Integer):Boolean;
var I:Integer;
begin Result:=False;for I:=0 to Count-1 do if TAngleItem(Items[I]).Tag=Tag then begin Result:=True;Exit;end;end;
function TAnglePalette.Find(Angle:Single):Integer;
var I:Integer;
begin Result:=0;for I:=0 to Count-1 do if(TAngleItem(Items[I]).Low<=Angle)and(Angle<=TAngleItem(Items[I]).High)then begin Result:=TAngleItem(Items[I]).Tag;Exit;end;end;
function TBoundedSlots.Item(Index:Integer):Pointer;
begin Result:=Fallback;if(Index<Count)and(Index>-1)then Result:=Data^[Index];end;
procedure TResetItem.Reset;begin Boundary;end;
procedure ClearList(List:TListView);
var I:Integer;
begin if List<>nil then for I:=List.Count-1 downto 0 do TResetItem(List.Items[I]).Reset;end;
procedure TTextureItem.AddUser(User:Pointer);begin Boundary;end;
procedure TTextureItem.RemoveUser(User:Pointer);begin Boundary;end;
function TTextureLibrary.Find(const Name:AnsiString):TTextureItem;begin Boundary;Result:=nil;end;
procedure TMaterialArchive.Changed(Sender:Pointer);begin Boundary;end;
procedure TMaterialArchive.SetFileName(const Value:AnsiString);
var Item:TTextureItem;
begin if Owner<>nil then Item:=Owner.LibraryItems.Find(Value)else Item:=nil;FileName:=Value;
 if Item<>Current then begin if(Current<>nil)and Registered then Current.RemoveUser(Self);Current:=Item;
 if(Current<>nil)and Registered then Current.AddUser(Self);if Notify then Changed(Self);end;end;
end.
