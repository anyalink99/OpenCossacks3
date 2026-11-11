unit ResourceFade88;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,SysUtils,MaterialDefinitions88;
type
 TProgressTime=record DeltaTime,NewTime:Double;end;
 TResourceFadeFlag=(ffFadeIn,ffFadeOut,ffHold);
 TResourceFadeFlags=set of TResourceFadeFlag;
 TResourceFadeView=class(TObject)
  Reserved004:array[0..$20B]of Byte;Material:Pointer;
  Flags:TResourceFadeFlags;Reserved215:array[0..2]of Byte;FadeSeconds:Single;
  AutoDestroy:Boolean;Reserved21D:array[0..2]of Byte;
  HoldSeconds:Single;RepeatCount:Integer;Reserved228:array[0..23]of Byte;
  Phase:Byte;Reserved241:array[0..2]of Byte;Value:Single;
  Active:Boolean;Reserved249:array[0..2]of Byte;
  Left,Top:Integer;ScaleX,ScaleY:Single;OffsetX,OffsetY:Integer;
  { Borrowed native VMT prefix: no source implementations or owning allocation. }
  procedure NativeSlot000;virtual;abstract;
  procedure NativeSlot001;virtual;abstract;
  procedure NativeSlot002;virtual;abstract;
  procedure NativeSlot003;virtual;abstract;
  procedure NativeSlot004;virtual;abstract;
  procedure NativeSlot005;virtual;abstract;
  procedure NativeSlot006;virtual;abstract;
  procedure NativeSlot007;virtual;abstract;
  procedure NativeSlot008;virtual;abstract;
  procedure NativeSlot009;virtual;abstract;
  procedure NativeSlot00A;virtual;abstract;
  procedure NativeSlot00B;virtual;abstract;
  procedure NativeSlot00C;virtual;abstract;
  procedure NativeSlot00D;virtual;abstract;
  procedure NativeSlot00E;virtual;abstract;
  procedure NativeSlot00F;virtual;abstract;
  procedure NativeSlot010;virtual;abstract;
  procedure NativeSlot011;virtual;abstract;
  procedure NativeSlot012;virtual;abstract;
  procedure NativeSlot013;virtual;abstract;
  procedure NativeSlot014;virtual;abstract;
  procedure NativeSlot015;virtual;abstract;
  procedure NativeSlot016;virtual;abstract;
  procedure NativeSlot017;virtual;abstract;
  procedure NativeSlot018;virtual;abstract;
  procedure NativeSlot019;virtual;abstract;
  procedure NativeSlot01A;virtual;abstract;
  procedure NativeSlot01B;virtual;abstract;
  procedure NativeSlot01C;virtual;abstract;
  procedure NativeSlot01D;virtual;abstract;
  procedure NativeSlot01E;virtual;abstract;
  procedure NativeSlot01F;virtual;abstract;
  procedure NativeSlot020;virtual;abstract;
  procedure NativeSlot021;virtual;abstract;
  procedure NativeSlot022;virtual;abstract;
  procedure NativeSlot023;virtual;abstract;
  procedure NativeSlot024;virtual;abstract;
  procedure NativeSlot025;virtual;abstract;
  procedure NativeSlot026;virtual;abstract;
  procedure NativeSlot027;virtual;abstract;
  procedure NativeSlot028;virtual;abstract;
  procedure NativeSlot029;virtual;abstract;
  procedure NativeSlot02A;virtual;abstract;
  procedure NativeSlot02B;virtual;abstract;
  procedure NativeSlot02C;virtual;abstract;
  procedure NativeSlot02D;virtual;abstract;
  procedure NativeSlot02E;virtual;abstract;
  procedure NativeSlot02F;virtual;abstract;
  procedure NativeSlot030;virtual;abstract;
  procedure NativeSlot031;virtual;abstract;
  procedure NativeSlot032;virtual;abstract;
  procedure NativeSlot033;virtual;abstract;
  procedure NativeSlot034;virtual;abstract;
  procedure NativeSlot035;virtual;abstract;
  procedure NativeSlot036;virtual;abstract;
  procedure NativeSlot037;virtual;abstract;
  procedure NativeSlot038;virtual;abstract;
  procedure NativeSlot039;virtual;abstract;
  procedure NativeSlot03A;virtual;abstract;
  procedure NativeSlot03B;virtual;abstract;
  procedure NativeSlot03C;virtual;abstract;
  procedure NativeSlot03D;virtual;abstract;
  procedure NativeSlot03E;virtual;abstract;
  procedure NativeSlot03F;virtual;abstract;
  procedure NativeSlot040;virtual;abstract;
  procedure NativeSlot041;virtual;abstract;
  procedure NativeSlot042;virtual;abstract;
  procedure NativeSlot043;virtual;abstract;
  procedure NativeSlot044;virtual;abstract;
  procedure NativeSlot045;virtual;abstract;
  procedure NativeSlot046;virtual;abstract;
  procedure NativeSlot047;virtual;abstract;
  procedure NativeSlot048;virtual;abstract;
  procedure NativeSlot049;virtual;abstract;
  procedure NativeSlot04A;virtual;abstract;
  procedure NativeSlot04B;virtual;abstract;
  procedure NativeSlot04C;virtual;abstract;
  procedure NativeSlot04D;virtual;abstract;
  procedure NativeSlot04E;virtual;abstract;
  procedure NativeSlot04F;virtual;abstract;
  procedure NativeSlot050;virtual;abstract;
  procedure NativeSlot051;virtual;abstract;
  procedure NativeSlot052;virtual;abstract;
  procedure NativeSlot053;virtual;abstract;
  procedure NativeSlot054;virtual;abstract;
  procedure NativeSlot055;virtual;abstract;
  procedure SetMaterialName(const Value:AnsiString);virtual;abstract;
  procedure OnFadeIn;virtual;abstract;
  procedure OnFadeOut;virtual;abstract;
  procedure OnHold;virtual;abstract;
  procedure ReadParent(Stream:TStream);procedure WriteParent(Stream:TStream);
  procedure TickParent(const Time:TProgressTime);
  procedure ReadFromStream(Stream:TStream);procedure WriteToStream(Stream:TStream);
  procedure SetActive(NewValue:Boolean);procedure Advance;
  procedure Tick(const Time:TProgressTime);
  procedure ReadNode(Node:TDefinitionNode;ResetDefaults:Boolean);
  procedure WriteNode(Node:TDefinitionNode);
  procedure ReadParentNode(Node:TDefinitionNode;ResetDefaults:Boolean);
  procedure WriteParentNode(Node:TDefinitionNode);
  function MaterialName:AnsiString;
 end;
