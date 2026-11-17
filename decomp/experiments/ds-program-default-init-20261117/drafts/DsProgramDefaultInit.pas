unit DsProgramDefaultInit;
interface
uses SysUtils,Types,C3DescriptorCore,C3TypeDescriptors,DsBlockScope;
{$A8}{$R-}{$Q-}
type
 TProgramVirtualABI=class
  procedure Slot00;virtual;abstract;
  function HeaderSlots:Integer;virtual;abstract;
  procedure Slot08;virtual;abstract;procedure Slot0C;virtual;abstract;
  procedure Slot10;virtual;abstract;procedure Slot14;virtual;abstract;
  procedure Slot18;virtual;abstract;procedure Slot1C;virtual;abstract;
  procedure Slot20;virtual;abstract;procedure Slot24;virtual;abstract;
  procedure Slot28;virtual;abstract;
  function NewVariable(const AName:AnsiString;AFlags:TFlags;AType:C3DescriptorCore.TType;ATag:Integer;APosition:TPoint):TVariable;virtual;abstract;
 end;
 TProgramDefault=class(TCompileType)
  Native60:Pointer;
  RootBlock,CurrentBlock:TProgramBlock;
  ParentProgram:TCompileType;
  HeaderCount:Integer;
  ResultVariable:TVariable;
  FrameSize,ArgumentSize:Integer;
  constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
  function CreateArgumentNative(const AName:AnsiString;AFlags:TFlags;AType:C3DescriptorCore.TType;ATag:Integer;APosition:TPoint):TVariable;
 end;
implementation
constructor TProgramDefault.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);
var Block:TProgramBlock;Parent:TCompileType;
begin
 Block:=TProgramBlock.CreateBlock(Self,Self);
 RootBlock:=Block;CurrentBlock:=Block;
 AFlags:=AFlags-[3,4,5,9];
 inherited Create(AName,AFlags,AOwner);
 Parent:=ParentProgram;
 if Parent<>nil then HeaderCount:=TProgramVirtualABI(Parent).HeaderSlots+1 else HeaderCount:=0;
 if ReturnType<>nil then begin
  if TDescriptor(ReturnType).IsClass or TDescriptor(ReturnType).IsString or TDescriptor(ReturnType).IsArray then
   ResultVariable:=CreateArgumentNative('result',[4,5],ReturnType,0,Point(0,0))
  else ResultVariable:=TProgramVirtualABI(Self).NewVariable('result',[],ReturnType,0,Point(0,0));
 end;
end;
function TProgramDefault.CreateArgumentNative(const AName:AnsiString;AFlags:TFlags;AType:C3DescriptorCore.TType;ATag:Integer;APosition:TPoint):TVariable;
begin raise Exception.Create('retained native argument factory');end;
end.
