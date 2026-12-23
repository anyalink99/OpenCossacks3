{ ---- network packages: XRecordPackage, XLan (part of OC3Diff.lpr) ----
  The same steps, drawn from the same random numbers, are done with an object of the original and one of the port;
  every result and the bytes of the package are logged and compared. }

type
  TN_B0 = function(S: Pointer): Boolean;
  TN_I0 = function(S: Pointer): Integer;
  TN_F0 = function(S: Pointer): Single;
  TN_FFF = function(S: Pointer; A, B: Single): Single;
  TN_P0 = procedure(S: Pointer);
  TN_PI = procedure(S: Pointer; V: Integer);
  TN_PP = procedure(S, P: Pointer);
  TN_BI = function(S: Pointer; V: Integer): Boolean;
  TN_BP = function(S, P: Pointer): Boolean;
  TN_BPI = function(S, P: Pointer; V: Integer): Boolean;
  TN_BPII = function(S, P: Pointer; V, W: Integer): Boolean;
  TN_BF = function(S: Pointer; A: Single): Boolean;
  TN_BFFF = function(S: Pointer; A, B, C: Single): Boolean;
  TN_BPFF = function(S, P: Pointer; A, B: Single): Boolean;
  TN_VPFF = procedure(S, P: Pointer; A, B: Single);

const
  { the groups of detours }
  dgLog = 1;          { asserts and the lines of the log }
  dgSockets = 2;      { send, receive, the address of the other side }
  dgRecord = 4;       { what the readers of the record manager start: only its call is compared }
  dgGetters = 8;      { the value of a failed read is 0 }
  dgTick = 16;        { what the tick of the record manager sends }
  dgGrid = 32;

var
  NetSide: Integer;           { the side that runs }

{ the routine of the side: the original's address or the port's method }
function NM(OrigAddr: LongWord; Port: Pointer): Pointer; inline;
begin
  if NetSide = 0 then
    Result := OA(OrigAddr)
  else
    Result := Port;
end;

procedure FreeOrigStr(var P: Pointer);
begin
  if (P <> nil) and (PInteger(PByte(P) - 8)^ = 1) then
    System.FreeMem(PByte(P) - 8);
  P := nil;
end;

{ a new package with the constructor of the side }
function NewPkg: Pointer;
begin
  if NetSide = 0 then
    Result := OCreate('TXPackageWriter', $5B3D50)
  else
    Result := TXPackageWriter.Create;
end;

procedure FreePkg(P: Pointer);
begin
  if NetSide = 0 then
  begin
    if GetP(P, 8) <> nil then
      System.FreeMem(PByte(GetP(P, 8)) - 8);   { the dynamic array: reference count and length before the data }
    System.FreeMem(P);
  end
  else
    TObject(P).Free;
end;

{ all of a package: positions, bit state and the bytes }
{ the content without the read position: that of a refused package means nothing }
procedure LogPkgData(P: Pointer);
begin
  LogI(GetL(P, $C));
  LogHex(GetP(P, 8), Max(14, GetL(P, $C)));
end;

procedure LogPkg(P: Pointer);
var
  N: Integer;
begin
  LogS('pkg ');
  LogFields(P, 'iC i10 b14 b15');
  N := GetL(P, $C);
  if N < 14 then
    N := 14;
  if GetP(P, 8) <> nil then
    LogHex(GetP(P, 8), N);
  LogI(TN_I0(NM($5B3DD4, @TXPackage.Sub_005B3DD4))(P));
end;

function RndStr(MaxLen: Integer): AnsiString;
var
  K: Integer;
begin
  SetLength(Result, Integer(Rnd mod LongWord(MaxLen + 1)));
  for K := 1 to Length(Result) do
    Result[K] := AnsiChar(Rnd);
end;

function RndInt: Integer;
const
  Edges: array[0..15] of Integer = (0, 1, -1, 127, 128, 255, 256, 32767, 32768, 65535, 65536, $7FFFFF, $800000,
    $FFFFFF, $1000000, Integer($80000000));
begin
  case Rnd mod 4 of
    0: Result := Edges[Rnd mod 16];
    1: Result := Integer(Rnd mod 200) - 100;
  else
    Result := Integer(Rnd);
  end;
end;

{ the range of a packed float: that of the game, others, now and then an impossible one }
procedure RndRange(out A, B: Single);
begin
  case Rnd mod 12 of
    0: begin A := 0; B := 1; end;
    1: begin A := RndF(-100, 0); B := RndF(0, 100); end;
    2: begin A := GenS(100); B := GenS(100); end;
    3: begin A := 5; B := 5; end;
  else
    begin A := -512; B := 512; end;
  end;
end;

var
  CalmPos: Boolean;     { no huge numbers }

function RndPos: Single;
var
  K: Integer;
begin
  K := Rnd mod 10;
  if CalmPos and (K = 0) then
    K := 1;
  case K of
    0: Result := GenS(100);
    1: Result := RndF(-2000, 2000);
    2: Result := (Integer(Rnd mod 3) - 1) * 512;
  else
    Result := RndF(-512, 512);
  end;
end;

{ one write step }
procedure PkgWrite(P: Pointer);
var
  S: AnsiString;
  V: TAffineVector;
  A, B: Single;
  R: Boolean;
  Q: Pointer;
  N: Integer;
  Data: array[0..999] of Byte;
begin
  N := Rnd mod 22;
  LogI(N);
  R := False;
  case N of
    0:
      if Rnd mod 4 = 0 then
        TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(P, RndInt);
    1: TN_PI(NM($5B3E08, @TXPackage.Sub_005B3E08))(P, RndInt);
    2: TN_PI(NM($5B3E24, @TXPackage.Sub_005B3E24))(P, RndInt);
    3: R := TN_B0(NM($5B4568, @TXPackage.Sub_005B4568))(P);
    4: R := TN_B0(NM($5B4574, @TXPackage.Sub_005B4574))(P);
    5, 6: R := TN_BI(NM($5B4874, @TXPackage.Sub_005B4874))(P, Rnd and 1);
    7:
      begin
        N := Rnd mod 40;
        if Rnd mod 10 = 0 then
          N := Rnd mod 1000;
        FillChar(Data, SizeOf(Data), Byte(Rnd));
        Data[0] := Byte(Rnd);
        R := TN_BPI(NM($5B4620, @TXPackage.Sub_005B4620))(P, @Data, N);
      end;
    8:
      begin   { bytes at a position in the package: the count of action 9 is written so }
        PLongWord(@Data)^ := Rnd;
        PLongWord(@Data[4])^ := Rnd;
        N := Rnd mod 9;
        R := TN_BPII(NM($5B4594, @TXPackage.Sub_005B4594))(P, @Data, N,
          14 + Integer(Rnd mod LongWord(GetL(P, $C) - 14 + 3)));
      end;
    9: R := TN_BF(NM($5B468C, @TXPackage.Sub_005B468C))(P, GenS(Rnd mod 80));
    10:
      begin
        V[0] := RndPos; V[1] := RndPos; V[2] := RndPos;
        R := TN_BP(NM($5B46A0, @TXPackage.Sub_005B46A0))(P, @V);
      end;
    11:
      begin
        V[0] := RndPos; V[1] := RndPos; V[2] := RndPos;
        RndRange(A, B);
        R := TN_BPFF(NM($5B46AC, @TXPackage.Sub_005B46AC))(P, @V, A, B);
      end;
    12:
      begin
        RndRange(A, B);
        R := TN_BFFF(NM($5B46E0, @TXPackage.Sub_005B46E0))(P, RndPos, A, B);
      end;
    13: R := TN_BI(NM($5B4760, @TXPackage.Sub_005B4760))(P, Rnd and 1);
    14: R := TN_BI(NM($5B4774, @TXPackage.Sub_005B4774))(P, RndInt);
    15: R := TN_BI(NM($5B4788, @TXPackage.Sub_005B4788))(P, RndInt);
    16: R := TN_BI(NM($5B479C, @TXPackage.Sub_005B479C))(P, RndInt);
    17, 18:
      begin
        if Rnd mod 20 = 0 then
          S := RndStr(700)
        else
          S := RndStr(20);
        if (N = 17) and (Rnd mod 400 = 0) then
          S := S + StringOfChar(AnsiChar('x'), 65530);
        if NetSide = 0 then
          Q := OLit(S)
        else
          Q := Pointer(S);
        if N = 17 then
          R := TN_BP(NM($5B47B0, @TXPackage.Sub_005B47B0))(P, Q)
        else
          R := TN_BP(NM($5B47F4, @TXPackage.Sub_005B47F4))(P, Q);
      end;
    19: R := TN_BI(NM($5B4838, @TXPackage.Sub_005B4838))(P, RndInt);
    20: R := TN_BI(NM($5B484C, @TXPackage.Sub_005B484C))(P, RndInt);
    21: R := TN_BI(NM($5B4860, @TXPackage.Sub_005B4860))(P, RndInt);
  end;
  LogI(Ord(R));
