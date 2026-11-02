unit C3PlayerRestore;
interface
uses SysUtils;
type
 TCallContext=class Gap004:array[0..7]of Byte;State:Integer;Owner:TObject;
 procedure SelectIndex(Index:Integer);procedure SelectName(const Name:AnsiString);procedure Execute;end;
 TNameTable=class function PrepareIndex:Integer;function FinishIndex:Integer;end;
 TDefinition=class Gap004:array[0..35]of Byte;Names:TNameTable;end;
 TGameObject=class Gap004:array[0..195]of Byte;Definition:TDefinition;function SyncContext:TCallContext;end;
 TUnit=class Gap004:array[0..19]of Byte;Context:TCallContext;end;
 TUnits=class function Count:Integer;function Item(Index:Integer):TUnit;end;
 TGroup=class Gap004:array[0..31]of Byte;Context:TCallContext;Gap028:array[0..7]of Byte;Units:TUnits;Gap034:array[0..35]of Byte;PrepareName,FinishName,UnitPrepareName,UnitFinishName:AnsiString;
 function ObjectCount:Integer;function ObjectAt(Index:Integer):TGameObject;end;
 TGroups=class Gap004:Integer;Data:Pointer;Count:Integer;function Get(Index:Integer):TObject;end;
 TViewport=class Width,Height:Integer;Gap00C:array[0..67]of Byte;Enabled:Boolean;end;
 TEditor=class Viewport:TViewport;end;
 TParent=class Gap004:array[0..87]of Byte;Editor:TEditor;end;
 TControl=class Viewport:TViewport;Gap008:Integer;Surface:Pointer;procedure BindViewport(Value:TViewport);end;
 TStatus=class Gap004:array[0..51]of Byte;Control:TControl;end;
 TPlayers=class Gap004:array[0..43]of Byte;Groups:TGroups;Parent:TParent;Gap038:array[0..59]of Byte;Status:TStatus;
 procedure Prepare;procedure Finish;
 end;
procedure ResizeSurface(Surface:Pointer;X,Y,Height,Width:Integer);
implementation
procedure Boundary;begin raise Exception.Create('Retained native player restoration service');end;
procedure TCallContext.SelectIndex(Index:Integer);begin Boundary;end;
procedure TCallContext.SelectName(const Name:AnsiString);begin Boundary;end;
procedure TCallContext.Execute;begin Boundary;end;
function TNameTable.PrepareIndex:Integer;begin Boundary;Result:=-1;end;
function TNameTable.FinishIndex:Integer;begin Boundary;Result:=-1;end;
function TGameObject.SyncContext:TCallContext;begin Boundary;Result:=nil;end;
function TUnits.Count:Integer;begin Boundary;Result:=0;end;
function TUnits.Item(Index:Integer):TUnit;begin Boundary;Result:=nil;end;
function TGroup.ObjectCount:Integer;begin Boundary;Result:=0;end;
function TGroup.ObjectAt(Index:Integer):TGameObject;begin Boundary;Result:=nil;end;
function TGroups.Get(Index:Integer):TObject;begin Boundary;Result:=nil;end;
procedure TControl.BindViewport(Value:TViewport);begin Boundary;end;
procedure ResizeSurface(Surface:Pointer;X,Y,Height,Width:Integer);begin Boundary;end;
procedure TPlayers.Prepare;
var I,J,Index:Integer;G:TGroup;O:TGameObject;C:TCallContext;U:TUnit;SavedOwner:TObject;SavedState:Integer;
begin
for I:=Groups.Count-1 downto 0 do begin G:=TGroup(Groups.Get(I));for J:=G.ObjectCount-1 downto 0 do begin O:=G.ObjectAt(J);C:=O.SyncContext;if C<>nil then begin Index:=O.Definition.Names.PrepareIndex;if Index<>-1 then begin SavedState:=C.State;SavedOwner:=C.Owner;C.SelectIndex(Index);C.Owner:=O;C.Execute;C.Owner:=SavedOwner;C.SelectIndex(SavedState);end;end;end;end;
for I:=Groups.Count-1 downto 0 do begin G:=TGroup(Groups.Get(I));if G.UnitPrepareName<>''then for J:=G.Units.Count-1 downto 0 do begin U:=G.Units.Item(J);C:=U.Context;if C<>nil then begin SavedState:=C.State;SavedOwner:=C.Owner;C.SelectName(G.UnitPrepareName);C.Owner:=U;C.Execute;C.Owner:=SavedOwner;C.SelectIndex(SavedState);end;end;end;
for I:=Groups.Count-1 downto 0 do begin G:=TGroup(Groups.Get(I));C:=G.Context;if(C<>nil)and(G.PrepareName<>'')then begin SavedState:=C.State;SavedOwner:=C.Owner;C.SelectName(G.PrepareName);C.Owner:=G;C.Execute;C.Owner:=SavedOwner;C.SelectIndex(SavedState);end;end;

end;
procedure TPlayers.Finish;
var I,J,Index:Integer;G:TGroup;O:TGameObject;C:TCallContext;U:TUnit;SavedOwner:TObject;SavedState:Integer;
begin
for I:=Groups.Count-1 downto 0 do begin G:=TGroup(Groups.Get(I));for J:=G.ObjectCount-1 downto 0 do begin O:=G.ObjectAt(J);C:=O.SyncContext;if C<>nil then begin Index:=O.Definition.Names.FinishIndex;if Index<>-1 then begin SavedState:=C.State;SavedOwner:=C.Owner;C.SelectIndex(Index);C.Owner:=O;C.Execute;C.Owner:=SavedOwner;C.SelectIndex(SavedState);end;end;end;end;
for I:=Groups.Count-1 downto 0 do begin G:=TGroup(Groups.Get(I));if G.UnitFinishName<>''then for J:=G.Units.Count-1 downto 0 do begin U:=G.Units.Item(J);C:=U.Context;if C<>nil then begin SavedState:=C.State;SavedOwner:=C.Owner;C.SelectName(G.UnitFinishName);C.Owner:=U;C.Execute;C.Owner:=SavedOwner;C.SelectIndex(SavedState);end;end;end;
for I:=Groups.Count-1 downto 0 do begin G:=TGroup(Groups.Get(I));C:=G.Context;if(C<>nil)and(G.FinishName<>'')then begin SavedState:=C.State;SavedOwner:=C.Owner;C.SelectName(G.FinishName);C.Owner:=G;C.Execute;C.Owner:=SavedOwner;C.SelectIndex(SavedState);end;end;
with Status do begin Control.BindViewport(Parent.Editor.Viewport);ResizeSurface(Control.Surface,0,0,Parent.Editor.Viewport.Height,Parent.Editor.Viewport.Width);Parent.Editor.Viewport.Enabled:=False;end;
end;
end.