var FadeOptionNames:array[0..2]of AnsiString;
implementation
procedure TResourceFadeView.ReadParentNode(Node:TDefinitionNode;ResetDefaults:Boolean);begin raise Exception.Create('Retained native scene definition reader');end;
procedure TResourceFadeView.WriteParentNode(Node:TDefinitionNode);begin raise Exception.Create('Retained native scene definition writer');end;
function TResourceFadeView.MaterialName:AnsiString;begin raise Exception.Create('Retained native material-name reader');end;
procedure TResourceFadeView.ReadNode(Node:TDefinitionNode;ResetDefaults:Boolean);
begin
 if Node<>nil then begin
  if ResetDefaults then begin
   Flags:=[];AutoDestroy:=False;FadeSeconds:=0;HoldSeconds:=0;
   ScaleX:=1;ScaleY:=1;Left:=0;Top:=0;OffsetX:=0;OffsetY:=0;SetMaterialName('');
  end;
  ReadParentNode(Node,ResetDefaults);
  Node.ReadSet('FadeOptions',FadeOptionNames,Flags,1);
  AutoDestroy:=Node.ReadBoolean('FadeAutoDestroy',AutoDestroy);
  FadeSeconds:=Node.ReadFloat('FadeTime',FadeSeconds);
  HoldSeconds:=Node.ReadFloat('FadeFreezeTime',HoldSeconds);
  ScaleX:=Node.ReadFloat('TileScaleX',ScaleX);ScaleY:=Node.ReadFloat('TileScaleY',ScaleY);
  Left:=Node.ReadInteger('TileOffsetX',Left);Top:=Node.ReadInteger('TileOffsetY',Top);
  OffsetX:=Node.ReadInteger('MatOffsetX',OffsetX);OffsetY:=Node.ReadInteger('MatOffsetY',OffsetY);
  SetMaterialName(Node.ReadString('MaterialName',MaterialName));
 end;