end;

{ one read step; the value of a getter is logged only when there were bytes for it (without them the original
  returns what is on its stack) }
procedure PkgRead(P: Pointer);
var
  N, Before: Integer;
  V: TAffineVector;
  F, A, B: Single;
  L: LongWord;
  R, HadBit: Boolean;
  O: Pointer;
  S: AnsiString;
  Data: array[0..99] of Byte;

  function Got: Boolean;
  begin
    Result := Integer(GetL(P, $10)) <> Before;
  end;

  { a text whose length is there but not all of its bytes: the length is set, the content is what the memory held }
  procedure LogGot(Q: Pointer);
  begin
    if Q = nil then
      LogI(0)
    else if Integer(GetL(P, $10)) - Before = 2 + PInteger(PByte(Q) - 4)^ then
      LogStr(Q)
    else
      LogI(PInteger(PByte(Q) - 4)^);
  end;

begin
  N := Rnd mod 27;
  LogI(N);
  Before := GetL(P, $10);
  R := True;
  L := $55555555;
  F := 0;
  FillChar(V, SizeOf(V), 0);
  O := nil;
  S := '';
  case N of
    0:
      if Rnd mod 3 = 0 then
        TN_PI(NM($5B4084, @TXPackage.Sub_005B4084))(P, Integer(Rnd mod (GetL(P, $C) + 4)) - 2);
    1: R := TN_B0(NM($5B3E6C, @TXPackage.Sub_005B3E6C))(P);
    2: R := TN_B0(NM($5B3E78, @TXPackage.Sub_005B3E78))(P);
    3: R := TN_BP(NM($5B3ED8, @TXPackage.Sub_005B3ED8))(P, @L);
    4:
      begin
        RndRange(A, B);
        R := TN_BPFF(NM($5B3F08, @TXPackage.Sub_005B3F08))(P, @F, A, B);
      end;
    5: R := TN_BP(NM($5B3F4C, @TXPackage.Sub_005B3F4C))(P, @V);
    6:
      begin
        RndRange(A, B);
        R := TN_BPFF(NM($5B3F58, @TXPackage.Sub_005B3F58))(P, @V, A, B);
      end;
    7: R := TN_BP(NM($5B3FA4, @TXPackage.Sub_005B3FA4))(P, @L);
    8: R := TN_BP(NM($5B3FB0, @TXPackage.Sub_005B3FB0))(P, @L);
    9: R := TN_BP(NM($5B4060, @TXPackage.Sub_005B4060))(P, @L);
    10: R := TN_BP(NM($5B406C, @TXPackage.Sub_005B406C))(P, @L);
    11: R := TN_BP(NM($5B4078, @TXPackage.Sub_005B4078))(P, @L);
    12:
      begin
        FillChar(Data, SizeOf(Data), 0);
        R := TN_BPI(NM($5B3E84, @TXPackage.Sub_005B3E84))(P, @Data, Rnd mod 100);
        LogHex(@Data, 100);
      end;
    13, 14:
      if NetSide = 0 then
      begin
        if N = 13 then
          R := TN_BP(OA($5B3FC8))(P, @O)
        else
          R := TN_BP(OA($5B4014))(P, @O);
        if R then
          LogStr(O)
        else if O <> nil then
          LogI(PInteger(PByte(O) - 4)^);      { the length is set although the bytes are missing }
        FreeOrigStr(O);
      end
      else
      begin
        if N = 13 then
          R := TXPackage(P).Sub_005B3FC8(S)
        else
          R := TXPackage(P).Sub_005B4014(S);
        if R then
          LogStr(Pointer(S))
        else if S <> '' then
          LogI(Length(S));
      end;
    15: L := Ord(TN_B0(NM($5B40A8, @TXPackage.Sub_005B40A8))(P));
    16: L := Byte(TN_I0(NM($5B40BC, @TXPackage.Sub_005B40BC))(P));
    17: L := Byte(TN_I0(NM($5B40D0, @TXPackage.Sub_005B40D0))(P));
    18:
      begin
        HadBit := GetByte(P, $15) >= 1;
        L := Ord(TN_B0(NM($5B40E4, @TXPackage.Sub_005B40E4))(P));
        if HadBit then
          LogI(L);
      end;
    19:
      begin
        RndRange(A, B);
        F := TN_FFF(NM($5B40F4, @TXPackage.Sub_005B40F4))(P, A, B);
      end;
    20:
      begin
        RndRange(A, B);
        F := TN_FFF(NM($5B4110, @TXPackage.Sub_005B4110))(P, A, B);
      end;
    21: F := TN_F0(NM($5B4148, @TXPackage.Sub_005B4148))(P);
    22: L := TN_I0(NM($5B415C, @TXPackage.Sub_005B415C))(P);
    23: L := TN_I0(NM($5B4170, @TXPackage.Sub_005B4170))(P);
    24: L := Word(TN_I0(NM($5B4180, @TXPackage.Sub_005B4180))(P));
    25: L := Word(TN_I0(NM($5B41A4, @TXPackage.Sub_005B41A4))(P));
    26:
      if Rnd and 1 = 0 then
      begin
        RndRange(A, B);
        if NetSide = 0 then
          TN_VPFF(OA($5B4134))(P, @V, A, B)
        else
          V := TXPackage(P).Sub_005B4134(A, B);
      end
      else if Rnd and 1 = 0 then
      begin
        if NetSide = 0 then
          TN_PP(OA($5B412C))(P, @V)
        else
          V := TXPackage(P).Sub_005B412C;
      end
      else
      begin
        if NetSide = 0 then
        begin
          TN_PP(OA($5B4194))(P, @O);
          LogGot(O);
          FreeOrigStr(O);
        end
        else
        begin
          S := TXPackage(P).Sub_005B4194;
          LogGot(Pointer(S));
        end;
      end;
  end;
  LogI(Ord(R));
  if Got then
  begin
    LogX(L);
    LogFields(@F, 'f0');
    LogFields(@V, 'f0 f4 f8');
  end;
  LogI(GetL(P, $10));
end;

procedure R_Pkg(Side: Integer; var I: TInp; var O: TOut);
var
  P, Q: Pointer;
  K, N: Integer;
