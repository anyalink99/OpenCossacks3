unit FastcodeCPUID;
interface
type
TVendorStr = string[12];
PByte = ^Byte;
TCPUIDRec = record EAX, EBX, ECX, EDX: LongWord; end;
var
  dep_008FF9C4: Byte;
const
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The unit name FastcodeCPUID is evidenced (PACKAGEINFO); the table is the FastCode CPU vendor ID table,
    indexed by the vendor enumeration (unknown, AMD, Centaur, Cyrix, Intel, Transmeta, NexGen, Rise, UMC, NSC, SiS). }
  VendorIDString: array[0..10] of TVendorStr = ('', 'AuthenticAMD', 'CentaurHauls', 'CyrixInstead', 'GenuineIntel',
    'GenuineTMx86', 'NexGenDriven', 'RiseRiseRise', 'UMC UMC UMC ', 'Geode by NSC', 'SiS SiS SiS');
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
  while (S <> VendorIDString[P^]) and (P^ > 0) do
    Dec(P^);
end;
end.
