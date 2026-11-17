unit Tx64Frames;
interface
uses SysUtils, C3TypeDescriptors;
{$A8}{$R-}{$Q-}
type
 TSymbolFrameView = class
  Native04: array[0..11] of Byte;
  Flags: Cardinal;
  AddressValue: Integer;
  procedure Slot00; virtual; abstract;
  function HeaderSlotCountNative: Integer; virtual; abstract;
  function StorageSizeNative: Integer; virtual; abstract;
  procedure Slot0C; virtual; abstract;
  procedure Slot10; virtual; abstract;
  function AssignAddressNative(Value: Integer): Boolean; virtual; abstract;
  function MemberCountNative: Integer;
  function MemberAtNative(Index: Integer): TSymbolFrameView;
 end;
 TBlockFrameView = class(TSymbolFrameView)
  function ChildCountNative: Integer;
  function ChildAtNative(Index: Integer): TBlockFrameView;
 end;
 TProgramFrameView = class(TSymbolFrameView)
  Native18: array[0..35] of Byte;
  ReturnType: TDescriptor;
  Native40: array[0..35] of Byte;
  RootBlock: TBlockFrameView;
  Native68: array[0..15] of Byte;
  FrameSize, ArgumentSize: Integer;
  procedure SetFrameSizeNative(Value: Integer);
  procedure SetArgumentSizeNative(Value: Integer);
  function ArgumentCountNative: Integer;
  function ArgumentAtNative(Index: Integer): TSymbolFrameView;
 end;
 TLinkerProgramFrameView = class
  Commands: Pointer; Count, Capacity: Integer;
  ProgramObject: TSymbolFrameView;
 end;
{ Compile-only outer carrier: only its nested AssignBlock body is installed. }
function AssignFrameOffsets(Link: TLinkerProgramFrameView): Boolean;
implementation
function AssignFrameOffsets(Link: TLinkerProgramFrameView): Boolean;
var ObjectView: TSymbolFrameView; Prog: TProgramFrameView;
 FrameBytes,I: Integer; Variable: TSymbolFrameView;
 function AssignBlock(var Bytes: Integer; Block: TBlockFrameView): Boolean;
 var J: Integer; Item: TSymbolFrameView;
 begin
  for J:=0 to Block.MemberCountNative-1 do begin
   Item:=Block.MemberAtNative(J);
   Inc(Bytes,(Item.StorageSizeNative+4-1)and not 3);
   if not Item.AssignAddressNative(-Bytes)then Exit;
  end;
  for J:=0 to Block.ChildCountNative-1 do AssignBlock(Bytes,Block.ChildAtNative(J));
  { Native helper leaves its Boolean result unspecified; both callers ignore it. }
 end;
begin
 Result:=False;
 ObjectView:=Link.ProgramObject;
 if not(ObjectView is TProgramFrameView)then begin Result:=True; Exit; end;
 Prog:=ObjectView as TProgramFrameView;
 FrameBytes:=0;
 for I:=0 to Prog.MemberCountNative-1 do begin
  Variable:=Prog.MemberAtNative(I);
  Inc(FrameBytes,(Variable.StorageSizeNative+4-1)and not 3);
  if not Variable.AssignAddressNative(-FrameBytes)then Exit;
 end;
 AssignBlock(FrameBytes,Prog.RootBlock);
 Prog.SetFrameSizeNative(FrameBytes);
 FrameBytes:=Prog.HeaderSlotCountNative;
 if Prog.ReturnType.IsClass or Prog.ReturnType.IsString or Prog.ReturnType.IsArray then Inc(FrameBytes);
 FrameBytes:=FrameBytes*4;
 for I:=0 to Prog.ArgumentCountNative-1 do begin
  Variable:=Prog.ArgumentAtNative(I);
  if not Variable.AssignAddressNative(FrameBytes+8)then Exit;
  Inc(FrameBytes,(Variable.StorageSizeNative+4-1)and not 3);
 end;
 Prog.SetArgumentSizeNative(FrameBytes);
 Result:=True;
end;
{ Native-bound services; existing accepted implementations are reused by VA. }
function TSymbolFrameView.MemberCountNative: Integer; begin raise Exception.Create('accepted member count'); end;
function TSymbolFrameView.MemberAtNative(Index: Integer): TSymbolFrameView; begin raise Exception.Create('accepted member lookup'); end;
function TBlockFrameView.ChildCountNative: Integer; begin raise Exception.Create('accepted block count'); end;
function TBlockFrameView.ChildAtNative(Index: Integer): TBlockFrameView; begin raise Exception.Create('native block lookup'); end;
procedure TProgramFrameView.SetFrameSizeNative(Value: Integer); begin raise Exception.Create('accepted frame size setter'); end;
procedure TProgramFrameView.SetArgumentSizeNative(Value: Integer); begin raise Exception.Create('accepted argument size setter'); end;
function TProgramFrameView.ArgumentCountNative: Integer; begin raise Exception.Create('accepted argument count'); end;
function TProgramFrameView.ArgumentAtNative(Index: Integer): TSymbolFrameView; begin raise Exception.Create('accepted argument lookup'); end;
end.
