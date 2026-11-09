unit LiveManagerReaders78;
{ All classes below are borrowed prefix views, never owning allocation/copy/free
  types. The registry and manager implementations/lifetimes remain native. }
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes;
type
 TLibraryEntryView=class
  Reserved04:array[4..15]of Byte;
  Manager:Pointer;
  function NativeKind:Byte;
 end;
 TRegistryView=class
  function Find(const Name:AnsiString):TLibraryEntryView;
 end;
 PRegistrySlot=^TRegistryView;
 TPostEffectView=class
  Reserved04:array[4..15]of Byte;
  procedure BaseRead(Reader:TReader);
  function NativeOwner:Pointer;
 end;
 TFireEffectView=class(TPostEffectView)
  Manager:Pointer;
  Unscale,Unrotate,Unposition:Boolean;
  procedure SetNativeManager(Value:Pointer);
  procedure ReadState(Reader:TReader);
 end;
 TReaderAccess=class(TReader);
 TFountainEffectView=class(TPostEffectView)
Manager:Pointer;
R014:array[20..23]of Byte;
F018:Boolean;
R019:array[25..31]of Byte;
F020:Integer;
F024:Integer;
F028:Integer;
F02C:Integer;
F030:Integer;
F034:Integer;
F038:Integer;
F03C:Single;
F040:Single;
F044:array[0..11]of Byte;
F050:array[0..11]of Byte;
F05C:array[0..11]of Byte;
F068:array[0..15]of Byte;
F078:array[0..15]of Byte;
F088:Single;
F08C:Single;
F090:Integer;
F094:Integer;
F098:Single;
F09C:Single;
F0A0:Single;
F0A4:Single;
F0A8:Double;
F0B0:Double;
F0B8:Single;
F0BC:Single;
F0C0:Boolean;
F0C1:Boolean;
R0C2:array[194..195]of Byte;
F0C4:array[0..15]of Byte;
F0D4:array[0..15]of Byte;
F0E4:Boolean;
F0E5:Boolean;
F0E6:Byte;
F0E7:Byte;
R0E8:array[232..239]of Byte;
F0F0:Single;
F0F4:Single;
F0F8:Single;
F0FC:Single;
F100:Single;
 procedure SetNativeManager(Value:Pointer);
 procedure SetNativeState(const Name:AnsiString);
 procedure NativeFinishRead;
 procedure ReadState(Reader:TReaderAccess);
 end;
var RegistryReference:PRegistrySlot=PRegistrySlot($53590078);
implementation
uses SysUtils;
function TLibraryEntryView.NativeKind:Byte;begin raise Exception.Create('Uninstalled native kind boundary');end;
function TRegistryView.Find(const Name:AnsiString):TLibraryEntryView;begin raise Exception.Create('Uninstalled native lookup boundary');end;
procedure TPostEffectView.BaseRead(Reader:TReader);begin raise Exception.Create('Uninstalled retained base reader');end;
function TPostEffectView.NativeOwner:Pointer;begin raise Exception.Create('Uninstalled native owner boundary');end;
procedure TFireEffectView.SetNativeManager(Value:Pointer);begin raise Exception.Create('Uninstalled native manager setter');end;
procedure TFireEffectView.ReadState(Reader:TReader);
var Name:AnsiString;Entry:TLibraryEntryView;
begin
 BaseRead(Reader);
 Reader.ReadInteger;
 Name:=Reader.ReadString;
 if (Name<>'') and (NativeOwner<>nil) and (RegistryReference^<>nil) then
 begin
  Entry:=RegistryReference^.Find(Name);
  if (Entry<>nil) and (Entry.Manager<>nil) and (Entry.Manager<>Manager) and (Entry.NativeKind=2) then
   SetNativeManager(Entry.Manager);
 end;
 Unscale:=Reader.ReadBoolean;
 Unrotate:=Reader.ReadBoolean;
 Unposition:=Reader.ReadBoolean;
end;
procedure TFountainEffectView.SetNativeManager(Value:Pointer);begin raise Exception.Create('Uninstalled native manager setter');end;
procedure TFountainEffectView.SetNativeState(const Name:AnsiString);begin raise Exception.Create('Uninstalled native state setter');end;
procedure TFountainEffectView.NativeFinishRead;begin raise Exception.Create('Uninstalled native reader completion');end;
procedure TFountainEffectView.ReadState(Reader:TReaderAccess);
var Name:AnsiString;Entry:TLibraryEntryView;
begin
 BaseRead(Reader);
 Reader.ReadInteger;
 Name:=Reader.ReadString;
 if (Name<>'') and (NativeOwner<>nil) and (RegistryReference^<>nil) then
 begin
  Entry:=RegistryReference^.Find(Name);
  if (Entry<>nil) and (Entry.Manager<>nil) and (Entry.Manager<>Manager) and (Entry.NativeKind=5) then
   SetNativeManager(Entry.Manager);
 end;

F018:=Reader.ReadBoolean;
F020:=Reader.ReadInteger;
F024:=Reader.ReadInteger;
F028:=Reader.ReadInteger;
F02C:=Reader.ReadInteger;
F030:=Reader.ReadInteger;
F038:=Reader.ReadInteger;
F034:=Reader.ReadInteger;
F03C:=Reader.ReadSingle;
F040:=Reader.ReadSingle;
Reader.Read(F044,12);
Reader.Read(F050,12);
Reader.Read(F05C,12);
Reader.Read(F068,16);
Reader.Read(F078,16);
F088:=Reader.ReadSingle;
F08C:=Reader.ReadSingle;
F090:=Reader.ReadInteger;
F094:=Reader.ReadInteger;
F09C:=Reader.ReadSingle;
F098:=Reader.ReadSingle;
F0A0:=Reader.ReadSingle;
F0A4:=Reader.ReadSingle;
F0A8:=Reader.ReadSingle;
F0B0:=Reader.ReadSingle;
F0B8:=Reader.ReadSingle;
F0BC:=Reader.ReadSingle;
F0C0:=Reader.ReadBoolean;
F0C1:=Reader.ReadBoolean;
Reader.Read(F0C4,16);
Reader.Read(F0D4,16);
F0E4:=Reader.ReadBoolean;
F0E5:=Reader.ReadBoolean;
F0E6:=Byte(Reader.ReadInteger);
F0E7:=Byte(Reader.ReadInteger);
SetNativeState(Reader.ReadString);
F0F0:=Reader.ReadSingle;
F0F4:=Reader.ReadSingle;
F0F8:=Reader.ReadSingle;
F0FC:=Reader.ReadSingle;
F100:=Reader.ReadSingle;
 NativeFinishRead;
end;
end.
