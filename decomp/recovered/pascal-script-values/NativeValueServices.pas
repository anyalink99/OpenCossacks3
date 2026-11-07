unit NativeValueServices;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ValueViews,ValueNative;
var NativeSlot_00905134:Pointer=Pointer($53590023);
var NativeSlot_0070557C:Pointer=Pointer($53590024);
var NativeSlot_008FBCBC:Pointer=Pointer($53590025);
var NativeSlot_007664A0:Pointer=Pointer($53590026);
var NativeSlot_008FBC48:Pointer=Pointer($53590027);
var NativeSlot_008FC560:Pointer=Pointer($53590028);
var NativeSlot_008FCD98:Pointer=Pointer($53590029);
var NativeSlot_008FCBE0:Pointer=Pointer($5359002A);
var NativeSlot_008FBAE4:Pointer=Pointer($5359002B);
var NativeSlot_008FC424:Pointer=Pointer($5359002C);
var NativeSlot_008FBD84:Pointer=Pointer($5359002D);
var NativeSlot_008FBE68:Pointer=Pointer($5359002E);
var NativeSlot_00905280:Pointer=Pointer($5359002F);
var NativeSlot_009043D4:Pointer=Pointer($53590030);
var NativeSlot_008FFF7C:Pointer=Pointer($53590031);
var NativeSlot_00446064:Pointer=Pointer($53590032);
var NativeSlot_008FBE30:Pointer=Pointer($53590033);
var NativeSlot_008FC56C:Pointer=Pointer($53590034);
var NativeSlot_0055C098:Pointer=Pointer($53590035);
var NativeSlot_0085FAC4:Pointer=Pointer($53590036);
var NativeSlot_0075E9E4:Pointer=Pointer($53590037);
var NativeSlot_009052C4:Pointer=Pointer($53590038);
var NativeSlot_008FC60C:Pointer=Pointer($53590039);
var NativeSlot_0090527C:Pointer=Pointer($5359003A);
var NativeData_008FB058_Byte:Byte=$53;
var NativeData_008FB058_Boolean:Boolean=False;

function Service004467D4_V414():Pointer;
function Service0047CF44_V677(A0:Pointer):AnsiString;
function Service004CC40C_V103(A0:Pointer):Boolean;
function Service0055E65C_V593(A0:Pointer):Pointer;
function Service005658F4_V512(A0:Pointer;A1:Integer):Pointer;
procedure Service0057D328_V900(A0:Pointer;A1:Byte);
function Service0057D3A0_V899(A0:Pointer):Byte;
function Service005DA9DC_V548(A0:Byte):AnsiString;
function Service005F1648_V28(A0:Pointer):Pointer;
procedure Service005F3D64_V73(A0:Pointer);
function Service005F6390_V887(A0:Pointer):Boolean;
function Service005F6AE4_V65(A0:Pointer):Integer;
function Service00705944_V0():Pointer;
function Service007175D0_V508(A0:Pointer;A1:Byte):Pointer;
function Service00753CA0_V557(A0:Pointer):AnsiString;
function Service00753D44_V556(A0:Pointer):AnsiString;
function Service0076088C_V623(A0:Pointer):Pointer;
procedure Service00767FDC_V489(A0:Integer);
function Service00768DEC_V95(A0:Pointer):Pointer;
procedure Service00778268_V586(A0:Pointer);
procedure Service0078ED10_V231(A0:Pointer;A1:Pointer;A2:Pointer);
procedure Service007B1DD0_V739(A0:Pointer;A1:Pointer);
procedure Service007B1ED0_V35(A0:Pointer;A1:Pointer);
procedure Service007C76FC_V756(A0:Pointer;A1:Integer);
procedure Service007C771C_V757(A0:Pointer;A1:Integer);
procedure Service007C773C_V125(A0:Pointer;A1:Integer);
procedure Service007C775C_V758(A0:Pointer;A1:Integer);
function Service007CA2FC_V435(A0:Pointer;const A1:AnsiString):Pointer;
function Service007CE3C0_V656(A0:Pointer):Pointer;
procedure Service007CED34_V754(A0:Pointer);
procedure Service007CED58_V744(A0:Pointer);
procedure Service0080B234_V682(A0:Pointer;A1:Single);
procedure Service0080B24C_V683(A0:Pointer;A1:Single);
function Service0080B264_V686(A0:Pointer;A1:Single):Pointer;
function Service0081FBCC_V907(A0:Pointer;A1:Integer):Pointer;
function Service0081FFC4_V884(A0:Pointer):Boolean;
function Service00820028_V885(A0:Pointer):Boolean;
function Service00820050_V886(A0:Pointer):Boolean;
function Service00846754_V184(A0:Pointer;A1:Pointer):Boolean;
function PlayerControlModeName(Mode:Byte):AnsiString;
function AnimationModeName(OrdinalBits:Cardinal):AnsiString;
function AnimationCyclesModeName(Mode:Byte):AnsiString;
function VerticalAlignmentName(Mode:Byte):AnsiString;
function HorizontalAlignmentName(Mode:Byte):AnsiString;
function PickingModeName(Mode:Byte):AnsiString;
function MovementModeName(OrdinalBits:Cardinal):AnsiString;
function GridFormatName(Mode:Byte):AnsiString;
function RelativePositionName(OrdinalBits:Cardinal):AnsiString;
function RelativeQuarterName(OrdinalBits:Cardinal):AnsiString;
procedure Service00858DB0_V843(A0:Pointer;A1:Single);
function Service008590E0_V889(A0:Pointer;A1:Integer):Pointer;
function Service00860340_V612(A0:Pointer):Pointer;
function Service00867F24_V894(A0:Pointer):Pointer;
function Service00867F2C_V914():Integer;
function Service0086C89C_V346(A0:Pointer):AnsiString;
function Service00870AE0_V367(A0:Pointer;const A1:AnsiString):Pointer;
function Service00870B20_V526(A0:Pointer;const A1:AnsiString):Pointer;
function Service00872CE4_V896(A0:Pointer):Pointer;
procedure Service00889384_V187(A0:Pointer;A1:Single);
procedure Service0088D8E8_V904(A0:Byte);
function Service0088D8F0_V902(A0:Boolean):Boolean;
implementation
{ function Service00425DDC_V883(A0:Pointer):Integer }


