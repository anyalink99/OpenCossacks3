unit GB004131F8;
interface
type
PByte = ^Byte;
TCPUIDRec = record EAX, EBX, ECX, EDX: LongWord; end;
var
  dep_008FF9C4: Byte;
  dep_008F2A3C: array[0..10] of string[12];
procedure dep_004131DC(Leaf: Integer; var R: TCPUIDRec);
procedure sub_004131F8;
implementation
procedure dep_004131DC(Leaf: Integer; var R: TCPUIDRec); begin end;
procedure sub_004131F8;
var S: string[12]; R: TCPUIDRec; P: PByte;
begin
  P := @dep_008FF9C4;
  dep_004131DC(0, R);
  SetLength(S, 12);
  Move(R.EBX, S[1], 4);
  Move(R.EDX, S[5], 4);
  Move(R.ECX, S[9], 4);
  P^ := 10;
  while (S <> dep_008F2A3C[P^]) and (P^ > 0) do
    Dec(P^);
end;
end.
