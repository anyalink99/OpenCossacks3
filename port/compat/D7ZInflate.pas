unit D7ZInflate;
{$I oc3.inc}
{$R-}{$Q-}
{$POINTERMATH ON}

{ Compat: the inflate of zlib 1.0.4 as it is linked into the original game exe (0x4998A0..0x4A062D), translated
  from its machine code. On correct streams it gives what FPC's paszlib gives; it is here for cut off and damaged
  ones, where paszlib ends earlier or later than the original: the original looks up the codes of the fixed blocks
  with 7 bits (paszlib 9) and has no early end of the last block (a change of FPC's own).
  PORT: where the original leaves its memory the port reports a data error (D7Z_DATA_ERROR):
  - a dynamic block without any bit length or literal code (the original reads through nil), and a distance in a
    block without distance codes;
  - the unused half of a code table with a single code (the original takes the symbol from old stack contents);
  - length codes 286 and 287 of a fixed block in inflate_fast (the original copies until an access violation);
  and inflate_fast never gives back more input bytes than it took in the same call (0x4A05D6 has no such limit; by
  the code next_in could go before the start of a buffer just filled, no stream that does it was found).
  Compared with the original's machine code by `build.py --diff` (OSWZipFile.GetUncompressed). }

interface

uses D7ZDeflate;

const
  D7Z_NEED_DICT = 2;

type
  PHuft = ^THuft;
  { an entry of a decoding table }
  THuft = record
    exop: Byte;       { extra bits + 16, 0 = literal, 32 = end of block, 64 = no code, else bits of the next table }
    bits: Byte;
    base: LongWord;
    next: PHuft;
  end;

  PInflateState = ^TInflateState;

  TD7ZInput = record
    next_in: PByte;
    avail_in: Integer;
    total_in: Integer;
    next_out: PByte;
    avail_out: Integer;
    total_out: Integer;
    msg: PAnsiChar;
    state: PInflateState;
    adler: LongWord;
  end;

  TInflateState = record
    mode: Integer;                        { inflate: 0 method, 1 flag, 2..5 dictionary id, 6 dictionary, 7 blocks,
                                            8..11 check value, 12 done, 13 bad }
    method: LongWord;
    was, need: LongWord;
    bmode: Integer;                       { blocks: 0 type, 1 lens, 2 stored, 3 table, 4 btree, 5 dtree, 6 codes,
                                            7 dry, 8 done, 9 bad }
    last: Boolean;
    left: LongWord;
    table: LongWord;
    index: LongWord;
    blens: array[0..319] of LongWord;
    bb: LongWord;
    tb: PHuft;
    bitb: LongWord;                       { 20 }
    bitk: LongWord;                       { 1C }
    window: PByte;                        { 24 }
    wend: PByte;                          { 28 }
    read: PByte;                          { 2C }
    write: PByte;                         { 30 }
    check: LongWord;                      { 38 }
    cmode: Integer;                       { codes: 0 start, 1 len, 2 lenext, 3 dist, 4 distext, 5 copy, 6 lit,
                                            7 wash, 8 end, 9 bad }
    len: LongWord;                        { 04 }
    tree: PHuft;                          { 08 }
    cneed: LongWord;                      { 0C, or the extra bits }
    dist: LongWord;
    lbits, dbits: LongWord;               { 10, 11 }
    ltree, dtree: PHuft;                  { 12, 16 }
    pool: array[0..1439] of THuft;        { the original allocates every table }
  end;

function D7InflateInit(var Strm: TD7ZInput): Integer;    { 0x499A94: zlib header, window 15 bits }
function D7InflateReset(var Strm: TD7ZInput): Integer;   { 0x4998A0 }
function D7Inflate(var Strm: TD7ZInput): Integer;        { 0x499AC0 with Z_NO_FLUSH }
function D7InflateEnd(var Strm: TD7ZInput): Integer;     { 0x49990C }

implementation

const
  W_SIZE = 32768;

  { 0x8F40EC, 0x8F4168, 0x8F41E4, 0x8F425C (these two without the last two entries, see BuildFixed) }
  cplens: array[0..30] of LongWord = (3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59, 67,
    83, 99, 115, 131, 163, 195, 227, 258, 0, 0);
  cplext: array[0..30] of LongWord = (0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5,
    5, 5, 5, 0, 192, 192);
  cpdist: array[0..31] of LongWord = (1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385, 513,
    769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577, 0, 0);
  cpdext: array[0..31] of LongWord = (0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10,
    11, 11, 12, 12, 13, 13, 112, 112);
  { 0x8F44F4 }
  border: array[0..18] of Byte = (16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15);

var
  { a table that has no code at all }
  NoCode: THuft = (exop: 192; bits: 0; base: 0; next: nil);
  fixed_pool: array[0..529] of THuft;
  fixed_tl, fixed_td: PHuft;              { 0x901194, 0x901198; 7 and 5 bits (0x90118C, 0x901190) }

{ ---- the decoding tables ---- }

{ 0x49A20C: the tables of N codes with the lengths in B; T = the first table, M = its bits (in: the most wanted) }
function huft_build(B: PLongWord; N, S: Integer; const D, E: array of LongWord; out T: PHuft; var M: LongWord;
  Pool: PHuft; var Used: Integer): Integer;
var
  C, X: array[0..15] of LongWord;
  V: array[0..287] of LongWord;
  U: array[0..15] of PHuft;
  R: THuft;
  Q: PHuft;
  I, J, K, L, G, H, W, Y, Z, P, NV: Integer;
  A, F: LongWord;
begin
  FillChar(C, SizeOf(C), 0);
  for I := 0 to N - 1 do
    Inc(C[B[I]]);
  if C[0] = LongWord(N) then
  begin
    T := @NoCode;     { nil in the original }
    M := 0;
    Result := D7Z_OK;
    Exit;
  end;
  { the shortest and the longest code }
  K := 1;
  while C[K] = 0 do
    Inc(K);
  G := 15;
  while C[G] = 0 do
    Dec(G);
  L := M;
  if L < K then
    L := K;
  if L > G then
    L := G;
  M := L;
  Y := 1 shl K;
  for J := K to G - 1 do
  begin
    Dec(Y, C[J]);
    if Y < 0 then
    begin
      Result := D7Z_DATA_ERROR;
      Exit;
    end;
    Y := Y shl 1;
  end;
  Dec(Y, C[G]);
  if Y < 0 then
  begin
    Result := D7Z_DATA_ERROR;
    Exit;
  end;
  { an incomplete set is an error unless it is one code of one bit; the original builds its tables first }
  if (Y <> 0) and (G <> 1) then
  begin
    Result := D7Z_BUF_ERROR;
    Exit;
  end;
  Inc(C[G], Y);
  { the symbols in the order of their code lengths }
  X[1] := 0;
  for I := 2 to G do
    X[I] := X[I - 1] + C[I - 1];
  NV := 0;
  for I := 0 to N - 1 do
    if B[I] <> 0 then
    begin
      V[X[B[I]]] := I;
      Inc(X[B[I]]);
      Inc(NV);
    end;
  I := 0;
  X[0] := 0;
  P := 0;
  H := -1;
  W := -L;
  Z := 0;
  Q := nil;
  FillChar(R, SizeOf(R), 0);
  for K := K to G do
  begin
    A := C[K];
    while A <> 0 do
    begin
      Dec(A);
      while K > W + L do
      begin
        Inc(H);
        Inc(W, L);
        Z := G - W;
        if Z > L then
          Z := L;
        J := K - W;
        F := LongWord(1) shl J;
        if F > A + 1 then
        begin
          Dec(F, A + 1);
          Y := K;
          Inc(J);
          while J < Z do
          begin
            F := F shl 1;
            Inc(Y);
            if F <= C[Y] then
              Break;
            Dec(F, C[Y]);
            Inc(J);
          end;
          if J > Z then
            J := Z;
        end;
        Z := 1 shl J;
        Q := Pool + Used;
        Inc(Used, Z);
        U[H] := Q;
        if H = 0 then
          T := Q
        else
        begin
          X[H] := I;
          R.bits := L;
          R.exop := J;
          R.next := Q;
          U[H - 1][I shr (W - L)] := R;
        end;
      end;
      R.bits := K - W;
      R.base := 0;
      R.next := nil;
      if P >= NV then
        R.exop := 192
      else if V[P] < LongWord(S) then
      begin
        if V[P] < 256 then
          R.exop := 0
        else
          R.exop := 96;
        R.base := V[P];
      end
      else
      begin
        R.exop := Byte(E[V[P] - LongWord(S)] + 80);   { 286 and 287: 272 -> 16, a length of 0 }
        R.base := D[V[P] - LongWord(S)];
      end;
      Inc(P);
      J := I shr W;
      while J < Z do
      begin
        Q[J] := R;
        Inc(J, 1 shl (K - W));
      end;
      { the next code, bits reversed }
      J := 1 shl (K - 1);
      while I and J <> 0 do
      begin
        I := I xor J;
        J := J shr 1;
      end;
      I := I xor J;
      while LongWord(I and ((1 shl W) - 1)) <> X[H] do
      begin
        Dec(H);
        Dec(W, L);
      end;
    end;
  end;
  Result := D7Z_OK;
end;

{ 0x49A944; the original builds them at the first fixed block, the port at the start of the unit }
procedure BuildFixed;
var
  C: array[0..287] of LongWord;
  K, Used: Integer;
  M: LongWord;
begin
  for K := 0 to 287 do
    case K of
      144..255: C[K] := 9;
      256..279: C[K] := 7;
    else
      C[K] := 8;
    end;
  Used := 0;
  M := 7;
  huft_build(@C, 288, 257, cplens, cplext, fixed_tl, M, @fixed_pool, Used);
  for K := 0 to 29 do
    C[K] := 5;
  M := 5;
  { 30 of 32 codes: an incomplete set, which the original accepts here; two symbols that are no codes (112 + 80 = 192)
    fill it }
  C[30] := 5;
  C[31] := 5;
  huft_build(@C, 32, 0, cpdist, cpdext, fixed_td, M, @fixed_pool, Used);
end;

{ ---- the window ---- }

{ 0x49FFCC: window -> output; the new value of the result code R }
function inflate_flush(var S: TInflateState; var Z: TD7ZInput; R: Integer): Integer;

  procedure Part(Limit: PByte);
  var
    N: Integer;
  begin
    N := Limit - S.read;
    if N > Z.avail_out then
      N := Z.avail_out;
    if (N <> 0) and (R = D7Z_BUF_ERROR) then
      R := D7Z_OK;
    Dec(Z.avail_out, N);
    Inc(Z.total_out, N);
    S.check := D7Adler32(S.check, S.read, N);
    Z.adler := S.check;
    if N > 0 then
      Move(S.read^, Z.next_out^, N);
    Inc(Z.next_out, N);
    Inc(S.read, N);
  end;

begin
  if S.read <= S.write then
    Part(S.write)
  else
    Part(S.wend);
  if S.read = S.wend then
  begin
    S.read := S.window;
    if S.write = S.wend then
      S.write := S.window;
    Part(S.write);
  end;
  Result := R;
end;

function Space(const S: TInflateState): Integer; inline;
begin
  if S.write < S.read then
    Result := S.read - S.write - 1
  else
    Result := S.wend - S.write;
end;

{ NEEDOUT of zlib (e.g. 0x49FA9B): False when there is no room in the window even after a flush }
function NeedOut(var S: TInflateState; var Z: TD7ZInput; var R: Integer): Boolean;

  procedure Wrap;
  begin
    if (S.write = S.wend) and (S.read <> S.window) then
      S.write := S.window;
  end;

begin
  if Space(S) = 0 then
  begin
    Wrap;
    if Space(S) = 0 then
    begin
      R := inflate_flush(S, Z, R);
      Wrap;
      if Space(S) = 0 then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
  R := D7Z_OK;
  Result := True;
end;

{ NEEDBITS of zlib: False when the input ends first }
function NeedBits(var S: TInflateState; var Z: TD7ZInput; Count: LongWord; var R: Integer): Boolean;
begin
  while S.bitk < Count do
  begin
    if Z.avail_in = 0 then
    begin
      Result := False;
      Exit;
    end;
    R := D7Z_OK;
    S.bitb := S.bitb or (LongWord(Z.next_in^) shl S.bitk);
    Inc(Z.next_in);
    Dec(Z.avail_in);
    Inc(Z.total_in);
    Inc(S.bitk, 8);
  end;
  Result := True;
end;

procedure DumpBits(var S: TInflateState; Count: LongWord); inline;
begin
  S.bitb := S.bitb shr Count;
  Dec(S.bitk, Count);
end;

function Mask(Count: LongWord): LongWord; inline;   { 0x8F45E4 }
begin
  Result := (LongWord(1) shl Count) - 1;
end;

{ ---- literals, lengths and distances ---- }

const
  cBadLength: PAnsiChar = 'invalid literal/length code';
  cBadDist: PAnsiChar = 'invalid distance code';

{ 0x4A0198: called with 258 bytes of room in the window and 10 bytes of input }
function inflate_fast(var S: TInflateState; var Z: TD7ZInput): Integer;
var
  T: PHuft;
  B, K, E, ML, MD, C, D: LongWord;
  P, Q, F: PByte;
  N, M, Back: Integer;
begin
  P := Z.next_in;
  N := Z.avail_in;
  B := S.bitb;
  K := S.bitk;
  Q := S.write;
  M := Space(S);
  ML := Mask(S.lbits);
  MD := Mask(S.dbits);
  Result := D7Z_OK;
  repeat
    while K < 20 do
    begin
      Dec(N);
      B := B or (LongWord(P^) shl K);
      Inc(P);
      Inc(K, 8);
    end;
    T := S.ltree + (B and ML);
    while True do
    begin
      E := T^.exop;
      B := B shr T^.bits;
      Dec(K, T^.bits);
      if E and (16 or 64) <> 0 then
        Break;
      if E = 0 then
        Break;
      T := T^.next + (B and Mask(E));
    end;
    if E = 0 then
    begin
      Q^ := Byte(T^.base);
      Inc(Q);
      Dec(M);
    end
    else if E and 16 <> 0 then
    begin
      E := E and 15;
      C := T^.base + (B and Mask(E));
      B := B shr E;
      Dec(K, E);
      while K < 15 do
      begin
        Dec(N);
        B := B or (LongWord(P^) shl K);
        Inc(P);
        Inc(K, 8);
      end;
      T := S.dtree + (B and MD);
      while True do
      begin
        E := T^.exop;
        B := B shr T^.bits;
        Dec(K, T^.bits);
        if E and (16 or 64) <> 0 then
          Break;
        T := T^.next + (B and Mask(E));
      end;
      if E and 16 = 0 then
      begin
        Z.msg := cBadDist;
        Result := D7Z_DATA_ERROR;
        Break;
      end;
      E := E and 15;
      while K < E do
      begin
        Dec(N);
        B := B or (LongWord(P^) shl K);
        Inc(P);
        Inc(K, 8);
      end;
      D := T^.base + (B and Mask(E));
      B := B shr E;
      Dec(K, E);
      if C = 0 then     { PORT: the original copies until an access violation }
      begin
        Z.msg := cBadLength;
        Result := D7Z_DATA_ERROR;
        Break;
      end;
      Dec(M, C);
      if LongWord(Q - S.window) >= D then
        F := Q - D
      else
      begin
        { the start of the string is at the end of the window }
        E := D - LongWord(Q - S.window);
        F := S.wend - E;
        if C > E then
        begin
          Dec(C, E);
          repeat
            Q^ := F^;
            Inc(Q);
            Inc(F);
            Dec(E);
          until E = 0;
          F := S.window;
        end;
      end;
      repeat
        Q^ := F^;
        Inc(Q);
        Inc(F);
        Dec(C);
      until C = 0;
    end
    else
    begin
      if E and 32 <> 0 then
        Result := D7Z_STREAM_END
      else
      begin
        Z.msg := cBadLength;
        Result := D7Z_DATA_ERROR;
      end;
      Break;
    end;
  until (M < 258) or (N < 10);
  { give back the whole bytes left in the bit buffer; PORT: only those taken in this call }
  Back := K shr 3;
  if Back > Z.avail_in - N then
    Back := Z.avail_in - N;
  Inc(N, Back);
  Dec(P, Back);
  Dec(K, Back shl 3);
  S.bitb := B and Mask(K);
  S.bitk := K;
  Inc(Z.total_in, P - Z.next_in);
  Z.next_in := P;
  Z.avail_in := N;
  S.write := Q;
end;

{ 0x49F2D4 }
function inflate_codes(var S: TInflateState; var Z: TD7ZInput; R: Integer): Integer;
var
  T: PHuft;
  E: LongWord;
  F: PByte;
begin
  while True do
    case S.cmode of
      0:
        begin
          if (Space(S) >= 258) and (Z.avail_in >= 10) then
          begin
            R := inflate_fast(S, Z);
            if R <> D7Z_OK then
            begin
              if R = D7Z_STREAM_END then
                S.cmode := 7
              else
                S.cmode := 9;
              Continue;
            end;
          end;
          S.cneed := S.lbits;
          S.tree := S.ltree;
          S.cmode := 1;
        end;
      1, 3:
        begin
          if not NeedBits(S, Z, S.cneed, R) then
            Break;
          T := S.tree + (S.bitb and Mask(S.cneed));
          DumpBits(S, T^.bits);
          E := T^.exop;
          if (E = 0) and (S.cmode = 1) then
          begin
            S.len := T^.base;
            S.cmode := 6;
          end
          else if E and 16 <> 0 then
          begin
            S.cneed := E and 15;
            if S.cmode = 1 then
              S.len := T^.base
            else
              S.dist := T^.base;
            Inc(S.cmode);
          end
          else if E and 64 = 0 then
          begin
            S.cneed := E;
            S.tree := T^.next;
          end
          else if (E and 32 <> 0) and (S.cmode = 1) then
            S.cmode := 7
          else
          begin
            if S.cmode = 1 then
              Z.msg := cBadLength
            else
              Z.msg := cBadDist;
            S.cmode := 9;
            R := D7Z_DATA_ERROR;
            Break;
          end;
        end;
      2:
        begin
          if not NeedBits(S, Z, S.cneed, R) then
            Break;
          Inc(S.len, S.bitb and Mask(S.cneed));
          DumpBits(S, S.cneed);
          S.cneed := S.dbits;
          S.tree := S.dtree;
          S.cmode := 3;
        end;
      4:
        begin
          if not NeedBits(S, Z, S.cneed, R) then
            Break;
          Inc(S.dist, S.bitb and Mask(S.cneed));
          DumpBits(S, S.cneed);
          S.cmode := 5;
        end;
      5:
        begin
          while S.len <> 0 do
          begin
            if not NeedOut(S, Z, R) then
              Break;
            if LongWord(S.write - S.window) >= S.dist then
              F := S.write - S.dist
            else
              F := S.wend - (S.dist - LongWord(S.write - S.window));
            S.write^ := F^;
            Inc(S.write);
            Dec(S.len);
          end;
          if S.len <> 0 then
            Break;
          S.cmode := 0;
        end;
      6:
        begin
          if not NeedOut(S, Z, R) then
            Break;
          S.write^ := Byte(S.len);
          Inc(S.write);
          S.cmode := 0;
        end;
      7:
        begin
          R := inflate_flush(S, Z, R);
          if S.read <> S.write then
            Break;
          S.cmode := 8;
        end;
      8:
        begin
          R := D7Z_STREAM_END;
          Break;
        end;
    else
      R := D7Z_DATA_ERROR;
      Break;
    end;
  Result := inflate_flush(S, Z, R);
end;

{ ---- the blocks ---- }

{ 0x49DF28 }
function inflate_blocks(var S: TInflateState; var Z: TD7ZInput; R: Integer): Integer;

  procedure Bad(Msg: PAnsiChar);
  begin
    if Msg <> nil then
      Z.msg := Msg;
    S.bmode := 9;
    R := D7Z_DATA_ERROR;
  end;

  procedure AfterBlock;
  begin
    if S.last then
      S.bmode := 7
    else
      S.bmode := 0;
  end;

  procedure StartCodes(BL, BD: LongWord; TL, TD: PHuft);   { 0x49F270 }
  begin
    S.cmode := 0;
    S.lbits := BL;
    S.dbits := BD;
    S.ltree := TL;
    S.dtree := TD;
    S.bmode := 6;
  end;

  function Codes: LongWord;   { the number of the code lengths of the block }
  begin
    Result := 258 + (S.table and 31) + ((S.table shr 5) and 31);
  end;

var
  T, C, I, J, BL, BD: LongWord;
  N, Used: Integer;
  H, TL, TD: PHuft;
begin
  while True do
    case S.bmode of
      0:
        begin
          if not NeedBits(S, Z, 3, R) then
            Break;
          T := S.bitb and 7;
          S.last := T and 1 <> 0;
          DumpBits(S, 3);
          case T shr 1 of
            0:
              begin
                DumpBits(S, S.bitk and 7);
                S.bmode := 1;
              end;
            1: StartCodes(7, 5, fixed_tl, fixed_td);
            2: S.bmode := 3;
          else
            Bad('invalid block type');
            Break;
          end;
        end;
      1:
        begin
          if not NeedBits(S, Z, 32, R) then
            Break;
          if (not S.bitb) shr 16 <> S.bitb and $FFFF then
          begin
            Bad('invalid stored block lengths');
            Break;
          end;
          S.left := S.bitb and $FFFF;
          S.bitb := 0;
          S.bitk := 0;
          if S.left <> 0 then
            S.bmode := 2
          else
            AfterBlock;
        end;
      2:
        begin
          if (Z.avail_in = 0) or not NeedOut(S, Z, R) then
            Break;
          N := S.left;
          if N > Z.avail_in then
            N := Z.avail_in;
          if N > Space(S) then
            N := Space(S);
          Move(Z.next_in^, S.write^, N);
          Inc(Z.next_in, N);
          Dec(Z.avail_in, N);
          Inc(Z.total_in, N);
          Inc(S.write, N);
          Dec(S.left, N);
          if S.left = 0 then
            AfterBlock;
        end;
      3:
        begin
          if not NeedBits(S, Z, 14, R) then
            Break;
          S.table := S.bitb and $3FFF;
          if (S.table and 31 > 29) or ((S.table shr 5) and 31 > 29) then
          begin
            Bad('too many length or distance symbols');
            Break;
          end;
          DumpBits(S, 14);
          S.index := 0;
          S.bmode := 4;
        end;
      4:
        begin
          while S.index < 4 + S.table shr 10 do
          begin
            if not NeedBits(S, Z, 3, R) then
              Break;
            S.blens[border[S.index]] := S.bitb and 7;
            Inc(S.index);
            DumpBits(S, 3);
          end;
          if S.index < 4 + S.table shr 10 then
            Break;
          while S.index < 19 do
          begin
            S.blens[border[S.index]] := 0;
            Inc(S.index);
          end;
          S.bb := 7;
          Used := 0;
          { 0x49A7A0 }
          N := huft_build(@S.blens, 19, 19, cplens, cplext, S.tb, S.bb, @S.pool, Used);
          if (N <> D7Z_OK) or (S.bb = 0) then   { PORT: the original goes on without a table (nil) }
          begin
            if N = D7Z_DATA_ERROR then
              Bad('oversubscribed dynamic bit lengths tree')
            else
              Bad('incomplete dynamic bit lengths tree');
            Break;
          end;
          S.index := 0;
          S.bmode := 5;
        end;
      5:
        begin
          T := Codes;
          while S.index < T do
          begin
            if not NeedBits(S, Z, S.bb, R) then
              Break;
            H := S.tb + (S.bitb and Mask(S.bb));
            C := H^.base;
            if H^.exop <> 0 then
            begin
              Bad('invalid bit length repeat');   { PORT: see the unit comment, a table with a single code }
              Break;
            end;
            if C < 16 then
            begin
              DumpBits(S, H^.bits);
              S.blens[S.index] := C;
              Inc(S.index);
              Continue;
            end;
            if C = 18 then
            begin
              I := 7;
              J := 11;
            end
            else
            begin
              I := C - 14;
              J := 3;
            end;
            if not NeedBits(S, Z, H^.bits + I, R) then
              Break;
            DumpBits(S, H^.bits);
            Inc(J, S.bitb and Mask(I));
            DumpBits(S, I);
            if (S.index + J > T) or ((C = 16) and (S.index < 1)) then
            begin
              Bad('invalid bit length repeat');
              Break;
            end;
            if C = 16 then
              C := S.blens[S.index - 1]
            else
              C := 0;
            repeat
              S.blens[S.index] := C;
              Inc(S.index);
              Dec(J);
            until J = 0;
          end;
          if S.index < T then
            Break;
          { 0x49A814 }
          BL := 9;
          BD := 6;
          Used := 0;
          C := 257 + S.table and 31;
          N := huft_build(@S.blens, C, 257, cplens, cplext, TL, BL, @S.pool, Used);
          if N = D7Z_OK then
            N := huft_build(@S.blens[C], T - C, 0, cpdist, cpdext, TD, BD, @S.pool, Used);
          if N <> D7Z_OK then
          begin
            if N = D7Z_DATA_ERROR then
              Bad('oversubscribed literal/length tree')
            else
              Bad('incomplete literal/length tree');
            Break;
          end;
          StartCodes(BL, BD, TL, TD);
        end;
      6:
        begin
          R := inflate_codes(S, Z, R);
          if R <> D7Z_STREAM_END then
            Break;
          R := D7Z_OK;
          { the last block gives back a whole unused byte }
          if S.last and (S.bitk > 7) then
          begin
            Dec(S.bitk, 8);
            S.bitb := S.bitb and Mask(S.bitk);
            Inc(Z.avail_in);
            Dec(Z.next_in);
            Dec(Z.total_in);
          end;
          AfterBlock;
        end;
      7:
        begin
          R := inflate_flush(S, Z, R);
          if S.read <> S.write then
            Break;
          S.bmode := 8;
        end;
      8:
        begin
          R := D7Z_STREAM_END;
          Break;
        end;
    else
      R := D7Z_DATA_ERROR;
      Break;
    end;
  Result := inflate_flush(S, Z, R);
end;

{ 0x49DDB0 }
procedure blocks_reset(var S: TInflateState; var Z: TD7ZInput);
begin
  S.bmode := 0;
  S.bitk := 0;
  S.bitb := 0;
  S.read := S.window;
  S.write := S.window;
  S.check := 1;
  Z.adler := 1;
end;

{ ---- the interface ---- }

function D7InflateReset(var Strm: TD7ZInput): Integer;
begin
  if Strm.state = nil then
  begin
    Result := D7Z_STREAM_ERROR;
    Exit;
  end;
  Strm.total_in := 0;
  Strm.total_out := 0;
  Strm.msg := nil;
  Strm.state^.mode := 0;
  blocks_reset(Strm.state^, Strm);
  Result := D7Z_OK;
end;

function D7InflateInit(var Strm: TD7ZInput): Integer;
begin
  { the original's allocator clears its blocks (0x497764): a distance before the start of the data reads zeros }
  Strm.state := AllocMem(SizeOf(TInflateState));
  Strm.state^.window := AllocMem(W_SIZE);
  Strm.state^.wend := Strm.state^.window + W_SIZE;
  Result := D7InflateReset(Strm);
end;

function D7InflateEnd(var Strm: TD7ZInput): Integer;
begin
  if Strm.state = nil then
  begin
    Result := D7Z_STREAM_ERROR;
    Exit;
  end;
  FreeMem(Strm.state^.window);
  FreeMem(Strm.state);
  Strm.state := nil;
  Result := D7Z_OK;
end;

function D7Inflate(var Strm: TD7ZInput): Integer;
var
  S: PInflateState;
  B: LongWord;

  procedure Bad(Msg: PAnsiChar);
  begin
    S^.mode := 13;
    Strm.msg := Msg;
  end;

begin
  S := Strm.state;
  if (S = nil) or (Strm.next_in = nil) then
  begin
    Result := D7Z_STREAM_ERROR;
    Exit;
  end;
  Result := D7Z_BUF_ERROR;
  while True do
  begin
    B := 0;
    if S^.mode in [0..5, 8..11] then
    begin
      if Strm.avail_in = 0 then
        Exit;
      Result := D7Z_OK;
      B := Strm.next_in^;
      Inc(Strm.next_in);
      Dec(Strm.avail_in);
      Inc(Strm.total_in);
    end;
    case S^.mode of
      0:
        begin
          S^.method := B;
          S^.mode := 1;
          if B and 15 <> 8 then
            Bad('unknown compression method')
          else if B shr 4 + 8 > 15 then
            Bad('invalid window size');
        end;
      1:
        if (S^.method shl 8 + B) mod 31 <> 0 then
          Bad('incorrect header check')
        else if B and 32 <> 0 then
          S^.mode := 2
        else
          S^.mode := 7;
      2..5, 8..11:
        begin
          S^.need := S^.need shl 8 or B;
          Inc(S^.mode);
          if S^.mode = 6 then
          begin
            Strm.adler := S^.need;
            Result := D7Z_NEED_DICT;
            Exit;
          end;
          if (S^.mode = 12) and (S^.need <> S^.was) then
            Bad('incorrect data check');
        end;
      6:
        begin
          Bad('need dictionary');
          Result := D7Z_STREAM_ERROR;
          Exit;
        end;
      7:
        begin
          Result := inflate_blocks(S^, Strm, Result);
          if Result = D7Z_DATA_ERROR then
            S^.mode := 13
          else if Result <> D7Z_STREAM_END then
            Exit
          else
          begin
            Result := D7Z_OK;
            S^.was := S^.check;
            blocks_reset(S^, Strm);
            S^.mode := 8;
          end;
        end;
      12:
        begin
          Result := D7Z_STREAM_END;
          Exit;
        end;
    else
      Result := D7Z_DATA_ERROR;
      Exit;
    end;
  end;
end;

initialization
  BuildFixed;
end.