{ function Service004467D4_V414():Pointer }
function Service004467D4_V414():Pointer;
label Missing;
begin
 if (NativeSlot_008FFF7C<>nil) then goto Missing;
 NativeSlot_008FFF7C:=N00404544_Pointer_Pointer_Byte(NativeSlot_00446064,Byte(1));
 Missing:
 Result:=NativeSlot_008FFF7C;
 ;
end;

{ function Service0047CF44_V677(A0:Pointer):AnsiString }
function Service0047CF44_V677(A0:Pointer):AnsiString;
begin
 Result:=N00403310_AnsiString_Integer(0);
 ;
end;

{ function Service004CC40C_V103(A0:Pointer):Boolean }
function Service004CC40C_V103(A0:Pointer):Boolean;
begin
 Result:=(PField90_Pointer(A0)^.Value<>nil);
 ;
end;

{ function Service0055E65C_V593(A0:Pointer):Pointer }
function Service0055E65C_V593(A0:Pointer):Pointer;
var Owner0:PKeeper_55E65C_Owner0;
begin
 Owner0:=PKeeper_55E65C_Owner0(A0);
 Result:=N00404730_Pointer_Pointer_Pointer(N00425C6C_Pointer_Pointer(Owner0),NativeSlot_0055C098);
 ;
end;

{ function Service005658F4_V512(A0:Pointer;A1:Integer):Pointer }
function Service005658F4_V512(A0:Pointer;A1:Integer):Pointer;
begin
 Result:=PIndexPointer(PField8_Pointer(PField158_Pointer(A0)^.Value)^.Value)^[A1];
 ;
end;

{ procedure Service0057D328_V900(A0:Pointer;A1:Byte) }
procedure Service0057D328_V900(A0:Pointer;A1:Byte);
begin
 PField0_Byte(NativeSlot_008FC60C)^.Value:=A1;
 ;
end;

{ function Service0057D3A0_V899(A0:Pointer):Byte }
function Service0057D3A0_V899(A0:Pointer):Byte;
begin
 Result:=PField0_Byte(NativeSlot_008FC60C)^.Value;
 ;
end;

{ function Service005DA9DC_V548(A0:Byte):AnsiString }
function Service005DA9DC_V548(A0:Byte):AnsiString;
var Value0:Byte;
begin
 Value0:=A0;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FBE30)^[Integer(Value0)]);
 ;
end;

