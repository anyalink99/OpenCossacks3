unit Tx64MnemonicLifetime;
interface
uses SysUtils;
{$A8}{$R-}{$Q-}
type
 { This factory is always rebound to original class cell00517114 and its
   native constructor; the compiler's view/VMT is never allocated. }
 TNativeListFactory = class
  Native04: array[0..23] of Byte;
  constructor CreateNative;
 end;
 TNameGroupFactory = class
  Name: AnsiString;
  Overloads: TNativeListFactory;
  constructor CreateGroup(const AName: AnsiString); virtual;
 end;
implementation
constructor TNameGroupFactory.CreateGroup(const AName: AnsiString);
begin
 Name:=AName;
 Overloads:=TNativeListFactory.CreateNative;
end;
constructor TNativeListFactory.CreateNative;
begin raise Exception.Create('original TDSList factory with native VMT'); end;
end.