begin
  NetSide := Side;
  LogReset;
  DetourSelect(dgLog or dgSockets);
  P := NewPkg;
  Q := NewPkg;
  TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(P, 1200);
  TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(Q, 0);
  for K := 1 to Rnd mod 25 do
    PkgWrite(P);
  if Rnd and 1 = 0 then
  begin   { a part made apart and appended, as RecordCustomEnd does }
    for K := 1 to Rnd mod 6 do
      PkgWrite(Q);
    LogI(Ord(TN_BP(NM($5B4948, @TXPackage.Sub_005B4948))(P, Q)));
  end;
  LogPkg(P);
  LogPkg(Q);
  LogI(TN_I0(NM($5B3DE8, @TXPackage.Sub_005B3DE8))(P));
  LogI(TN_I0(NM($5B3DF8, @TXPackage.Sub_005B3DF8))(P));
  LogI(TN_I0(NM($5B3E14, @TXPackage.Sub_005B3E14))(P));
  LogI(TN_I0(NM($5B3E30, @TXPackage.Sub_005B3E30))(P));
  LogI(Ord(TN_B0(NM($5B3E48, @TXPackage.Sub_005B3E48))(P)));
  PutL(P, $10, Rnd mod 9);
  PutL(Q, $10, Rnd mod 9);
  N := Rnd mod 6;
  if N = 0 then
    TN_PP(NM($5B48D8, @TXPackage.Sub_005B48D8))(P, Q)
  else if N = 1 then
    TN_PP(NM($5B48D8, @TXPackage.Sub_005B48D8))(P, nil)
  else if N = 2 then
    TN_PP(NM($5B48D8, @TXPackage.Sub_005B48D8))(Q, P)
  else if N = 3 then
    TN_PP(NM($5B48D8, @TXPackage.Sub_005B48D8))(P, P);
  if N < 4 then
  begin
    LogPkg(P);
    LogPkg(Q);
  end;
  PutL(P, $10, 0);
  TN_P0(NM($5B3E6C, @TXPackage.Sub_005B3E6C))(P);
  for K := 1 to 5 + Rnd mod 30 do
    PkgRead(P);
  LogPkg(P);
  FreePkg(Q);
  FreePkg(P);
  O.Text := LogText;
end;

{ ---- streams and sockets: what comes in is cut into pieces ---- }

