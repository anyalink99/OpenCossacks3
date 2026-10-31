unit C3SkyArchive;
interface
uses Classes,SysUtils;
type
 TSkyItem=class(TCollectionItem)
 public
 procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TSkyArchive=class(TCollection)
 public
 Flag0,Flag1,Flag2:Boolean;Pad1B:Byte;Scalar:Single;Value20,Value24,Value28:Integer;
 procedure SetFlag0(Value:Boolean);procedure SetFlag1(Value:Boolean);procedure SetFlag2(Value:Boolean);
 procedure SetScalar(Value:Single);procedure SetValue20(Value:Integer);procedure SetValue24(Value:Integer);procedure SetValue28(Value:Integer);
 function AddItem:TSkyItem;function Item(Index:Integer):TSkyItem;
 procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
implementation
procedure Boundary;begin raise Exception.Create('Retained native sky boundary');end;
procedure TSkyItem.Load(Stream:TStream);begin Boundary;end;
procedure TSkyItem.Save(Stream:TStream);begin Boundary;end;
procedure TSkyArchive.SetFlag0(Value:Boolean);begin Boundary;end;
procedure TSkyArchive.SetFlag1(Value:Boolean);begin Boundary;end;
procedure TSkyArchive.SetFlag2(Value:Boolean);begin Boundary;end;
procedure TSkyArchive.SetScalar(Value:Single);begin Boundary;end;
procedure TSkyArchive.SetValue20(Value:Integer);begin Boundary;end;
procedure TSkyArchive.SetValue24(Value:Integer);begin Boundary;end;
procedure TSkyArchive.SetValue28(Value:Integer);begin Boundary;end;
function TSkyArchive.AddItem:TSkyItem;begin Boundary;Result:=nil;end;
function TSkyArchive.Item(Index:Integer):TSkyItem;begin Boundary;Result:=nil;end;
procedure TSkyArchive.Load(Stream:TStream);
var Flag:Boolean;Value:Single;N,I:Integer;
begin if Stream<>nil then begin Clear;
 Stream.Read(Flag,1);SetFlag0(Flag);Stream.Read(Flag,1);SetFlag1(Flag);Stream.Read(Flag,1);SetFlag2(Flag);
 Stream.Read(Value,4);SetScalar(Value);Stream.Read(N,4);SetValue20(N);Stream.Read(N,4);SetValue24(N);Stream.Read(N,4);SetValue28(N);
 Stream.Read(N,4);for I:=0 to N-1 do AddItem.Load(Stream);
 end;end;
procedure TSkyArchive.Save(Stream:TStream);
var Flag:Boolean;Value:Single;N,I:Integer;
begin if Stream<>nil then begin
 Flag:=Flag0;Stream.Write(Flag,1);Flag:=Flag1;Stream.Write(Flag,1);Flag:=Flag2;Stream.Write(Flag,1);
 Value:=Scalar;Stream.Write(Value,4);N:=Value20;Stream.Write(N,4);N:=Value24;Stream.Write(N,4);N:=Value28;Stream.Write(N,4);
 N:=Count;Stream.Write(N,4);for I:=0 to Count-1 do Item(I).Save(Stream);
 end;end;
end.
