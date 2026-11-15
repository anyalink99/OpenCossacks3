unit PfxBindings98;
interface
uses Classes;
type
 { Borrowed native views: do not allocate, copy or free. }
 TPfxBackendView=class
  procedure Common1(Value:Pointer);
  procedure Specific1(Value:Pointer);
  procedure Common2(Value:Pointer);
  procedure Specific2(Value:Pointer);
  procedure Common3(Value:Pointer);
  procedure Specific3(Value:Pointer);
  procedure Common4(Value:Pointer);
  procedure Specific4(Value:Pointer);
  procedure Common5(Value:Pointer);
  procedure Specific5(Value:Pointer);
  procedure Common6(Value:Pointer);
  procedure Specific6(Value:Pointer);
  procedure Common7(Value:Pointer);
  procedure Specific7(Value:Pointer);
  procedure Common8(Value:Pointer);
  procedure Specific8(Value:Pointer);
  procedure Common9(Value:Pointer);
  procedure Specific9(Value:Pointer);
 end;
 TPfxItemView=class(TCollectionItem)
 public Name:AnsiString;Backend:TPfxBackendView;
  function KindNative:Byte;
  procedure SetCommon(Value:Pointer);
  procedure SetBinding1(Value:Pointer);
  procedure SetBinding2(Value:Pointer);
  procedure SetBinding3(Value:Pointer);
  procedure SetBinding4(Value:Pointer);
  procedure SetBinding5(Value:Pointer);
  procedure SetBinding6(Value:Pointer);
  procedure SetBinding7(Value:Pointer);
  procedure SetBinding8(Value:Pointer);
  procedure SetBinding9(Value:Pointer);
 end;
 TPfxCollectionView=class(TCollection)
 public Active:Byte;
 private Padding:array[0..2]of Byte;
 public Binding0,Binding1,Binding2,Binding3,Binding4,Binding5,Binding6,Binding7,Binding8,Binding9:Pointer;
  function ItemAt(Index:Integer):TPfxItemView;
  procedure SetBinding0(Value:Pointer);
  procedure SetBinding1(Value:Pointer);
  procedure SetBinding2(Value:Pointer);
  procedure SetBinding3(Value:Pointer);
  procedure SetBinding4(Value:Pointer);
  procedure SetBinding5(Value:Pointer);
  procedure SetBinding6(Value:Pointer);
  procedure SetBinding7(Value:Pointer);
  procedure SetBinding8(Value:Pointer);
  procedure SetBinding9(Value:Pointer);
 end;
implementation
function TPfxItemView.KindNative:Byte;begin Result:=0;end;
procedure TPfxBackendView.Common1(Value:Pointer);begin end;
procedure TPfxBackendView.Specific1(Value:Pointer);begin end;
procedure TPfxBackendView.Common2(Value:Pointer);begin end;
procedure TPfxBackendView.Specific2(Value:Pointer);begin end;
procedure TPfxBackendView.Common3(Value:Pointer);begin end;
procedure TPfxBackendView.Specific3(Value:Pointer);begin end;
procedure TPfxBackendView.Common4(Value:Pointer);begin end;
procedure TPfxBackendView.Specific4(Value:Pointer);begin end;
procedure TPfxBackendView.Common5(Value:Pointer);begin end;
procedure TPfxBackendView.Specific5(Value:Pointer);begin end;
procedure TPfxBackendView.Common6(Value:Pointer);begin end;
procedure TPfxBackendView.Specific6(Value:Pointer);begin end;
procedure TPfxBackendView.Common7(Value:Pointer);begin end;
procedure TPfxBackendView.Specific7(Value:Pointer);begin end;
procedure TPfxBackendView.Common8(Value:Pointer);begin end;
procedure TPfxBackendView.Specific8(Value:Pointer);begin end;
procedure TPfxBackendView.Common9(Value:Pointer);begin end;
procedure TPfxBackendView.Specific9(Value:Pointer);begin end;
procedure TPfxItemView.SetCommon(Value:Pointer);
begin
 if KindNative=1 then Backend.Common1(Value)
 else if KindNative=2 then Backend.Common2(Value)
 else if KindNative=3 then Backend.Common3(Value)
 else if KindNative=4 then Backend.Common4(Value)
 else if KindNative=5 then Backend.Common5(Value)
 else if KindNative=6 then Backend.Common6(Value)
 else if KindNative=7 then Backend.Common7(Value)
 else if KindNative=8 then Backend.Common8(Value)
 else if KindNative=9 then Backend.Common9(Value)
;end;
procedure TPfxItemView.SetBinding1(Value:Pointer);
begin if KindNative=1 then Backend.Specific1(Value);end;
procedure TPfxItemView.SetBinding2(Value:Pointer);
begin if KindNative=2 then Backend.Specific2(Value);end;
procedure TPfxItemView.SetBinding3(Value:Pointer);
begin if KindNative=3 then Backend.Specific3(Value);end;
procedure TPfxItemView.SetBinding4(Value:Pointer);
begin if KindNative=4 then Backend.Specific4(Value);end;
procedure TPfxItemView.SetBinding5(Value:Pointer);
begin if KindNative=5 then Backend.Specific5(Value);end;
procedure TPfxItemView.SetBinding6(Value:Pointer);
begin if KindNative=6 then Backend.Specific6(Value);end;
procedure TPfxItemView.SetBinding7(Value:Pointer);
begin if KindNative=7 then Backend.Specific7(Value);end;
procedure TPfxItemView.SetBinding8(Value:Pointer);
begin if KindNative=8 then Backend.Specific8(Value);end;
procedure TPfxItemView.SetBinding9(Value:Pointer);
begin if KindNative=9 then Backend.Specific9(Value);end;
function TPfxCollectionView.ItemAt(Index:Integer):TPfxItemView;
begin if(Index>=0)and(Index<Count)then Result:=TPfxItemView(inherited GetItem(Index))else Result:=nil;end;
procedure TPfxCollectionView.SetBinding0(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding0 then begin Binding0:=Value;for I:=0 to Count-1 do ItemAt(I).SetCommon(Binding0);end;
end;
procedure TPfxCollectionView.SetBinding1(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding1 then begin Binding1:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding1(Binding1);end;
end;
procedure TPfxCollectionView.SetBinding2(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding2 then begin Binding2:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding2(Binding2);end;
end;
procedure TPfxCollectionView.SetBinding3(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding3 then begin Binding3:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding3(Binding3);end;
end;
procedure TPfxCollectionView.SetBinding4(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding4 then begin Binding4:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding4(Binding4);end;
end;
procedure TPfxCollectionView.SetBinding5(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding5 then begin Binding5:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding5(Binding5);end;
end;
procedure TPfxCollectionView.SetBinding6(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding6 then begin Binding6:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding6(Binding6);end;
end;
procedure TPfxCollectionView.SetBinding7(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding7 then begin Binding7:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding7(Binding7);end;
end;
procedure TPfxCollectionView.SetBinding8(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding8 then begin Binding8:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding8(Binding8);end;
end;
procedure TPfxCollectionView.SetBinding9(Value:Pointer);
var I:Integer;
begin
 if Value<>Binding9 then begin Binding9:=Value;for I:=0 to Count-1 do ItemAt(I).SetBinding9(Binding9);end;
end;
end.
