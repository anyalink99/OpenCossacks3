unit NumericNative;
{ Uninstalled declarations for retained native services. Borrowed class views
  do not grant allocation, destruction, copying or managed lifetime authority. }
{$C-}{$R-}{$Q-}{$B-}
interface
uses NumericViews;
function N00705944_Pointer_NoArgs():Pointer;
function N00851CB8_Single_Pointer(A0:Pointer):Single;
function N00705D48_Boolean_Pointer(A0:Pointer):Boolean;
function N00705D38_Pointer_Pointer(A0:Pointer):Pointer;
function N00706090_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;
type TM007D4D78_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
type TM007CC45C_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
type TM007CC340_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
function N007CE56C_Single_Pointer(A0:Pointer):Single;
function N00705DBC_Pointer_Pointer(A0:Pointer):Pointer;
function N007060D8_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;
type TM007BE1C0_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
type TM007BE2AC_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
type TM007BE398_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
type TM007BE484_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
type TM007B40C4_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
type TM007B4218_Void_Pointer_Pointer=class(TObject)public function Invoke():TVector3;end;
function N007B4644_Single_Pointer(A0:Pointer):Single;
function N00710248_Pointer_Pointer(A0:Pointer):Pointer;
function N00863FDC_Single_Pointer_AnsiString(A0:Pointer;const A1:AnsiString):Single;
function N00864238_Single_Pointer_Integer(A0:Pointer;A1:Integer):Single;
function N007061C8_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;
function N007101F0_Pointer_Pointer(A0:Pointer):Pointer;
function N007712D4_Single_Pointer(A0:Pointer):Single;
function N007E5FA8_Pointer_Pointer(A0:Pointer):Pointer;
function N007063AC_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;
function N00742070_Pointer_Pointer(A0:Pointer):Pointer;
function N00710228_Pointer_Pointer(A0:Pointer):Pointer;
function N00872E90_Single_Pointer(A0:Pointer):Single;
function N007101F8_Pointer_Pointer(A0:Pointer):Pointer;
function N0057D0BC_Single_Pointer(A0:Pointer):Single;
function N00710220_Pointer_Pointer(A0:Pointer):Pointer;
function N0080C370_Single_Pointer(A0:Pointer):Single;
function N005BBCC0_Single_Pointer_Integer(A0:Pointer;A1:Integer):Single;
function N0076046C_Pointer_Pointer_AnsiString(A0:Pointer;const A1:AnsiString):Pointer;
function N0075F3C0_Byte_Pointer(A0:Pointer):Byte;
function F60_N00705944_Pointer_NoArgs():Pointer;
type TF60_M00739BF8_Pointer_Pointer_Single_Single_Single=class(TObject)public function Invoke():Pointer;end;
type TF60_M00811E70_Single_Pointer=class(TObject)public function Invoke(A1:Single;A2:Single;A3:Single):Single;end;
type TF60_M00811ED4_Single_Pointer=class(TObject)public function Invoke(A1:Single;A2:Single;A3:Single):Single;end;
type PBorrowed0064761C=^TBorrowed0064761C;TBorrowed0064761C=packed record
Reserved0:array[0..79]of Byte;
At50:Pointer;
end;
type PBorrowed0064767C=^TBorrowed0064767C;TBorrowed0064767C=packed record
Reserved0:array[0..79]of Byte;
At50:Pointer;
end;
type PBorrowed006476DC=^TBorrowed006476DC;TBorrowed006476DC=packed record
Reserved0:array[0..79]of Byte;
At50:Pointer;
end;
type PBorrowed006486F8=^TBorrowed006486F8;TBorrowed006486F8=packed record
Reserved0:array[0..203]of Byte;
AtCC:Pointer;
end;
type PBorrowed006487B0=^TBorrowed006487B0;TBorrowed006487B0=packed record
Reserved0:array[0..203]of Byte;
AtCC:Pointer;
end;
type PBorrowed0064BE7C=^TBorrowed0064BE7C;TBorrowed0064BE7C=packed record
Reserved0:array[0..203]of Byte;
AtCC:TM007D4D78_Void_Pointer_Pointer;
end;
type PBorrowed0064BEC0=^TBorrowed0064BEC0;TBorrowed0064BEC0=packed record
Reserved0:array[0..203]of Byte;
AtCC:TM007D4D78_Void_Pointer_Pointer;
end;
type PBorrowed0064BF00=^TBorrowed0064BF00;TBorrowed0064BF00=packed record
Reserved0:array[0..203]of Byte;
AtCC:TM007D4D78_Void_Pointer_Pointer;
end;
type PBorrowed00651C88=^TBorrowed00651C88;TBorrowed00651C88=packed record
Reserved0:array[0..407]of Byte;
At198:Pointer;
At19C:Boolean;
end;
type PBorrowed00655E74=^TBorrowed00655E74;TBorrowed00655E74=packed record
Reserved0:array[0..163]of Byte;
AtA4:Pointer;
end;
type PBorrowed0067456C=^TBorrowed0067456C;TBorrowed0067456C=packed record
Reserved0:array[0..79]of Byte;
At50:Pointer;
end;
type PBorrowed0067459C=^TBorrowed0067459C;TBorrowed0067459C=packed record
Reserved0:array[0..79]of Byte;
At50:Pointer;
end;
type PBorrowed00675CB8=^TBorrowed00675CB8;TBorrowed00675CB8=packed record
Reserved0:array[0..219]of Byte;
AtDC:Single;
end;
type PBorrowed0068ADFC=^TBorrowed0068ADFC;TBorrowed0068ADFC=packed record
Reserved0:array[0..27]of Byte;
At1C:Single;
end;
type PBorrowed00695334=^TBorrowed00695334;TBorrowed00695334=packed record
Reserved0:array[0..231]of Byte;
AtE8:Single;
end;
type PBorrowed00695364=^TBorrowed00695364;TBorrowed00695364=packed record
Reserved0:array[0..239]of Byte;
AtF0:Single;
end;
type PBorrowed006DF0D0=^TBorrowed006DF0D0;TBorrowed006DF0D0=packed record
Reserved0:array[0..15]of Byte;
At10:Pointer;
end;
implementation
uses SysUtils;
function N00705944_Pointer_NoArgs():Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00851CB8_Single_Pointer(A0:Pointer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00705D48_Boolean_Pointer(A0:Pointer):Boolean;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00705D38_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00706090_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007D4D78_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007CC45C_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007CC340_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007CE56C_Single_Pointer(A0:Pointer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00705DBC_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007060D8_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007BE1C0_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007BE2AC_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007BE398_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007BE484_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007B40C4_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TM007B4218_Void_Pointer_Pointer.Invoke():TVector3;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007B4644_Single_Pointer(A0:Pointer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00710248_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00863FDC_Single_Pointer_AnsiString(A0:Pointer;const A1:AnsiString):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00864238_Single_Pointer_Integer(A0:Pointer;A1:Integer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007061C8_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007101F0_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007712D4_Single_Pointer(A0:Pointer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007E5FA8_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007063AC_Pointer_Pointer_Integer(A0:Pointer;A1:Integer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00742070_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00710228_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00872E90_Single_Pointer(A0:Pointer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N007101F8_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N0057D0BC_Single_Pointer(A0:Pointer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N00710220_Pointer_Pointer(A0:Pointer):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N0080C370_Single_Pointer(A0:Pointer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N005BBCC0_Single_Pointer_Integer(A0:Pointer;A1:Integer):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N0076046C_Pointer_Pointer_AnsiString(A0:Pointer;const A1:AnsiString):Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function N0075F3C0_Byte_Pointer(A0:Pointer):Byte;begin raise Exception.Create('Uninstalled retained native boundary');end;
function F60_N00705944_Pointer_NoArgs():Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TF60_M00739BF8_Pointer_Pointer_Single_Single_Single.Invoke():Pointer;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TF60_M00811E70_Single_Pointer.Invoke(A1:Single;A2:Single;A3:Single):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
function TF60_M00811ED4_Single_Pointer.Invoke(A1:Single;A2:Single;A3:Single):Single;begin raise Exception.Create('Uninstalled retained native boundary');end;
end.
