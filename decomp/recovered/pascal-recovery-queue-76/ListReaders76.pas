unit ListReaders76;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,C3MeshNative;
type TListReadView=class(TPersistentObject)
 public
 Items:Pointer;Count,Capacity,Growth:Integer;NativeFlag:Boolean;R019:array[25..27]of Byte;
 procedure Error;virtual;abstract;
 procedure AfterRead(Sender:TObject);virtual;abstract;
 procedure LoadWithEvent(Reader:TVirtualReader;AfterCreated:TNotifyEvent);
 procedure WriteToFiler(Writer:TVirtualWriter);override;
 procedure ReadFromFiler(Reader:TVirtualReader);override;
 end;
 TFrameView=class public R004:array[4..7]of Byte;Owner:TListReadView;end;
 TBoneView=class public R004:array[4..95]of Byte;Owner:TListReadView;end;
 TFrameListView=class(TListReadView)
 public Owner:Pointer;
 function GetFrame(Index:Integer):TFrameView;
 procedure ReadFromFiler(Reader:TVirtualReader);override;
 end;
 TBoneListView=class(TListReadView)
 public R01C:array[28..95]of Byte;
 function GetBone(Index:Integer):TBoneView;
 procedure WriteToFiler(Writer:TVirtualWriter);override;
 procedure ReadFromFiler(Reader:TVirtualReader);override;
 end;
 TRootBoneListView=class(TBoneListView)
 public
 procedure WriteToFiler(Writer:TVirtualWriter);override;
 end;
 TFaceOwnerListView=class(TListReadView)
 public Owner:Pointer;
 function GetFace(Index:Integer):TFrameView;
 procedure ReadFromFiler(Reader:TVirtualReader);override;
 end;
implementation
uses SysUtils;
procedure Boundary;begin raise Exception.Create('Uninstalled native persistent-list boundary');end;
procedure TListReadView.LoadWithEvent(Reader:TVirtualReader;AfterCreated:TNotifyEvent);begin Boundary;end;
procedure TListReadView.WriteToFiler(Writer:TVirtualWriter);begin Boundary;end;
function TFrameListView.GetFrame(Index:Integer):TFrameView;begin Boundary;Result:=nil;end;
function TBoneListView.GetBone(Index:Integer):TBoneView;begin Boundary;Result:=nil;end;
function TFaceOwnerListView.GetFace(Index:Integer):TFrameView;begin Boundary;Result:=nil;end;
procedure TListReadView.ReadFromFiler(Reader:TVirtualReader);begin LoadWithEvent(Reader,AfterRead);end;
procedure TFrameListView.ReadFromFiler(Reader:TVirtualReader);
var I:Integer;
begin inherited;for I:=0 to Count-1 do GetFrame(I).Owner:=Self;end;
procedure TBoneListView.WriteToFiler(Writer:TVirtualWriter);begin inherited;Writer.WriteInteger(0);end;
procedure TBoneListView.ReadFromFiler(Reader:TVirtualReader);
var Version,I:Integer;
begin inherited;Version:=Reader.ReadInteger;if Version<>0 then RaiseFilerException(Version);for I:=0 to Count-1 do GetBone(I).Owner:=Self;end;
procedure TRootBoneListView.WriteToFiler(Writer:TVirtualWriter);begin inherited;Writer.WriteInteger(0);end;
procedure TFaceOwnerListView.ReadFromFiler(Reader:TVirtualReader);
var I:Integer;
begin inherited;for I:=0 to Count-1 do GetFace(I).Owner:=Self;end;
end.
