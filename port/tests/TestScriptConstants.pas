unit TestScriptConstants;
{ Script engine: global constants as the game declares them in its script headers (LoadGlobal reads
  'name=value' pairs and creates each with TDSUnit.Sub_0051A620). Expected values follow the Delphi
  semantics of the native constant expression parser (0x519638 and the routines below it). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Variants, fpcunit, testregistry, dsBase, dsUnit;

type
  TTestScriptConstants = class(TTestCase)
  private
    FUnit: TDSUnit;
    function Add(const Text: string): TDSConstant;
    procedure CheckInt(const Text: string; Expected: Integer);
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestManyConstantsInOneUnit;
    procedure TestNameIsTheIdentifier;
    procedure TestIntegerExpressions;
    procedure TestStringAndBoolean;
    procedure TestConstantReference;
    procedure TestDuplicateIsRejected;
    procedure TestBadSyntaxIsRejected;
    procedure TestTextOfFloatConstant;
  end;

implementation

procedure TTestScriptConstants.SetUp;
begin
  FUnit := TDSUnit.Create('test', [], nil);
end;

procedure TTestScriptConstants.TearDown;
begin
  FreeAndNil(FUnit);
end;

function TTestScriptConstants.Add(const Text: string): TDSConstant;
begin
  Result := FUnit.Sub_0051A620(Text);
end;

procedure TTestScriptConstants.CheckInt(const Text: string; Expected: Integer);
var
  C: TDSConstant;
begin
  C := Add(Text);
  AssertNotNull('not created: ' + Text, C);
  AssertEquals('type of ' + Text, 'integer', TDSTypeBase(C.FDataType).FName);
  AssertEquals('value of ' + Text, Expected, Integer(C.FValue));
end;

procedure TTestScriptConstants.TestManyConstantsInOneUnit;
var
  I: Integer;
begin
  { regression: the name was read from the token after the identifier ('='), so only the first constant of a
    unit was created and LoadGlobal failed on all the others }
  for I := 0 to 49 do
    AssertNotNull('constant ' + IntToStr(I), Add(Format('gc_c%d=%d;', [I, I])));
end;

procedure TTestScriptConstants.TestNameIsTheIdentifier;
begin
  AssertEquals('gc_ResCount', Add('gc_ResCount=7;').FName);
  AssertNotNull(FUnit.Sub_0051FC74('gc_ResCount'));
  AssertNull(FUnit.Sub_0051FC74('='));
end;

procedure TTestScriptConstants.TestIntegerExpressions;
begin
  CheckInt('a=7;', 7);
  CheckInt('b = 1 shl 2', 4);
  CheckInt('c=1 shl 22;', 1 shl 22);
  CheckInt('d=2+3*4;', 14);
  CheckInt('e=(2+3)*4;', 20);
  CheckInt('f=-2;', -2);
  CheckInt('g=17 div 5;', 3);
  CheckInt('h=17 mod 5;', 2);
  CheckInt('i=(1 shl 3) or 1;', 9);
  CheckInt('j=6 and 3;', 2);
  CheckInt('k=6 xor 3;', 5);
  CheckInt('l=10-4-3;', 3);
  CheckInt('m=not 0;', -1);
end;

procedure TTestScriptConstants.TestStringAndBoolean;
var
  C: TDSConstant;
begin
  C := Add('gc_quickplay_roomname=''qp'';');
  AssertNotNull(C);
  AssertEquals('string', TDSTypeBase(C.FDataType).FName);
  AssertEquals('qp', string(C.FValue));
  C := Add('t=true;');
  AssertNotNull(C);
  AssertEquals(True, Boolean(C.FValue));
  C := Add('u=2>1;');
  AssertNotNull(C);
  AssertEquals(True, Boolean(C.FValue));
end;

procedure TTestScriptConstants.TestConstantReference;
begin
  CheckInt('gc_MaxCountryCount=8;', 8);
  CheckInt('gc_twice=gc_MaxCountryCount*2;', 16);
end;

procedure TTestScriptConstants.TestDuplicateIsRejected;
begin
  AssertNotNull(Add('dup=1;'));
  AssertNull(Add('dup=2;'));
end;

procedure TTestScriptConstants.TestBadSyntaxIsRejected;
begin
  AssertNull(Add('=1;'));
  AssertNull(Add('x 1;'));
  AssertNull(Add('y=;'));
end;

{ the text of a float constant is Delphi 7's FloatToStr of its value (0x5205FC -> @VarToLStr 0x41D16C -> 0x40EA70);
  gc_economy_exp of the game's scripts was '0.0000199999994947575' in the port }
procedure TTestScriptConstants.TestTextOfFloatConstant;
var
  C: TDSConstant;
  Sep: Char;
begin
  Sep := DefaultFormatSettings.DecimalSeparator;
  C := Add('gc_economy_exp=0.00002;');
  AssertNotNull(C);
  AssertEquals('1' + Sep + '99999994947575E-5', C.FText);
  C := Add('gc_half=0.5;');
  AssertNotNull(C);
  AssertEquals('0' + Sep + '5', C.FText);
end;

initialization
  RegisterTest(TTestScriptConstants);
end.