end;
procedure TResourceFadeView.WriteNode(Node:TDefinitionNode);
begin
 if Node<>nil then begin
  WriteParentNode(Node);
  Node.WriteSet('FadeOptions',FadeOptionNames,Flags,1);
  Node.WriteBoolean('FadeAutoDestroy',AutoDestroy);
  Node.WriteFloat('FadeTime',FadeSeconds);Node.WriteFloat('FadeFreezeTime',HoldSeconds);
  Node.WriteFloat('TileScaleX',ScaleX);Node.WriteFloat('TileScaleY',ScaleY);
  Node.WriteInteger('TileOffsetX',Left);Node.WriteInteger('TileOffsetY',Top);
  Node.WriteInteger('MatOffsetX',OffsetX);Node.WriteInteger('MatOffsetY',OffsetY);
  Node.WriteString('MaterialName',MaterialName);
 end;
end;
procedure TResourceFadeView.ReadParent(Stream:TStream);begin raise Exception.Create('Retained native scene stream reader');end;
procedure TResourceFadeView.WriteParent(Stream:TStream);begin raise Exception.Create('Retained native scene stream writer');end;
procedure TResourceFadeView.TickParent(const Time:TProgressTime);begin raise Exception.Create('Retained native scene progress callback');end;
procedure TResourceFadeView.ReadFromStream(Stream:TStream);
begin if Stream<>nil then begin ReadParent(Stream);
 Stream.Read(Flags,1);Stream.Read(AutoDestroy,1);
 Stream.Read(FadeSeconds,4);Stream.Read(HoldSeconds,4);
 Stream.Read(ScaleX,4);Stream.Read(ScaleY,4);Stream.Read(Left,4);Stream.Read(Top,4);
 Stream.Read(OffsetX,4);Stream.Read(OffsetY,4);
end;end;
procedure TResourceFadeView.WriteToStream(Stream:TStream);
begin if Stream<>nil then begin WriteParent(Stream);
 Stream.Write(Flags,1);Stream.Write(AutoDestroy,1);
 Stream.Write(FadeSeconds,4);Stream.Write(HoldSeconds,4);
 Stream.Write(ScaleX,4);Stream.Write(ScaleY,4);Stream.Write(Left,4);Stream.Write(Top,4);
 Stream.Write(OffsetX,4);Stream.Write(OffsetY,4);
end;end;
procedure TResourceFadeView.SetActive(NewValue:Boolean);
begin if NewValue<>Active then begin
 Active:=NewValue;
 if Active then begin
  if ffFadeIn in Flags then begin Value:=0;Phase:=0;end
  else if ffHold in Flags then begin Value:=0;Phase:=2;end
  else if ffFadeOut in Flags then begin Value:=1;Phase:=1;end
  else Active:=False;
 end;
end;end;
procedure TResourceFadeView.Advance;
begin if Active then case Phase of
 0:begin
  OnFadeIn;
  if Active then begin
   if ffHold in Flags then begin Value:=0;Phase:=2;end
   else if ffFadeOut in Flags then begin Value:=1;Phase:=1;end
   else Active:=False;
  end;
 end;
 2:begin
  OnHold;
  if Active then begin
   if ffFadeOut in Flags then begin Value:=1;Phase:=1;end
   else Active:=False;
  end;
 end;
 1:begin
  OnFadeOut;
  if Active then begin
   if RepeatCount>0 then begin Dec(RepeatCount);Active:=RepeatCount>0;end;
   if Active then begin
    if ffFadeIn in Flags then begin Value:=0;Phase:=0;Exit;end
    else if ffHold in Flags then begin Value:=0;Phase:=2;Exit;end
    else Active:=False;
   end;
   RepeatCount:=1;
  end;
 end;
end;end;
procedure TResourceFadeView.Tick(const Time:TProgressTime);
begin TickParent(Time);
 if Active then begin
  case Phase of
   0:if FadeSeconds>0 then begin Value:=Value+Time.DeltaTime/FadeSeconds;if Value>=1 then Advance;end else Advance;
   2:if HoldSeconds>0 then begin Value:=Value+Time.DeltaTime;if Value>=HoldSeconds then Advance;end else Advance;
   1:if FadeSeconds>0 then begin Value:=Value-Time.DeltaTime/FadeSeconds;if Value<=0 then Advance;end else Advance;
  end;
  if not Active then if AutoDestroy then Free;
 end;
end;
end.
