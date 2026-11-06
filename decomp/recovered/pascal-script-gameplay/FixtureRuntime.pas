unit FixtureRuntime;
{ Owned CPU fixture state only; this unit is never in the production carrier. }
interface
uses SysUtils;
type PFixtureInteger=^Integer;PFixtureString=^AnsiString;
 TFixtureBinding=record Factory:Cardinal;Address:Pointer end;
 PFixtureBinding=^TFixtureBinding;
var Checks,LookupCalls,ExpectedHandle:Integer;
 FixtureContext,FixtureObject,FixtureWorld,FixtureGUI:Pointer;
 MissingObject:Boolean;
 ExpectedPosition,ExpectedArgument,ExpectedValue:Pointer;
 BindingCount:Integer;
 Bindings:array[0..127]of TFixtureBinding;
procedure Require(Condition:Boolean);
function MakeBinding(Factory:Cardinal;Address:Pointer):Pointer;
implementation
procedure Require(Condition:Boolean);
begin
 Inc(Checks);
 if not Condition then raise Exception.Create('Script59 owned CPU check failed #'+IntToStr(Checks));
end;
function MakeBinding(Factory:Cardinal;Address:Pointer):Pointer;
begin
 Require(BindingCount<128);
 Bindings[BindingCount].Factory:=Factory;
 Bindings[BindingCount].Address:=Address;
 Result:=@Bindings[BindingCount];Inc(BindingCount);
end;
end.
