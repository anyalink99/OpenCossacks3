unit C3ClosureDescriptors;
interface
uses SysUtils,C3DescriptorCore;
type
 TFunctionTail=class(TFunction)
  function FindTail(const AName:AnsiString;Category:Byte;LocalOnly:Boolean):Pointer;
 end;
implementation
function TFunctionTail.FindTail(const AName:AnsiString;Category:Byte;LocalOnly:Boolean):Pointer;
begin if Category in[0,4]then Result:=Arguments.FindName(AName,True)else Result:=nil;if Result=nil then Result:=BaseFind(AName,Category,LocalOnly);end;
end.