{ function Service005F1648_V28(A0:Pointer):Pointer }
function Service005F1648_V28(A0:Pointer):Pointer;
var Owner0:PKeeper_5F1648_Owner0;
begin
 Owner0:=PKeeper_5F1648_Owner0(A0);
 Result:=N005F1614_Pointer_Pointer(N004CC3E4_Pointer_Pointer(Owner0));
 ;
end;

{ procedure Service005F3D64_V73(A0:Pointer) }
procedure Service005F3D64_V73(A0:Pointer);
begin
 N004A96C4_Void_Pointer(PField1B0_Pointer(A0)^.Value);
 ;
end;

{ function Service005F6390_V887(A0:Pointer):Boolean }
function Service005F6390_V887(A0:Pointer):Boolean;
begin
 Result:=(A0=NativeSlot_009043D4);
 ;
end;

{ function Service005F6AE4_V65(A0:Pointer):Integer }
function Service005F6AE4_V65(A0:Pointer):Integer;
begin
 Result:=N005F6BF0_Integer_Pointer_Pointer(A0,PField268_Pointer(A0)^.Value);
 ;
end;

{ function Service00705944_V0():Pointer }
function Service00705944_V0():Pointer;
label Missing;
begin
 if (NativeSlot_00905134<>nil) then goto Missing;
 NativeSlot_00905134:=N005192F8_Pointer_Pointer_Byte_AnsiString_Integer(NativeSlot_0070557C,Byte(1),'DMScript',0);
 Missing:
 Result:=NativeSlot_00905134;
 ;
end;

{ function Service007175D0_V508(A0:Pointer;A1:Byte):Pointer }
function Service007175D0_V508(A0:Pointer;A1:Byte):Pointer;
var Value0:Byte;Owner1:PKeeper_7175D0_Owner1;
begin
 Value0:=A1;
 Owner1:=PKeeper_7175D0_Owner1(A0);
 PFieldD2_Byte(N007101F0_Pointer_Pointer(Owner1))^.Value:=Value0;
 PField98_Byte(PField70_Pointer(Owner1)^.Value)^.Value:=Value0;
 Result:=PField70_Pointer(Owner1)^.Value;
 ;
end;

{ function Service00753CA0_V557(A0:Pointer):AnsiString }
function Service00753CA0_V557(A0:Pointer):AnsiString;
var Owner0:PKeeper_753CA0_Owner0;
begin
 Owner0:=PKeeper_753CA0_Owner0(A0);
 Result:=PField8_AnsiString(PField13C_Pointer(Owner0)^.Value)^.Value;
 ;
end;

{ function Service00753D44_V556(A0:Pointer):AnsiString }
function Service00753D44_V556(A0:Pointer):AnsiString;
var Owner0:PKeeper_753D44_Owner0;
begin
 Owner0:=PKeeper_753D44_Owner0(A0);
 Result:=PField8_AnsiString(PField138_Pointer(Owner0)^.Value)^.Value;
 ;
end;

{ function Service0076088C_V623(A0:Pointer):Pointer }
function Service0076088C_V623(A0:Pointer):Pointer;
var Owner0:PKeeper_76088C_Owner0;
begin
 Owner0:=PKeeper_76088C_Owner0(A0);
 Result:=N00404730_Pointer_Pointer_Pointer(N00425C6C_Pointer_Pointer(Owner0),NativeSlot_0075E9E4);
 ;
end;

{ procedure Service00767FDC_V489(A0:Integer) }
procedure Service00767FDC_V489(A0:Integer);
var Value0:Integer;
begin
 Value0:=A0;
 TDispatch48_Void_NoArgs(PField34_Pointer(Value0)^.Value).Invoke;
 N007680B4_Void_Integer(Value0);
 ;
end;

{ function Service00768DEC_V95(A0:Pointer):Pointer }
function Service00768DEC_V95(A0:Pointer):Pointer;
var Owner0:PKeeper_768DEC_Owner0;
begin
 Owner0:=PKeeper_768DEC_Owner0(A0);
 Result:=N00404730_Pointer_Pointer_Pointer(N00425C6C_Pointer_Pointer(Owner0),NativeSlot_007664A0);
 ;
end;

{ procedure Service00778268_V586(A0:Pointer) }
procedure Service00778268_V586(A0:Pointer);
label Missing;
var Owner0:PKeeper_778268_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_778268_Owner0(A0);
 Value1:=N0077808C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 N007780D4_Void_Pointer(Owner0);
 Missing:
 ;
end;

