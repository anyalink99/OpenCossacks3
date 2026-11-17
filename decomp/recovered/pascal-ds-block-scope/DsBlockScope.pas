unit DsBlockScope;
interface
uses SysUtils,C3DescriptorCore;
type
 TBlockListFactory=class(TList)
  constructor CreateOwned(AOwner:TBase;OnlyOwned:Boolean);
 end;
 TProgramBlock=class(TCompileType)
  Children:TList;
  ProgramObject:TCompileType;
  procedure AddBlock(Block:TProgramBlock);virtual;abstract;
  constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
  destructor Destroy;override;
  constructor CreateBlock(AOwner:TBase;AProgram:TCompileType);
  procedure Notify(Code:Byte;Value:TBase);override;
  function NewChild:TProgramBlock;
  function ChildAt(Index:Integer):TProgramBlock;
 end;
implementation
constructor TProgramBlock.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);
begin Children:=TBlockListFactory.CreateOwned(Self,True);inherited Create(AName,AFlags,AOwner);end;
destructor TProgramBlock.Destroy;
begin inherited Destroy;CleanFree(Children);end;
constructor TProgramBlock.CreateBlock(AOwner:TBase;AProgram:TCompileType);
begin ProgramObject:=AProgram;inherited CreateFunction('',[],AOwner,nil,0);end;
procedure TProgramBlock.Notify(Code:Byte;Value:TBase);
begin
 if Value is TProgramBlock then Children.Remove(Value);
 ProgramObject.Notify(Code,Value);
 inherited Notify(Code,Value);
end;
function TProgramBlock.NewChild:TProgramBlock;
begin Result:=TProgramBlock.CreateBlock(Self,ProgramObject);if Result<>nil then AddBlock(Result);end;
function TProgramBlock.ChildAt(Index:Integer):TProgramBlock;
begin Result:=TProgramBlock(Children.Get(Index));end;
constructor TBlockListFactory.CreateOwned(AOwner:TBase;OnlyOwned:Boolean);
begin raise Exception.Create('retained native owned block list factory');end;
end.
