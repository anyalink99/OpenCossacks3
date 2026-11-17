library Tx64WidthsProbe;
uses Tx64Widths, Tx64State, Tx64WidthsLayout;
var Address:TMemoryAddress; Scalar:TScalar32; Width:Integer; Flag:Boolean;
procedure Keep;
begin ClearAddress(Address); Width:=ScalarWidth(Scalar,Flag)+WidthBytes(Width)+ClampScale(Width);
 Width:=Width+SizeAddress+SizeRegister+SizeScalar+OffsetBase+OffsetIndex+OffsetScale+OffsetDisplacement; end;
exports Keep;
begin end.