{ procedure Service0078ED10_V231(A0:Pointer;A1:Pointer;A2:Pointer) }
procedure Service0078ED10_V231(A0:Pointer;A1:Pointer;A2:Pointer);
var Owner0:PKeeper_78ED10_Owner0;Owner1:PKeeper_78ED10_Owner1;
begin
 Owner0:=PKeeper_78ED10_Owner0(A2);
 Owner1:=PKeeper_78ED10_Owner1(A1);
 N0078ED30_Void_Pointer_Pointer(A0,Owner1);
 PFieldA8_Pointer(Owner1)^.Value:=Owner0;
 N0078EC30_Void_Pointer_Pointer(Owner0,Owner1);
 ;
end;

{ procedure Service007B1DD0_V739(A0:Pointer;A1:Pointer) }
procedure Service007B1DD0_V739(A0:Pointer;A1:Pointer);
label Missing;
var Owner0:PKeeper_7B1DD0_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_7B1DD0_Owner0(A0);
 Value1:=N007B1F14_Pointer_Pointer(Owner0);
 if (Integer(Value1)<0) then goto Missing;
 N007B1DF0_Void_Pointer_Pointer(Owner0,Value1);
 N007BE054_Void_Pointer(Owner0);
 Missing:
 ;
end;

{ procedure Service007B1ED0_V35(A0:Pointer;A1:Pointer) }
procedure Service007B1ED0_V35(A0:Pointer;A1:Pointer);
label Missing;
var Owner0:PKeeper_7B1ED0_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_7B1ED0_Owner0(A0);
 Value1:=N007B1F14_Pointer_Pointer(Owner0);
 if (Integer(Value1)<0) then goto Missing;
 N007B1DF0_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure Service007C76FC_V756(A0:Pointer;A1:Integer) }
procedure Service007C76FC_V756(A0:Pointer;A1:Integer);
begin
 PFieldAC_Integer(PFieldA4_Pointer(A0)^.Value)^.Value:=A1;
 ;
end;

{ procedure Service007C771C_V757(A0:Pointer;A1:Integer) }
procedure Service007C771C_V757(A0:Pointer;A1:Integer);
begin
 PFieldB0_Integer(PFieldA4_Pointer(A0)^.Value)^.Value:=A1;
 ;
end;

{ procedure Service007C773C_V125(A0:Pointer;A1:Integer) }
procedure Service007C773C_V125(A0:Pointer;A1:Integer);
begin
 PFieldB4_Integer(PFieldA4_Pointer(A0)^.Value)^.Value:=A1;
 ;
end;

{ procedure Service007C775C_V758(A0:Pointer;A1:Integer) }
procedure Service007C775C_V758(A0:Pointer;A1:Integer);
begin
 PFieldBC_Integer(PFieldA4_Pointer(A0)^.Value)^.Value:=A1;
 ;
end;

{ function Service007CA2FC_V435(A0:Pointer;A1:AnsiString):Pointer }
function Service007CA2FC_V435(A0:Pointer;const A1:AnsiString):Pointer;
begin
 Result:=N00863A38_Pointer_Pointer_AnsiString(PField10_Pointer(PField28_Pointer(PFieldC8_Pointer(A0)^.Value)^.Value)^.Value,A1);
 ;
end;

{ function Service007CE3C0_V656(A0:Pointer):Pointer }
function Service007CE3C0_V656(A0:Pointer):Pointer;
begin
 Result:=N0081FBC4_Pointer_Pointer(PField98_Pointer(A0)^.Value);
 ;
end;

{ procedure Service007CED34_V754(A0:Pointer) }
procedure Service007CED34_V754(A0:Pointer);
label Missing;
var Owner0:PKeeper_7CED34_Owner0;
begin
 Owner0:=PKeeper_7CED34_Owner0(A0);
 if (PFieldA0_Byte(Owner0)^.Value=0) then goto Missing;
 N007CE90C_Void_Pointer(Owner0);
 Missing:
 N007CE9C0_Void_Pointer(Owner0);
 N007CEB60_Void_Pointer(Owner0);
 ;
end;

{ procedure Service007CED58_V744(A0:Pointer) }
procedure Service007CED58_V744(A0:Pointer);
label Missing;
var Owner0:PKeeper_7CED58_Owner0;
begin
 Owner0:=PKeeper_7CED58_Owner0(A0);
 if (PFieldA0_Byte(Owner0)^.Value=0) then goto Missing;
 N007CE98C_Void_Pointer(Owner0);
 Missing:
 N007CEB40_Void_Pointer(Owner0);
 N007CED14_Void_Pointer(Owner0);
 ;
