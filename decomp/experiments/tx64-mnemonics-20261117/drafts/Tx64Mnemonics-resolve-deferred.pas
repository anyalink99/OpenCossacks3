unit Tx64Mnemonics;
interface
uses SysUtils, DsCodegen, Tx64State;
{$A8}{$R-}{$Q-}
type
 TNameGroupView = class;
 TMnemonicView = class;
 TNativeListView = class
  function AddNative(Value: TObject): Integer;
 end;
 TEncodingShape = packed record
  Selector: Byte;
  Prefixes: TPrefixSet;
  PrefixByte, Opcode: Byte;
 end;
 TArgumentPattern = packed record
  Kind, Native01, Width: Byte;
  Native03: array[0..2] of Byte;
 end;
 TMnemonicView = class
  Owner: TNameGroupView;
  Shape: TEncodingShape;
  Left, Right: TArgumentPattern;
  Native19: array[0..2] of Byte;
 end;
 TNameGroupView = class
  Name: AnsiString;
  Overloads: TNativeListView;
  constructor CreateNative(const AName: AnsiString); virtual;
  function CountNative: Integer;
  function ItemNative(Index: Integer): TMnemonicView;
 end;
 TMnemonicLibraryView = class
  Groups: TNativeListView;
  function CountNative: Integer;
  function GroupAtNative(Index: Integer): TNameGroupView;
  function FindGroup(const Name: AnsiString): TNameGroupView;
  function GroupFor(const Name: AnsiString): TNameGroupView;
  function Resolve(const Name: AnsiString; const Left, Right: TArgument): TMnemonicView;
 end;
implementation
function TMnemonicLibraryView.FindGroup(const Name: AnsiString): TNameGroupView;
var I: Integer;
begin
 for I:=CountNative-1 downto 0 do begin
  Result:=GroupAtNative(I);
  if SameText(Result.Name,Name)then Exit;
 end;
 Result:=nil;
end;
function TMnemonicLibraryView.GroupFor(const Name: AnsiString): TNameGroupView;
begin
 Result:=FindGroup(Name);
 if Result=nil then begin Result:=TNameGroupView.CreateNative(Name); Groups.AddNative(Result); end;
end;
function TMnemonicLibraryView.Resolve(const Name: AnsiString; const Left, Right: TArgument): TMnemonicView;
var I: Integer; Group: TNameGroupView; ExpectedKind: Byte;
begin
 Result:=nil;
 Group:=GroupFor(Name);
 if Group<>nil then begin
  for I:=0 to Group.CountNative-1 do begin
   Result:=Group.ItemNative(I);
   ExpectedKind:=Result.Left.Kind;
   if(ExpectedKind=Left.Kind)and((ExpectedKind=0)or(Result.Left.Width=Left.Width))then begin
    ExpectedKind:=Result.Right.Kind;
    if(ExpectedKind=Right.Kind)and((ExpectedKind=0)or(Result.Right.Width=Right.Width))then Exit;
   end;
  end;
  Result:=nil;
 end;
end;
constructor TNameGroupView.CreateNative(const AName: AnsiString); begin raise Exception.Create('native owning name-group constructor'); end;
function TNameGroupView.CountNative: Integer; begin raise Exception.Create('accepted overload count'); end;
function TNameGroupView.ItemNative(Index: Integer): TMnemonicView; begin raise Exception.Create('native overload lookup'); end;
function TNativeListView.AddNative(Value: TObject): Integer; begin raise Exception.Create('native owning list add'); end;
function TMnemonicLibraryView.CountNative: Integer; begin raise Exception.Create('accepted group count'); end;
function TMnemonicLibraryView.GroupAtNative(Index: Integer): TNameGroupView; begin raise Exception.Create('native group lookup'); end;
end.
