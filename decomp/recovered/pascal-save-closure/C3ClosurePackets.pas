unit C3ClosurePackets;
{$W-}
interface
uses Classes,SysUtils,C3PacketCodecs,C3ReplayPackages;
type TDataArg=record Value:Pointer;end;
 TPacketTail=class
  FUnknown04:Cardinal;FBuffer:TPackageBytes;FPosition,FUnknown10:Integer;
  FBitAccumulator,FBitMask:Byte;FUnknown16:Word;
  function DataSize:Integer;function CanWrite:Boolean;
  procedure Reserve(const Count:Integer);procedure ResetRead;
  function ReadBytesTail(Data:TDataArg;Count:Integer):Boolean;
  function LoadStreamTail(Stream:TStream):Boolean;
 end;
implementation
function TPacketTail.DataSize:Integer;begin Result:=TPacketWire(Self).DataSize;end;
function TPacketTail.CanWrite:Boolean;begin Result:=TPacketWire(Self).CanWrite;end;
procedure TPacketTail.Reserve(const Count:Integer);begin TPacketWire(Self).Reserve(Count);end;
procedure TPacketTail.ResetRead;begin TPacketWire(Self).ResetRead;end;
function TPacketTail.ReadBytesTail(Data:TDataArg;Count:Integer):Boolean;
var ReadCountSnapshot:Integer;I:Integer;Dest:PByte;Success:Boolean;
{ D7 register allocation contract: this eliminated snapshot preserves Count lifetime. }
begin
 ReadCountSnapshot:=Count;
 Success:=False;
 if(FUnknown10>=0)and(FUnknown10+Count<=DataSize)then begin
  Dest:=PByte(Data.Value);
  for I:=Pred(Count)downto 0 do
   PByte(Integer(Dest)+I)^:=FBuffer[FUnknown10+14+I];
  Inc(FUnknown10,Count);
  Success:=True;
 end;
 Result:=Success;
end;

function TPacketTail.LoadStreamTail(Stream:TStream):Boolean;
var Count:Integer;
begin Result:=False;try
 if CanWrite then ResetRead;
 if FPosition<14 then begin Count:=Stream.Read(FBuffer[FPosition],14-FPosition);if Count>0 then Inc(FPosition,Count);
  if FPosition=14 then begin FUnknown10:=0;if DataSize<0 then PWireHeader(FBuffer).PayloadSize:=0;Reserve(DataSize);end;
 end;
 if FPosition>=14 then begin PacketAssert(DataSize>=FPosition-14,'');Count:=Stream.Read(FBuffer[FPosition],DataSize+14-FPosition);if Count>0 then Inc(FPosition,Count);end;
 Result:=CanWrite;
 except end;
end;
end.