end;

{ procedure Service0080B234_V682(A0:Pointer;A1:Single) }
procedure Service0080B234_V682(A0:Pointer;A1:Single);
var Bits1:Integer absolute A1;
begin
 PFieldB0_Integer(A0)^.Value:=Bits1;
 TDispatchA0_Void_NoArgs(A0).Invoke;
 ;
end;

{ procedure Service0080B24C_V683(A0:Pointer;A1:Single) }
procedure Service0080B24C_V683(A0:Pointer;A1:Single);
var Bits1:Integer absolute A1;
begin
 PFieldB4_Integer(A0)^.Value:=Bits1;
 TDispatchA0_Void_NoArgs(A0).Invoke;
 ;
end;

{ function Service0080B264_V686(A0:Pointer;A1:Single):Pointer }
function Service0080B264_V686(A0:Pointer;A1:Single):Pointer;
var Bits1:Integer absolute A1;
begin
 PField10C_Integer(A0)^.Value:=Bits1;
 Result:=TDispatchA0_Pointer_NoArgs(A0).Invoke;
 ;
end;

{ function Service0081FBCC_V907(A0:Pointer;A1:Integer):Pointer }
function Service0081FBCC_V907(A0:Pointer;A1:Integer):Pointer;
begin
 Result:=PIndexPointer(PField8_Pointer(PField2C_Pointer(A0)^.Value)^.Value)^[A1];
 ;
end;

{ function Service0081FFC4_V884(A0:Pointer):Boolean }
function Service0081FFC4_V884(A0:Pointer):Boolean;
begin
 Result:=((PField7C_Integer(A0)^.Value and 1)<>0);
 ;
end;

{ function Service00820028_V885(A0:Pointer):Boolean }
function Service00820028_V885(A0:Pointer):Boolean;
begin
 Result:=((PField7C_Integer(A0)^.Value and 4)<>0);
 ;
end;

{ function Service00820050_V886(A0:Pointer):Boolean }
function Service00820050_V886(A0:Pointer):Boolean;
begin
 Result:=((PField7C_Integer(A0)^.Value and 8)<>0);
 ;
end;

{ function Service00846754_V184(A0:Pointer;A1:Pointer):Boolean }
function Service00846754_V184(A0:Pointer;A1:Pointer):Boolean;
label Missing,Branch1;
begin
 if (A1=nil) then goto Missing;
 if (PField8_Byte(A1)^.Value<>0) then goto Branch1;
 Missing:
 Result:=False;
 Exit;
 Branch1:
 Result:=Boolean(Byte(1));
 ;
end;

{ function PlayerControlModeName(A0:Byte):AnsiString }
function PlayerControlModeName(Mode:Byte):AnsiString;
var Value0:Byte;
begin
 Value0:=Mode;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FBCBC)^[Integer(Value0)]);
 ;
end;

{ function AnimationModeName(A0:Pointer):AnsiString }
function AnimationModeName(OrdinalBits:Cardinal):AnsiString;
var Value:Cardinal;
begin
 Value:=OrdinalBits;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FBC48)^[Integer(Byte(Value))]);
end;

{ function AnimationCyclesModeName(A0:Byte):AnsiString }
function AnimationCyclesModeName(Mode:Byte):AnsiString;
var Value0:Byte;
begin
 Value0:=Mode;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FCD98)^[Integer(Value0)]);
 ;
end;

{ function VerticalAlignmentName(A0:Byte):AnsiString }
function VerticalAlignmentName(Mode:Byte):AnsiString;
var Value0:Byte;
begin
 Value0:=Mode;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FBD84)^[Integer(Value0)]);
 ;
end;

{ function HorizontalAlignmentName(A0:Byte):AnsiString }
function HorizontalAlignmentName(Mode:Byte):AnsiString;
var Value0:Byte;
begin
 Value0:=Mode;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FBE68)^[Integer(Value0)]);
 ;
end;

{ function PickingModeName(A0:Byte):AnsiString }
function PickingModeName(Mode:Byte):AnsiString;
var Value0:Byte;
begin
 Value0:=Mode;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FC56C)^[Integer(Value0)]);
 ;
end;

{ function MovementModeName(A0:Pointer):AnsiString }
function MovementModeName(OrdinalBits:Cardinal):AnsiString;
var Value:Cardinal;
begin
 Value:=OrdinalBits;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FC560)^[Integer(Byte(Value))]);