type
  TNetStream = class(TStream)     { the port's side: a stream whose Read gives the pieces of NetFeed }
  public
    function Read(var Buffer; Count: Longint): Longint; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
  end;

  TNetSock = record
    Obj: Pointer;
    Id: LongWord;
  end;

var
  NetIn: AnsiString;          { the bytes that arrive }
  NetInPos: Integer;
  NetCutA, NetCutB: Integer;  { >= 0: the only places of a cut; -1: random pieces }
  NetSendCut: Boolean;        { the socket takes only a part of the bytes }
  NetConnOfs: Integer = 0;    { the port's TCustomWinSocket.FConnected }
  NetSocks: array[0..7] of TNetSock;

function NetFeed(Buf: Pointer; Count: Integer): Integer;
begin
  if Count <= 0 then
    Exit(0);          { as TMemoryStream.Read }
  Result := Length(NetIn) - NetInPos;
  if Result > Count then
    Result := Count;
  if NetCutA >= 0 then
  begin
    if (NetInPos < NetCutA) and (NetInPos + Result > NetCutA) then
      Result := NetCutA - NetInPos
    else if (NetInPos < NetCutB) and (NetInPos + Result > NetCutB) then
      Result := NetCutB - NetInPos;
  end
  else if Rnd mod 4 = 0 then
    Result := Integer(Rnd mod LongWord(Result + 1));
  if Result > 0 then
    Move(NetIn[NetInPos + 1], Buf^, Result);
  Inc(NetInPos, Result);
end;

function TNetStream.Read(var Buffer; Count: Longint): Longint;
begin
  Result := NetFeed(@Buffer, Count);
end;

function TNetStream.Write(const Buffer; Count: Longint): Longint;
begin
  LogS('w');
  LogHex(@Buffer, Count);
  Result := Count;
end;

function TNetStream.Seek(Offset: Longint; Origin: Word): Longint;
begin
  LogS('seek ');
  LogI(Offset);
  if Origin = 1 then
    Inc(NetInPos, Offset);
  Result := NetInPos;
end;

function OStreamSeek(Self: Pointer; Offset: Integer; Origin: Word): Integer;
begin
  LogS('seek ');
  LogI(Offset);
  if Origin = 1 then
    Inc(NetInPos, Offset);
  Result := NetInPos;
end;

function OStreamRead(Self, Buf: Pointer; Count: Integer): Integer;
begin
  Result := NetFeed(Buf, Count);
end;

function OStreamWrite(Self, Buf: Pointer; Count: Integer): Integer;
begin
  LogS('w');
  LogHex(Buf, Count);
  Result := Count;
end;

{ the stream of the side: for the original a TMemoryStream object with Read (slot 3), Write (slot 4) and Seek
  (slot 5) replaced }
function NetStream: Pointer;
begin
  if NetSide = 1 then
    Exit(TNetStream.Create);
  Result := ONew('TMemoryStream');
  OSlot(Result, 3, @OStreamRead);
  OSlot(Result, 4, @OStreamWrite);
  OSlot(Result, 5, @OStreamSeek);
end;

function SockId(Self: Pointer): LongWord;
var
  K: Integer;
begin
  for K := 0 to High(NetSocks) do
    if NetSocks[K].Obj = Self then
      Exit(NetSocks[K].Id);
  Result := 0;
end;

{ 0x5ABF38 TCustomWinSocket.ReceiveBuf }
function HookReceive(Self, Buf: Pointer; Count: Integer): Integer;
begin
  LogS('r');
  LogI(Count);
  Result := NetFeed(Buf, Count);
  if (Result = 0) and (NetCutA < 0) and (Rnd and 1 = 0) then
    Result := -1;         { would block }
end;

{ 0x5ABDB0 TCustomWinSocket.SendBuf }
function HookSend(Self, Buf: Pointer; Count: Integer): Integer;
begin
  Result := Count;
  if NetSendCut and (Rnd mod 3 <> 0) then
    Result := Integer(Rnd mod LongWord(Count + 2)) - 1;
  LogS('send');
  LogX(SockId(Self));
  LogI(Count);
  if Result > 0 then
    LogHex(Buf, Result);
  if NetSendCut and (Rnd mod 60 = 0) then
  begin   { the connection breaks }
    LogS('off ');
    if NetSide = 0 then
      PutByte(Self, 8, 0)
    else
      PutByte(Self, NetConnOfs, 0);
  end;
end;

{ 0x5AB6B0 TCustomWinSocket.GetRemoteAddr }
procedure HookRemote(Self, R: Pointer);
begin
  FillChar(R^, 16, 0);
  PutL(R, 4, SockId(Self));
end;

{ debug: 0x8CE250 assert, 0x8CECB0 ELog, 0x8CE8D0 Info: the text is part of the result }
procedure HookAssert(Cond: Boolean; Msg: Pointer);
begin
  if not Cond then
  begin
    LogS('ASSERT ');
    LogStr(Msg);
  end;
end;

var
  Handled: Boolean;      { a routine of the port caught an exception }
  HandledClass: ExceptClass;

procedure HookELog(Msg, R: Pointer);
begin
  if Copy(StrOf(Msg), 1, 11) = 'OnException' then
  begin
    Handled := True;
    HandledClass := EAccessViolation;
    if ExceptObject is Exception then
      HandledClass := ExceptClass(ExceptObject.ClassType);
  end;
  LogS('elog ');
  LogStr(Msg);
end;

procedure HookInfo(Msg, R: Pointer);
begin
  LogS('info ');
  LogStr(Msg);
end;

procedure ProbeRemote(S: TCustomWinSocket);
var
  A: LongWord;
begin
  A := S.RemoteAddr.sin_addr.S_addr;
  if A = 1 then
    Halt;
end;

procedure NetHooks;      { once, before the first test }
var
  S: TCustomWinSocket;
  K: Integer;
begin
  S := TCustomWinSocket(TCustomWinSocket.NewInstance);
  for K := 4 to TCustomWinSocket.InstanceSize - 1 do
  begin
    PutByte(S, K, 1);
    if S.Connected then
      NetConnOfs := K;
    PutByte(S, K, 0);
  end;
  Detour(dgSockets, OA($5ABF38), @HookReceive);
  Detour(dgSockets, @TCustomWinSocket.ReceiveBuf, @HookReceive);
  Detour(dgSockets, OA($5ABDB0), @HookSend);
  Detour(dgSockets, @TCustomWinSocket.SendBuf, @HookSend);
  Detour(dgSockets, OA($5AB6B0), @HookRemote);
  Detour(dgSockets, CallTarget(@ProbeRemote, 0), @HookRemote);
  Detour(dgLog, OA($8CE250), @HookAssert);
  Detour(dgLog, @debug.Sub_008CE250, @HookAssert);
  Detour(dgLog, OA($8CECB0), @HookELog);
  Detour(dgLog, @debug.Sub_008CECB0, @HookELog);
  Detour(dgLog, OA($8CE8D0), @HookInfo);
  Detour(dgLog, @debug.Sub_008CE8D0, @HookInfo);
  OrigPokeLong($90435C, LongWord(OCreate('TPersistentObjectList', $89DD0C)));   { the package pool }
  PutByte(GetP(OA($90435C), 0), $18, 0);
end;

{ a socket that only the hooks use }
function NewSock(Id: LongWord; Slot: Integer): Pointer;
begin
  if NetSide = 0 then
  begin
    Result := ONew('TClientWinSocket');
    PutL(Result, 4, $FFFFFFFF);
    PutByte(Result, 8, 1);
  end
  else
  begin
    Result := TClientWinSocket.NewInstance;
    PutL(Result, 4, $FFFFFFFF);
    PutByte(Result, NetConnOfs, 1);
  end;
  NetSocks[Slot].Obj := Result;
  NetSocks[Slot].Id := Id;
end;

procedure SetSockData(S, Data: Pointer);
begin
  if NetSide = 0 then
    PutP(S, $48, Data)
  else
    TCustomWinSocket(S).Data := Data;
end;

function SockData(S: Pointer): Pointer;
begin
  if NetSide = 0 then
    Result := GetP(S, $48)
  else
    Result := TCustomWinSocket(S).Data;
end;

{ the bytes of a run of packages (drawn once per input, for both sides the same), some of them damaged }
function NetBytes(Damage: Boolean): AnsiString;
var
  K, M, N: Integer;
  H: TXPackageHeader;
  S: AnsiString;
begin
  Result := '';
  for K := 0 to Rnd mod 6 do
  begin
    S := RndStr(1 + 60 * Ord(Rnd and 1));
    if Rnd mod 12 = 0 then
      S := S + RndStr(900);
    H.PayloadSize := Length(S);
    H.Kind := Rnd;
    H.RouteA := Rnd mod 4;
    H.RouteB := Rnd;
    if Damage and (Rnd mod 6 = 0) then
    begin
      { the damaged package is the last one, with less than a header left over: a size of $40000000 or more read
        from the middle of a payload raises a range error in both programs, and the next call would write past the
        end of the buffer }
      M := Rnd mod 5;
      N := Rnd mod 14;
      if M = 0 then
        S := Copy(S, 1, 13);
      if N > Length(S) then
        N := Length(S);
      case M of
        0: H.PayloadSize := -N - 1;
        1: H.PayloadSize := H.PayloadSize + 1 + N;
        2: H.PayloadSize := H.PayloadSize - N;
        3: SetLength(S, Length(S) div 2);
        4: H.PayloadSize := H.PayloadSize + Rnd mod 100000;
      end;
    end;
    SetLength(Result, Length(Result) + 14);
    Move(H, Result[Length(Result) - 13], 14);
    Result := Result + S;
    if Damage and (H.PayloadSize <> Length(S)) then
      Exit;
  end;
end;

{ 0x5B4368 load from a stream, 0x5B42F4 save, 0x5B4458 receive from a socket, 0x5B48B4 }
procedure R_PkgStream(Side: Integer; var I: TInp; var O: TOut);
var
  P, S: Pointer;
  K, N, Rounds: Integer;
  Sock, OK: Boolean;
begin
  NetSide := Side;
  LogReset;
  DetourSelect(dgLog or dgSockets);
  Sock := I.I[0] and 1 = 0;
  NetIn := NetBytes(I.I[0] mod 4 = 3);
  NetInPos := 0;
  NetCutA := -1;
  if I.I[0] mod 4 < 2 then
  begin   { every place of the run in turn, a second cut a few bytes behind }
    NetCutA := I.I[0] div 4 mod (Length(NetIn) + 1);
    NetCutB := NetCutA + I.I[0] div 7 mod 20;
  end;
  P := NewPkg;
  if Sock then
  begin
    TN_P0(NM($5B48B4, @TXPackage.Sub_005B48B4))(P);
    S := NewSock(1, 0);
  end
  else
    S := NetStream;
  Rounds := 0;
  repeat
    Inc(Rounds);
    if Sock then
      OK := TN_BP(NM($5B4458, @TXPackage.Sub_005B4458))(P, S)
    else
      OK := TN_BP(NM($5B4368, @TXPackage.Sub_005B4368))(P, S);
    LogI(Ord(OK));
    if OK then
    begin
      LogPkg(P);
      if Sock then
        TN_P0(NM($5B48B4, @TXPackage.Sub_005B48B4))(P)
      else
      begin
        LogI(Ord(TN_BP(NM($5B42F4, @TXPackage.Sub_005B42F4))(P, S)));
        if Rnd and 1 = 0 then
          TN_P0(NM($5B48B4, @TXPackage.Sub_005B48B4))(P);
      end;
    end
    else
      LogFields(P, 'iC i10');
  until (Rounds > 60) or ((NetInPos >= Length(NetIn)) and not OK);
  N := GetL(P, $C);
  if N < 14 then
    for K := 0 to N - 1 do
      LogI(GetByte(GetP(P, 8), K));
  FreePkg(P);
  O.Text := LogText;
end;

{ 0x5B41B8: the sender, when the socket takes only a part }
procedure R_PkgSend(Side: Integer; var I: TInp; var O: TOut);
var
  P, S: Pointer;
  K: Integer;
type
  TSend = function(P: Pointer; A, B: Integer; Sock: Pointer): Boolean;
begin
  NetSide := Side;
  LogReset;
  DetourSelect(dgLog or dgSockets);
  NetSendCut := Rnd mod 4 <> 0;
  P := NewPkg;
  S := NewSock(7, 0);
  TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(P, 1200);
  TN_PI(NM($5B3E08, @TXPackage.Sub_005B3E08))(P, RndInt);
  for K := 1 to Rnd mod 12 do
    PkgWrite(P);
  if Rnd mod 20 = 0 then
    PutL(P, $C, Rnd mod 14);      { an unfinished package is not sent }
  LogI(Ord(TSend(NM($5B41B8, @TXPackage.Sub_005B41B8))(P, RndInt, RndInt, S)));
  LogPkg(P);
  NetSendCut := False;
  FreePkg(P);
  O.Text := LogText;
end;

{ ---- XLan ---- }

type
  TNetLan = class(TXLan)     { the port's side: the empty virtual methods report }
    procedure Sub_005BA6E4(AClient: TObject; P: TXPackage); override;
    procedure Sub_005BA714(Code: Integer); override;
  end;

procedure LogClient(C: Pointer);
begin
  if PtrUInt(C) < $10000 then
    LogI(Integer(C))          { nil, or the reason of an end }
  else
    LogFields(C, 's4 s8 bC i10 b14 i18');
end;

procedure EvGame(Self, Client, P: Pointer);
begin
  LogS('game ');
  LogClient(Client);
  LogPkg(P);
end;

procedure EvCode(Self: Pointer; Code: Integer);
begin
  LogS('code ');
  LogI(Byte(Code));      { the original passes DL }
end;

procedure TNetLan.Sub_005BA6E4(AClient: TObject; P: TXPackage);
begin
  EvGame(Self, AClient, P);
end;

procedure TNetLan.Sub_005BA714(Code: Integer);
begin
  EvCode(Self, Code);
end;

{ the event handlers: Data is the number of the event }
procedure EvClient(Data: Integer; Sender, Client: Pointer);
begin
  LogS('event ');
  LogI(Data);
  LogClient(Client);
end;

procedure EvNotify(Data: Integer; Sender: Pointer);
begin
  LogS('event ');
  LogI(Data);
end;

function NewList: Pointer;
begin
  if NetSide = 0 then
    Result := OCreate('TPersistentObjectList', $89DD0C)
  else
    Result := TPersistentObjectList.Create;
end;

procedure ListAdd(L, Item: Pointer);
type
  TAdd = function(L, Item: Pointer): Integer;
begin
  TAdd(NM($89DD90, @TPersistentObjectList.Sub_0089DD90))(L, Item);
end;

function ListItem(L: Pointer; K: Integer): Pointer;
begin
  if NetSide = 0 then
    Result := PPointer(PByte(GetP(L, 8)) + K * 4)^
  else
    Result := TPersistentObjectList(L).FList^[K];
end;

function ListCount(L: Pointer): Integer;
begin
  if NetSide = 0 then
    Result := GetL(L, $C)
  else
    Result := TPersistentObjectList(L).Count;
end;

{ a text field of an object: a literal for the original, a copy with a reference for the port }
procedure SetStr(Obj: Pointer; Ofs: Integer; const S: AnsiString);
begin
  if NetSide = 0 then
    PutP(Obj, Ofs, OLit(S))
  else
    PAnsiString(PByte(Obj) + Ofs)^ := S;
end;

function RndName: AnsiString;
begin
  Result := RndStr(12);
end;

function NewClient(Id: LongWord): Pointer;
begin
  if NetSide = 0 then
    Result := ONew('TXLanClientInfoBase')
  else
    Result := TXLanClientInfoBase.Create;
  SetStr(Result, 4, RndName);
  SetStr(Result, 8, RndName);
  PutByte(Result, $C, Rnd and 1);
  PutL(Result, $10, Id);
  PutByte(Result, $14, Rnd);
  PutL(Result, $18, Rnd);
end;

function NewServerInfo: Pointer;
begin
  if NetSide = 0 then
    Result := ONew('TXLanServerInfoBase')
  else
    Result := TXLanServerInfoBase.Create;
  SetStr(Result, 4, RndName);
  SetStr(Result, 8, RndName);
  PutL(Result, $C, Rnd mod 9);
  SetStr(Result, $10, RndName);
  PutByte(Result, $14, Rnd and 1);
  SetStr(Result, $18, 'pw');
  PutL(Result, $1C, 1);
  PutL(Result, $20, 200002);
  PutByte(Result, $24, Rnd);
  PutByte(Result, $25, Rnd and 1);
  PutL(Result, $28, RndInt);
end;

procedure LogServerInfo(S: Pointer);
begin
  LogFields(S, 's4 s8 iC s10 b14 s18 i1C i20 b24 b25 i28');
end;

function NewParser: Pointer;
type
  TC = function(Cls: Pointer; Alloc: Integer; Parent: Pointer): Pointer;
begin
  if NetSide = 0 then
    Result := TC(OA($8958C4))(OVMT('TOSWParserStruct'), 1, nil)
  else
    Result := TOSWParserStruct.Create(nil);
end;

procedure LogParser(P: Pointer; Depth: Integer);
var
  K: Integer;
begin
  LogFields(P, 's14 s10');
  if (GetP(P, $C) <> nil) and (Depth < 5) then
  begin
    LogI(ListCount(GetP(P, $C)));
    for K := 0 to ListCount(GetP(P, $C)) - 1 do
      LogParser(ListItem(GetP(P, $C), K), Depth + 1);
  end;
end;

{ the info records of the session: 0x5B4D28 .. 0x5B4EE0, with a package that may be too short }
procedure R_LanInfos(Side: Integer; var I: TInp; var O: TOut);
var
  P, C, D: Pointer;
  Server: Boolean;
begin
  NetSide := Side;
  LogReset;
  DetourSelect(dgLog or dgSockets);
  P := NewPkg;
  Server := Rnd and 1 = 0;
  if Server then
  begin
    C := NewServerInfo;
    D := NewServerInfo;
    TN_PP(NM($5B4E7C, @TXLanServerInfoBase.Sub_005B4E7C))(C, P);
  end
  else
  begin
    C := NewClient(RndInt);
    D := NewClient(RndInt);
    TN_PP(NM($5B4D70, @TXLanClientInfoBase.Sub_005B4D70))(C, P);
  end;
  LogPkg(P);
  if Rnd and 3 = 0 then
  begin   { cut between two fields: the first text only }
    PutL(P, $C, 16 + Length(StrOf(GetP(C, 4))));
    PutL(GetP(P, 8), 0, GetL(P, $C) - 14);
  end;
  if Server then
  begin
    TN_PP(NM($5B4E18, @TXLanServerInfoBase.Sub_005B4E18))(D, P);
    LogServerInfo(D);
    TN_P0(NM($5B4EE0, @TXLanServerInfoBase.Sub_005B4EE0))(D);
    LogServerInfo(D);
  end
  else
  begin
    TN_PP(NM($5B4D28, @TXLanClientInfoBase.Sub_005B4D28))(D, P);
    LogClient(D);
    TN_P0(NM($5B4DB8, @TXLanClientInfoBase.Sub_005B4DB8))(D);
    LogClient(D);
  end;
  LogPkg(P);
  FreePkg(P);
  O.Text := LogText;
end;

procedure PutEvent(Lan: Pointer; Ofs: Integer; Code: Pointer; Id: Integer);
begin
  PutP(Lan, Ofs, Code);
  PutL(Lan, Ofs + 4, Id);
end;

const
  cLanMe = 2;       { own id; the host has 1, the others 3, 4, 5 }

{ a session: mode, own info, the clients, the client socket (number 0) and three connections of a LAN host }
function NewLan(Mode: Integer; Public_: Boolean): Pointer;
var
  Srv, L, W, S: Pointer;
  K: Integer;
begin
  if NetSide = 0 then
  begin
    Result := ONew('TXLan');
    OSlot(Result, 5, @EvGame);
    OSlot(Result, 8, @EvCode);
    Srv := ONew('TClientSocket');
    PutP(Srv, $90, NewSock(1000, 0));
    PutP(Result, 8, Srv);
    Srv := ONew('TServerSocket');
    W := ONew('TServerWinSocket');
    PutP(Srv, $90, W);
    L := ONew('TList');
    PutP(W, $60, L);
    PutP(Result, 4, Srv);
    PutP(L, 4, System.GetMem(64));
    PutL(L, 8, 3);
    PutL(L, $C, 16);
  end
  else
  begin
    Result := TNetLan.NewInstance;
    TXLan(Result).FField0666 := TClientSocket.Create(nil);
    for K := 4 to TClientSocket.InstanceSize div 4 - 1 do
      if GetP(TXLan(Result).FField0666, K * 4) = Pointer(TXLan(Result).FField0666.Socket) then
      begin
        PutP(TXLan(Result).FField0666, K * 4, NewSock(1000, 0));
        Break;
      end;
    TXLan(Result).FServerSocket := TServerSocket.Create(nil);
    W := TXLan(Result).FServerSocket.Socket;
    L := nil;
    for K := 1 to TServerWinSocket.InstanceSize div 4 - 1 do
    begin
      S := GetP(W, K * 4);
      if (PtrUInt(S) > $10000) and Readable(S) and (PPointer(S)^ = Pointer(TList)) then
        L := S;
    end;
    for K := 0 to 2 do
      TList(L).Add(nil);
  end;
  for K := 0 to 2 do
  begin
    S := NewSock(3 + K, 1 + K);
    if Rnd mod 5 <> 0 then
      SetSockData(S, NewPkg);
    if NetSide = 0 then
      PPointer(PByte(GetP(L, 4)) + K * 4)^ := S
    else
      TList(L)[K] := S;
  end;
  SetSockData(NetSocks[0].Obj, NewPkg);
  PutP(Result, $14, NewList);
  PutP(Result, $18, NewList);
  PutByte(Result, $1C, Mode);
  PutP(Result, $20, NewClient(cLanMe));
  PutP(Result, $24, NewServerInfo);
  PutEvent(Result, $28, @EvClient, 28);
  PutEvent(Result, $30, @EvClient, 30);
  PutEvent(Result, $40, @EvClient, 40);
  PutEvent(Result, $48, @EvClient, 48);
  PutEvent(Result, $50, @EvClient, 50);
  PutEvent(Result, $58, @EvNotify, 58);
  PutP(Result, $74, NewParser);
  if Public_ then
    if NetSide = 0 then
      PutP(Result, $7C, OCreate('TXLanPublicServer', $5B3384))
    else
      PutP(Result, $7C, TXLanPublicServer.Create);
  PutL(Result, $80, cLanMe);
  if Rnd mod 8 <> 0 then
    ListAdd(GetP(Result, $18), GetP(Result, $20));
  if Rnd mod 8 <> 0 then
    ListAdd(GetP(Result, $18), NewClient(1));
  if Rnd and 1 = 0 then
    ListAdd(GetP(Result, $18), NewClient(3));
end;

procedure LogPublic(P: Pointer);
var
  L, C, S: Pointer;
  K, M: Integer;

  function IndexIn(L, Item: Pointer): Integer;
  begin
    for Result := 0 to ListCount(L) - 1 do
      if ListItem(L, Result) = Item then
        Exit;
    Result := -1;
  end;

begin
  if P = nil then
    Exit;
  L := GetP(P, 4);
  LogS('public ');
  LogI(ListCount(L));
  for K := 0 to ListCount(L) - 1 do
  begin
    C := ListItem(L, K);
    LogI(IndexIn(GetP(P, 8), GetP(C, 4)));
    LogFields(C, 's8 sC i10 i14 b18 i1C i20 i28 i2C s30 i38 i3C');
  end;
  LogI(ListCount(GetP(P, 8)));
  for K := 0 to ListCount(GetP(P, 8)) - 1 do
  begin
    S := ListItem(GetP(P, 8), K);
    LogFields(S, 's4 s8 i10 b14 b15 i18 b1C b1D i20');
    for M := 0 to ListCount(GetP(S, $C)) - 1 do
      LogI(IndexIn(L, ListItem(GetP(S, $C), M)));
  end;
end;

procedure LogLan(L: Pointer);
var
  K: Integer;
begin
  LogS(#10'lan ');
  LogFields(L, 'b1C i60 i64 i68 i6C i78 i80 s84 s88 s8C s90 s94 i98 i9C sA0 sA4 iA8 iAC iB0 iB8 iBC sC0 bD4 iD8 iDC iE0');
  LogClient(GetP(L, $20));
  LogServerInfo(GetP(L, $24));
  LogI(ListCount(GetP(L, $18)));
  for K := 0 to ListCount(GetP(L, $18)) - 1 do
    LogClient(ListItem(GetP(L, $18), K));
  LogParser(GetP(L, $74), 0);
  LogPublic(GetP(L, $7C));
end;

{ the bytes of a session message as the other side writes them; the port's package writes them, for both sides the
  same (its writer is compared above) }
type
  TNetWriter = class(TXPackageWriter)
    FNoSender: Boolean;
    procedure Session(Kind: Integer);
    procedure Text(const S: AnsiString);
    procedure PublicState(Kind: Integer);
  end;

procedure TNetWriter.Text(const S: AnsiString);
begin
  Sub_005B47F4(S);
end;

procedure TNetWriter.Session(Kind: Integer);
var
  K, N: Integer;

  procedure Info;
  begin
    Sub_005B47B0(RndName);
    Sub_005B47B0(RndName);
    Sub_005B4760(Rnd and 1 = 0);
    Sub_005B4774(1 + Rnd mod 6);
    Sub_005B4838(Rnd);
    Sub_005B4774(RndInt);
  end;

  procedure ServerInfo;
  begin
    Sub_005B47B0(RndName);
    Sub_005B47B0(RndName);
    Sub_005B4774(Rnd mod 9);
    Sub_005B4774(200002);
    Sub_005B47B0(RndName);
    Sub_005B4760(Rnd and 1 = 0);
    Sub_005B4838(Rnd);
    Sub_005B4760(Rnd and 1 = 0);
    Sub_005B4774(RndInt);
  end;

  procedure ParserText(Depth: Integer);
  var
    S: AnsiString;
    M, C: Integer;
  begin
    S := RndName;
    Sub_005B4774(Length(S));
    if S <> '' then
      Sub_005B4620(S[1], Length(S));
    S := RndName;
    Sub_005B4774(Length(S));
    if S <> '' then
      Sub_005B4620(S[1], Length(S));
    C := Rnd mod 3;
    if Depth = 3 then
      C := 0;
    Sub_005B4774(C);
    for M := 1 to C do
      ParserText(Depth + 1);
  end;

begin
  Sub_005B4544(Kind);
  case Kind of
    100, 102: Info;
    101:
      begin
        if Rnd mod 3 = 0 then
          Sub_005B47B0(RndName)
        else
          Sub_005B47B0('pw');
        Info;
      end;
    200: ServerInfo;
    201:
      begin
        Sub_005B4774(1);
        ServerInfo;
        N := Rnd mod 4;
        Sub_005B4774(N);
        for K := 1 to N do
        begin
          Sub_005B4774(1 + Rnd mod 6);
          Info;
        end;
      end;
    50, 444:
      begin
        Sub_005B4774(RndInt);
        ParserText(0);
      end;
    103, 202, 203: ;
  else
    for K := 1 to Rnd mod 20 do
      Sub_005B4838(Rnd);
  end;
end;

{ the answers of the public server that keep its list of clients and sessions }
procedure TNetWriter.PublicState(Kind: Integer);
var
  K, N: Integer;

  function Id: Integer;
  begin
    Result := 1 + Rnd mod 7;
  end;

  procedure D;
  var
    X: Double;
  begin
    X := Rnd / 65536;
    Sub_005B4620(X, 8);
  end;

  procedure ClientInfo;
  begin
    Sub_005B4838(Rnd and 15);
    Text(RndName);
    Text(RndName);
    Text(RndName);
    Sub_005B4774(RndInt);
    Sub_005B4774(RndInt);
    Sub_005B4774(RndInt);
    D;
    D;
  end;

  procedure SessionInfo;
  begin
    Sub_005B4774(Rnd mod 9);
    Text(RndName);
    Text(RndName);
    Sub_005B4774(RndInt);
    Sub_005B4760(Rnd and 1 = 0);
    Sub_005B4838(Rnd mod 5);
  end;

  procedure Sessions;
  var
    A, B: Integer;
  begin
    for A := 1 to Rnd mod 4 do
    begin
      Sub_005B4774(Id);
      SessionInfo;
      N := Rnd mod 4;
      Sub_005B4774(N);
      for B := 1 to N do
        Sub_005B4774(Id);
    end;
    Sub_005B4774(0);
  end;

begin
  Sub_005B4544(Kind);
  FNoSender := False;
  case Kind of
    409, 411:
      begin
        if Rnd mod 4 = 0 then
          Sub_005B4838(1 + Rnd mod 8)
        else
          Sub_005B4838(0);
        Text(RndName);
        Text(RndName);
        Sub_005B4774(RndInt);
        Sub_005B4774(RndInt);
        Sub_005B4774(RndInt);
        D;
        Text(RndName);
        for K := 1 to Rnd mod 6 do
        begin
          Sub_005B4774(Id);
          ClientInfo;
        end;
        Sub_005B4774(0);
        Sessions;
      end;
    413:
      begin
        Sub_005B4838(Rnd and 15);
        SessionInfo;
      end;
    417:
      begin
        Sub_005B4760(Rnd and 1 = 0);
        N := Rnd mod 4;
        Sub_005B4774(N);
        for K := 1 to N do
        begin
          Sub_005B4774(Id);
          Sub_005B4838(Rnd and 15);
        end;
      end;
    438: Sub_005B4774(3 + Rnd mod 5);     { never the own id: the game would release its own info }
    415:
      begin
        Sub_005B4774(Id);
        Sub_005B4838(Rnd and 15);
      end;
    419:
      begin
        N := Rnd mod 4;
        Sub_005B4774(N);
        for K := 1 to N do
          if Rnd mod 4 = 0 then
          begin
            Sub_005B4774(0);
            Sub_005B4774(RndInt);
          end
          else
          begin
            Sub_005B4774(Id);
            Sub_005B4838(Rnd and 15);
          end;
      end;
    421:
      begin
        SessionInfo;
        N := Rnd mod 4;
        Sub_005B4774(N);
        for K := 1 to N do
        begin
          Sub_005B4774(Id);
          Sub_005B4838(Rnd and 15);
        end;
      end;
    428: Sub_005B4838(Rnd);
    403:
      begin
        Sub_005B4774(Id);
        Sub_005B4838(Rnd and 15);
        Text(RndName);
        Text(RndName);
        Sub_005B4774(RndInt);
        Sub_005B4774(RndInt);
        Sub_005B4774(RndInt);
        D;
        Text(RndName);
        D;
      end;
    422, 436:
      begin
        Text(RndName);
        Text(RndName);
        Text(RndName);
        Sub_005B4838(Rnd and 15);
        Sub_005B4774(RndInt);
        Sub_005B4774(RndInt);
        Sub_005B4774(RndInt);
        D;
        D;
      end;
    405, 407: Text(RndName);
    425:
      begin
        Text(RndName);
        Sub_005B4760(Rnd and 1 = 0);
      end;
    432:
      begin
        D;
        N := Rnd mod 4;
        Sub_005B4774(N);
        for K := 1 to N do
        begin
          Sub_005B4774(Id);
          Sub_005B4774(RndInt);
        end;
      end;
    401:
      begin
        FNoSender := Rnd and 1 = 0;
        if not FNoSender then
          D                                { the time of the sender }
        else
        begin                              { a list, without a sender }
          N := Rnd mod 4;
          Sub_005B4774(N);
          for K := 1 to N do
          begin
            Sub_005B4774(Id);
            D;
          end;
        end;
      end;
    481: Sessions;
  end;
end;

const
  cSessionKinds: array[0..11] of Integer = (100, 101, 102, 103, 200, 201, 202, 203, 50, 1200, 1120, 1001);
  cPublicKinds: array[0..23] of Integer = (411, 409, 413, 413, 413, 415, 415, 415, 417, 438, 419, 421, 421, 428, 403,
    422, 436, 423, 407, 405, 425, 432, 401, 481);

{ 0x5B7674: a run of messages in pieces through the client's socket, into 0x5B77E4, 0x5B784C (host), 0x5B7BE0
  (client) and 0x5B7F58 (public server) }
procedure R_LanReceive(Side: Integer; var I: TInp; var O: TOut);
var
  L, S: Pointer;
  W: TNetWriter;
  K, N, Kind: Integer;
  Pub: Boolean;
type
  TRead = procedure(Lan, Sender, Sock: Pointer);
begin
  NetSide := Side;
  LogReset;
  DetourSelect(dgLog or dgSockets);
  Pub := I.I[0] and 1 = 0;
  NetSendCut := False;
  NetIn := '';
  W := TNetWriter.Create;
  for K := 0 to Rnd mod 8 do
  begin
    if Pub and (Rnd mod 4 <> 0) then
    begin
      Kind := cPublicKinds[Rnd mod 24];
      if (K = 0) and (Rnd and 1 = 0) then
        Kind := 411;
      W.PublicState(Kind);
    end
    else
    begin
      Kind := cSessionKinds[Rnd mod 12];
      W.FNoSender := False;
      W.Session(Kind);
    end;
    W.Sub_005B3E08(1 + Rnd mod 5);
    if (Kind = 417) and (W.Sub_005B3DF8 = cLanMe) then
      W.Sub_005B3E08(3);
    if W.FNoSender then
      W.Sub_005B3E08(0);
    if (K = 0) and Pub and (Kind = 411) then
      W.Sub_005B3E08(cLanMe);
    if Rnd and 1 = 0 then
      W.Sub_005B3E24(1 + Rnd mod 5);
    N := Length(NetIn);
    SetLength(NetIn, N + W.FPosition);
    Move(W.FBuffer[0], NetIn[N + 1], W.FPosition);
  end;
  W.Free;
  L := NewLan(1 + Rnd mod 3, Pub);
  S := NetSocks[0].Obj;
  TN_P0(NM($5B48B4, @TXPackage.Sub_005B48B4))(SockData(S));
  NetInPos := 0;
  NetCutA := -1;
  if I.I[0] and 2 = 0 then
  begin
    NetCutA := I.I[0] div 4 mod (Length(NetIn) + 1);
    NetCutB := NetCutA + I.I[0] div 9 mod 20;
  end;
  K := 0;
  while (NetInPos < Length(NetIn)) and (K < 60) and (SockData(S) <> nil) do
  begin
    Inc(K);
    TRead(NM($5B7674, @TXLan.Sub_005B7674))(L, nil, S);
  end;
  LogLan(L);
  O.Text := LogText;
end;

{ 0x5BA194 and 0x5BA3A4: who gets a package, with which ids; 0x5BB2C4: the queue of the send thread }
procedure R_LanRoute(Side: Integer; var I: TInp; var O: TOut);
var
  L, P, Q, D, A, B: Pointer;
  K: Integer;
  Loop: Boolean;
type
  TRoute = procedure(Lan, P, From, To_: Pointer; Loopback: Boolean);
  TRoute1 = procedure(Lan, P, To_: Pointer; Loopback: Boolean);
  TParserSend = procedure(Lan: Pointer; Route: Integer; Parser: Pointer);

  function Someone: Pointer;
  begin
    case Rnd mod 5 of
      0: Result := nil;
      1: Result := GetP(L, $20);
    else
      Result := NewClient(1 + Rnd mod 6);
    end;
  end;

begin
  NetSide := Side;
  LogReset;
  DetourSelect(dgLog or dgSockets);
  L := NewLan(Rnd mod 4, Rnd and 1 = 0);
  if NetSide = 0 then
    Q := ONew('TSendDataThread')
  else
    Q := TSendDataThread.NewInstance;
  if NetSide = 0 then
    PutP(Q, $40, NewList)
  else
    TSendDataThread(Q).FQueue := TPersistentObjectList(NewList);
  PutP(L, $C4, Q);
  P := NewPkg;
  TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(P, 1200);
  for K := 1 to Rnd mod 5 do
    PkgWrite(P);
  TN_PI(NM($5B4544 + 0, @TXPackage.Sub_005B4544))(P, 1200);
  TN_BI(NM($5B4774, @TXPackage.Sub_005B4774))(P, RndInt);
  A := Someone;
  B := Someone;
  Loop := Rnd and 1 = 0;
  LogI(Ord(Loop));
  case Rnd mod 7 of
    0: TRoute(NM($5BA194, @TXLan.Sub_005BA194))(L, P, A, B, Loop);
    1: TRoute(NM($5BA3A4, @TXLan.Sub_005BA3A4))(L, P, A, B, Loop);
    2: TRoute1(NM($5BA5C8, @TXLan.Sub_005BA5C8))(L, P, B, Loop);
    3: TRoute1(NM($5BA5E4, @TXLan.Sub_005BA5E4))(L, P, B, Loop);
    4: TN_PP(NM($5BADD0, @TXLan.Sub_005BADD0))(L, P);
    5: TN_PP(NM($5BADFC, @TXLan.Sub_005BADFC))(L, P);
    6: TParserSend(NM($5BAE28, @TXLan.Sub_005BAE28))(L, RndInt, GetP(L, $74));
  end;
  if NetSide = 0 then
    Q := GetP(Q, $40)
  else
    Q := TSendDataThread(Q).FQueue;
  LogI(ListCount(Q));
  for K := 0 to ListCount(Q) - 1 do
  begin
    D := ListItem(Q, K);
    LogFields(D, 'i4 i8');
    LogX(SockId(GetP(D, $C)));
    LogI(Ord(GetP(D, $10) = P));
  end;
  LogPkg(P);
  LogLan(L);
  O.Text := LogText;
end;

{ the requests to the public server: each writes one package }
procedure R_LanRequests(Side: Integer; var I: TInp; var O: TOut);
type
  T0 = procedure(L: Pointer);
  T1 = procedure(L: Pointer; A: Integer);
  T2 = procedure(L: Pointer; A, B: Integer);
  T4 = procedure(L: Pointer; A, B, C, D: Integer);
  TS = procedure(L, S: Pointer);
  T1S = procedure(L: Pointer; A: Integer; S: Pointer);
  T2S = procedure(L: Pointer; A, B: Integer; S: Pointer);
  T2P = procedure(L: Pointer; A, B: Integer; P: Pointer);
  TArr = procedure(L, A: Pointer; High: Integer);
var
  L, T: Pointer;
  S: AnsiString;
  A: array[0..9] of Integer;
  K: Integer;
begin
  NetSide := Side;
  LogReset;
  DetourSelect(dgLog or dgSockets);
  L := NewLan(1 + Rnd mod 3, True);
  S := RndStr(300 - 290 * Ord(Rnd mod 8 <> 0));
  if NetSide = 0 then
    T := OLit(S)
  else
    T := Pointer(S);
  for K := 0 to 9 do
    A[K] := RndInt;
  SetStr(L, $A4, RndName);
  case I.I[0] mod 39 of
    0: T1(NM($5B6448, @TXLan.Sub_005B6448))(L, A[0]);
    1: T0(NM($5B64C0, @TXLan.Sub_005B64C0))(L);
    2: T1(NM($5B652C, @TXLan.Sub_005B652C))(L, A[0]);
    3: T2(NM($5B65A4, @TXLan.Sub_005B65A4))(L, A[0], A[1]);
    4: T2(NM($5B662C, @TXLan.Sub_005B662C))(L, A[0], A[1]);
    5: T1(NM($5B66B4, @TXLan.Sub_005B66B4))(L, A[0]);
    6: T4(NM($5B672C, @TXLan.Sub_005B672C))(L, A[0], A[1], A[2], A[3]);
    7: T2(NM($5B6894, @TXLan.Sub_005B6894))(L, A[0], A[1]);
    8: T1(NM($5B691C, @TXLan.Sub_005B691C))(L, A[0]);
    9: T4(NM($5B6994, @TXLan.Sub_005B6994))(L, A[0], A[1], A[2], A[3]);
    10: T1(NM($5B6BB8, @TXLan.Sub_005B6BB8))(L, A[0]);
    11: T4(NM($5B6C30, @TXLan.Sub_005B6C30))(L, A[0], A[1], A[2], A[3]);
    12: T2(NM($5B6CD0, @TXLan.Sub_005B6CD0))(L, A[0], A[1]);
    13: T2(NM($5B6D58, @TXLan.Sub_005B6D58))(L, A[0], A[1]);
    14: T0(NM($5B6DE0, @TXLan.Sub_005B6DE0))(L);
    15: T2(NM($5B6E4C, @TXLan.Sub_005B6E4C))(L, A[0], A[1]);
    16: T1(NM($5B6ED4, @TXLan.Sub_005B6ED4))(L, A[0]);
    17: T2(NM($5B6F4C, @TXLan.Sub_005B6F4C))(L, A[0], A[1]);
    18: T0(NM($5B6FD4, @TXLan.Sub_005B6FD4))(L);
    19: TArr(NM($5B7040, @TXLan.Sub_005B7040))(L, @A, Integer(Rnd mod 11) - 1);
    20: T0(NM($5B70C8, @TXLan.Sub_005B70C8))(L);
    21: T0(NM($5B7134, @TXLan.Sub_005B7134))(L);
    22: T0(NM($5B71A0, @TXLan.Sub_005B71A0))(L);
    23: T0(NM($5B720C, @TXLan.Sub_005B720C))(L);
    24: T2S(NM($5B67CC, @TXLan.Sub_005B67CC))(L, A[0], A[1], T);
    25: T2S(NM($5B6AF0, @TXLan.Sub_005B6AF0))(L, A[0], A[1], T);
    26: T0(NM($5B5E88, @TXLan.Sub_005B5E88))(L);
    27: T0(NM($5B5F08, @TXLan.Sub_005B5F08))(L);
    28: TS(NM($5B5F80, @TXLan.Sub_005B5F80))(L, T);
    29: TS(NM($5B5FF8, @TXLan.Sub_005B5FF8))(L, T);
    30: T1S(NM($5B6070, @TXLan.Sub_005B6070))(L, A[0], T);
    31: T1S(NM($5B6114, @TXLan.Sub_005B6114))(L, A[0], T);
    32: T2P(NM($5B61B8, @TXLan.Sub_005B61B8))(L, A[0], A[1], GetP(L, $74));
    33: T0(NM($5B62B4, @TXLan.Sub_005B62B4))(L);
    34: T0(NM($5B6320, @TXLan.Sub_005B6320))(L);
    35: T0(NM($5B63D4, @TXLan.Sub_005B63D4))(L);
    36: T0(NM($5B5768, @TXLan.Sub_005B5768))(L);
    37: T1(NM($5B5BA0, @TXLan.Sub_005B5BA0))(L, 1 + Rnd mod 6);
    38: T2(NM($5B56A8, @TXLan.Sub_005B56A8))(L, 1 + Rnd mod 6, A[0]);
  end;
  LogLan(L);
  O.Text := LogText;
end;

{ no input values: the scenario draws its own random numbers. The seed jumps, or the numbers of one input would be
  those of the input before, moved by one place. }
procedure GenNone(Index: Integer; var I: TInp);
begin
{$PUSH}{$Q-}{$R-}
  Seed := Seed * 1664525 + 1013904223;
{$POP}
  if Seed = 0 then
    Seed := 1;
  I.I[0] := Index;
end;

{ the tests read the fields of these classes by the same offsets on both sides }
procedure CheckLayout(Size: Integer; const Name: ShortString; Ofs: array of Pointer; const Want: array of Integer);
var
  K: Integer;
begin
  if Size <> OSize(Name) then
    WriteLn('layout ', Name, ': size ', Size, ', original ', OSize(Name));
  for K := 0 to High(Ofs) do
    if PtrUInt(Ofs[K]) <> Want[K] then
      WriteLn('layout ', Name, ': field ', K, ' at $', IntToHex(PtrUInt(Ofs[K]), 1), ', original $',
        IntToHex(Want[K], 1));
end;

procedure CheckNetLayouts;
begin
  CheckLayout(TXPackage.InstanceSize, 'TXPackage', [], []);
  CheckLayout(TXLanClientInfoBase.InstanceSize, 'TXLanClientInfoBase', [], []);
  CheckLayout(TXLanServerInfoBase.InstanceSize, 'TXLanServerInfoBase', [], []);
  CheckLayout(TXLanPublicServerClient.InstanceSize, 'TXLanPublicServerClient',
    [@TXLanPublicServerClient(nil).FLastGame], [$28]);
  CheckLayout(TXLanPublicServerSession.InstanceSize, 'TXLanPublicServerSession', [], []);
  CheckLayout(TSendData.InstanceSize, 'TSendData', [], []);
  CheckLayout(TOSWParserStruct.InstanceSize, 'TOSWParserStruct', [], []);
  CheckLayout(OSize('TXLan'), 'TXLan', [      { the port's is 4 bytes longer at the end } @TXLan(nil).FMode, @TXLan(nil).FField0517, @TXLan(nil).FField0765,
    @TXLan(nil).FField0977, @TXLan(nil).FField0596], [$1C, $20, $74, $C4, $E0]);
end;

procedure RegisterNet;
begin
  CheckNetLayouts;
  NetHooks;
  Add('XRecordPackage: write and read', $5B4620, 0, 0, 0, False, GenNone, R_Pkg);
  Add('XRecordPackage: stream and socket', $5B4458, 0, 0, 1, False, GenNone, R_PkgStream);
  Add('XRecordPackage: send in parts', $5B41B8, 0, 0, 1, False, GenNone, R_PkgSend);
  Add('XLan: info records', $5B4D28, 0, 0, 1, False, GenNone, R_LanInfos);
  Add('XLan: receive', $5B7674, 0, 0, 1, False, GenNone, R_LanReceive);
  Add('XLan: route', $5BA194, 0, 0, 1, False, GenNone, R_LanRoute);
  Add('XLan: requests', $5B6448, 0, 0, 1, False, GenNone, R_LanRequests);
end;
