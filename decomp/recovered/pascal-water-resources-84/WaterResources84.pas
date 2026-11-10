unit WaterResources84;
{$C-}{$R-}{$Q-}{$B-}
interface
uses WaterParameters,WaterRuntimeTypes84;
type
 TWaterResourceView=TWaterParameterView;
 TWaterListView=class(TObject)
  procedure Slot00;virtual;abstract;
  procedure Slot04;virtual;abstract;
  procedure Slot08;virtual;abstract;
  procedure Slot0C;virtual;abstract;
  procedure Slot10;virtual;abstract;
  procedure Slot14;virtual;abstract;
  procedure Slot18;virtual;abstract;
  procedure Slot1C;virtual;abstract;
  procedure Slot20;virtual;abstract;
  procedure Slot24;virtual;abstract;
  procedure Slot28;virtual;abstract;
  procedure Slot2C;virtual;abstract;
  procedure Slot30;virtual;abstract;
  procedure Slot34;virtual;abstract;
  procedure Slot38;virtual;abstract;
  procedure Slot3C;virtual;abstract;
  procedure Slot40;virtual;abstract;
  procedure Slot44;virtual;abstract;
  procedure Slot48;virtual;abstract;
  procedure Clear;virtual;abstract;
  function Get(Index:Integer):TWaterResourceView;
  function IndexOf(Value:TWaterResourceView):Integer;
 end;
 TWaterResourceLibraryView=class(TObject)
  Items:TWaterListView;Materials:TMaterialLookupView;
  MaterialLibraryFileName:AnsiString;DefaultWaterIndex,Tag:Integer;
  VertexProgramFileName,FragmentProgramFileName,VertexProgramLODFileName,FragmentProgramLODFileName:AnsiString;
  procedure Clear;
  function Count:Integer;
  function IndexOf(Value:TWaterResourceView):Integer;
  function FindIndex(const Name:AnsiString):Integer;
  function Item(Index:Integer):TWaterResourceView;
  function Find(const Name:AnsiString):TWaterResourceView;
 end;
procedure KeepWaterResources84;
implementation
uses SysUtils;
function TWaterListView.Get(Index:Integer):TWaterResourceView;begin raise Exception.Create('Retained native boundary');end;
function TWaterListView.IndexOf(Value:TWaterResourceView):Integer;begin raise Exception.Create('Retained native boundary');end;
procedure TWaterResourceLibraryView.Clear;begin Items.Clear;end;
function TWaterResourceLibraryView.Count:Integer;begin raise Exception.Create('Retained native boundary');end;
function TWaterResourceLibraryView.IndexOf(Value:TWaterResourceView):Integer;
begin Result:=Items.IndexOf(Value);end;
function TWaterResourceLibraryView.FindIndex(const Name:AnsiString):Integer;
var I:Integer;begin Result:=-1;for I:=0 to Count-1 do if SameText(Items.Get(I).Name,Name)then begin Result:=I;Break;end;end;
function TWaterResourceLibraryView.Item(Index:Integer):TWaterResourceView;
begin if(Index>=0)and(Index<Count)then Result:=Items.Get(Index)else Result:=nil;end;
function TWaterResourceLibraryView.Find(const Name:AnsiString):TWaterResourceView;
begin Result:=Item(FindIndex(Name));end;
var LibraryView:TWaterResourceLibraryView;
procedure KeepWaterResources84;begin LibraryView.Clear;LibraryView.IndexOf(nil);LibraryView.FindIndex('');LibraryView.Item(0);LibraryView.Find('');end;end.