end;

{ function GridFormatName(A0:Byte):AnsiString }
function GridFormatName(Mode:Byte):AnsiString;
var Value0:Byte;
begin
 Value0:=Mode;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FC424)^[Integer(Value0)]);
 ;
end;

{ function RelativePositionName(A0:Pointer):AnsiString }
function RelativePositionName(OrdinalBits:Cardinal):AnsiString;
var Value:Cardinal;
begin
 Value:=OrdinalBits;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FCBE0)^[Integer(Byte(Value))]);
end;

{ function RelativeQuarterName(A0:Pointer):AnsiString }
function RelativeQuarterName(OrdinalBits:Cardinal):AnsiString;
var Value:Cardinal;
begin
 Value:=OrdinalBits;
 Result:=AnsiString(PIndexPointer(NativeSlot_008FBAE4)^[Integer(Byte(Value))]);
end;

{ procedure Service00858DB0_V843(A0:Pointer;A1:Single) }
procedure Service00858DB0_V843(A0:Pointer;A1:Single);
var Bits1:Integer absolute A1;
begin
 PField8_Integer(A0)^.Value:=Bits1;
 ;
end;

{ function Service008590E0_V889(A0:Pointer;A1:Integer):Pointer }
function Service008590E0_V889(A0:Pointer;A1:Integer):Pointer;
begin
 Result:=PIndexPointer(PField8_Pointer(PField4_Pointer(A0)^.Value)^.Value)^[A1];
 ;
end;

{ function Service00860340_V612(A0:Pointer):Pointer }
function Service00860340_V612(A0:Pointer):Pointer;
var Owner0:PKeeper_860340_Owner0;
begin
 Owner0:=PKeeper_860340_Owner0(A0);
 Result:=N00404730_Pointer_Pointer_Pointer(N00425C6C_Pointer_Pointer(Owner0),NativeSlot_0085FAC4);
 ;
end;

{ function Service00867F24_V894(A0:Pointer):Pointer }
function Service00867F24_V894(A0:Pointer):Pointer;
begin
 Result:=NativeSlot_00905280;
 ;
end;

{ function Service00867F2C_V914():Integer }
function Service00867F2C_V914():Integer;
begin
 Result:=Integer(NativeSlot_0090527C);
 ;
end;

{ function Service0086C89C_V346(A0:Pointer):AnsiString }
function Service0086C89C_V346(A0:Pointer):AnsiString;
var Owner0:PKeeper_86C89C_Owner0;
begin
 Owner0:=PKeeper_86C89C_Owner0(A0);
 Result:=PField3C_AnsiString(PField210_Pointer(Owner0)^.Value)^.Value;
 ;
end;

{ function Service00870AE0_V367(A0:Pointer;A1:AnsiString):Pointer }
function Service00870AE0_V367(A0:Pointer;const A1:AnsiString):Pointer;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00870B20_Pointer_Pointer_AnsiString(A0,A1);
 if (Value0=nil) then goto Missing;
 Result:=N00425A7C_Pointer_Pointer(Value0);
 Exit;
 Missing:
 Result:=Pointer(-1);
 ;
end;

{ function Service00870B20_V526(A0:Pointer;A1:AnsiString):Pointer }
function Service00870B20_V526(A0:Pointer;const A1:AnsiString):Pointer;
begin
 Result:=N004F0D48_Pointer_Pointer_AnsiString(PField34_Pointer(PField38_Pointer(A0)^.Value)^.Value,A1);
 ;
end;

{ function Service00872CE4_V896(A0:Pointer):Pointer }
function Service00872CE4_V896(A0:Pointer):Pointer;
begin
 Result:=NativeSlot_009052C4;
 ;
end;

{ procedure Service00889384_V187(A0:Pointer;A1:Single) }
procedure Service00889384_V187(A0:Pointer;A1:Single);
var Bits1:Integer absolute A1;
begin
 PField14_Integer(A0)^.Value:=Bits1;
 ;
end;

{ procedure Service0088D8E8_V904(A0:Byte) }
procedure Service0088D8E8_V904(A0:Byte);
begin
 NativeData_008FB058_Byte:=A0;
 ;
end;

{ function Service0088D8F0_V902(A0:Boolean):Boolean }
function Service0088D8F0_V902(A0:Boolean):Boolean;
begin
 Result:=NativeData_008FB058_Boolean;
 ;
end;
end.
