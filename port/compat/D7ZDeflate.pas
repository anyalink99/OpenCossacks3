unit D7ZDeflate;
{$I oc3.inc}
{$R-}{$Q-}

{ Compat: the deflate of zlib 1.0.4 as it is linked into the original game exe (0x497D28..0x49DB77), translated from
  its machine code, so that the port writes the same bytes. FPC's paszlib (zlib 1.1.2) finds the same matches but
  ends its blocks elsewhere:
  - _tr_tally (0x49D01C) stops a block early when it already compresses well: at every 4096th symbol, on the levels
    above 2 (the game writes its archives with the default level, 6);
  - deflate_stored (0x498F80, level 0) writes blocks of up to 65535 bytes.
  Only what the game reaches is here: deflateInit (window 15 bits, memory level 8, default strategy, zlib header)
  and deflate with Z_NO_FLUSH and Z_FINISH. Reading is in D7ZInflate.
  Compared with the original's machine code by `build.py --diff` (ZLib write). }

interface

const
  D7Z_NO_FLUSH = 0;
  D7Z_FINISH = 4;
  D7Z_OK = 0;
  D7Z_STREAM_END = 1;
  D7Z_STREAM_ERROR = -2;
  D7Z_DATA_ERROR = -3;
  D7Z_BUF_ERROR = -5;

type
  PDeflateState = ^TDeflateState;

  TD7ZStream = record
    next_in: PByte;
    avail_in: Integer;
    total_in: Integer;
    next_out: PByte;
    avail_out: Integer;
    total_out: Integer;
    state: PDeflateState;
    adler: LongWord;
  end;

  { a node of a Huffman tree: Freq / Code and Dad / Len }
  TCtData = packed record
    fc: Word;
    dl: Word;
  end;
  PCtData = ^TCtData;
  TCtArray = array[0..65535 div 4] of TCtData;
  PCtArray = ^TCtArray;
  PIntArray = ^TIntArray;
  TIntArray = array[0..65535 div 4] of Integer;
  TWordArr = array[0..65535] of Word;
  PWordArr = ^TWordArr;

  TStaticTreeDesc = record
    static_tree: PCtArray;
    extra_bits: PIntArray;
    extra_base: Integer;
    elems: Integer;
    max_length: Integer;
  end;
  PStaticTreeDesc = ^TStaticTreeDesc;

  TTreeDesc = record
    dyn_tree: PCtArray;
    max_code: Integer;
    stat_desc: PStaticTreeDesc;
  end;

  TDeflateState = record                       { offsets of the original's (packed) record }
    status: Integer;                           { 0004 }
    pending_buf: PByte;                        { 0008 }
    pending_out: PByte;                        { 000C }
    pending: Integer;                          { 0010 }
    noheader: Integer;                         { 0014: -1 when the trailer is written }
    last_flush: Integer;                       { 001A }
    window: PByte;                             { 002A }
    prev: PWordArr;                            { 0032 }
    head: PWordArr;                            { 0036 }
    ins_h: LongWord;                           { 003A }
    block_start: Integer;                      { 004E }
    match_length: LongWord;                    { 0052 }
    prev_match: LongWord;                      { 0056 }
    match_available: Boolean;                  { 005A }
    strstart: LongWord;                        { 005E }
    match_start: LongWord;                     { 0062 }
    lookahead: LongWord;                       { 0066 }
    prev_length: LongWord;                     { 006A }
    max_chain_length: LongWord;                { 006E }
    max_lazy_match: LongWord;                  { 0072 }
    level: Integer;                            { 0076 }
    good_match: LongWord;                      { 007E }
    nice_match: Integer;                       { 0082 }
    dyn_ltree: array[0..572] of TCtData;       { 0086 }
    dyn_dtree: array[0..60] of TCtData;        { 097A }
    bl_tree: array[0..38] of TCtData;          { 0A6E }
    l_desc, d_desc, bl_desc: TTreeDesc;        { 0B0A }
    bl_count: array[0..15] of Word;            { 0B2E }
    heap: array[0..572] of Integer;            { 0B4E }
    heap_len: Integer;                         { 1442 }
    heap_max: Integer;                         { 1446 }
    depth: array[0..572] of Byte;              { 144A }
    l_buf: PByte;                              { 1687 }
    last_lit: LongWord;                        { 168F }
    d_buf: PWordArr;                           { 1693 }
    opt_len: LongWord;                         { 1697 }
    static_len: LongWord;                      { 169B }
    matches: LongWord;                         { 16A3 }
    bi_buf: Word;                              { 16AB }
    bi_valid: Integer;                         { 16AD }
  end;

function D7DeflateInit(var Strm: TD7ZStream; Level: Integer): Integer;   { 0x497D28; -1 = the default level }
function D7Deflate(var Strm: TD7ZStream; Flush: Integer): Integer;       { 0x4984AC }
function D7DeflateEnd(var Strm: TD7ZStream): Integer;                    { 0x49882C }
function D7Adler32(Adler: LongWord; Buf: PByte; Len: Integer): LongWord; { 0x49DB78 }

implementation

const
  INIT_STATE = 42;
  BUSY_STATE = 113;
  FINISH_STATE = 666;

  W_BITS = 15;
  W_SIZE = 1 shl W_BITS;
  W_MASK = W_SIZE - 1;
  WINDOW_SIZE = 2 * W_SIZE;
  HASH_SIZE = 1 shl 15;
  HASH_MASK = HASH_SIZE - 1;
  HASH_SHIFT = 5;
  LIT_BUFSIZE = 1 shl 14;
  MIN_MATCH = 3;
  MAX_MATCH = 258;
  MIN_LOOKAHEAD = MAX_MATCH + MIN_MATCH + 1;
  MAX_DIST = W_SIZE - MIN_LOOKAHEAD;
  TOO_FAR = 4096;

  { what a deflate_* routine reports }
  need_more = 0;
  finish_started = 2;
  finish_done = 3;

  MAX_BITS = 15;
  LENGTH_CODES = 29;
  LITERALS = 256;
  L_CODES = LITERALS + 1 + LENGTH_CODES;
  D_CODES = 30;
  BL_CODES = 19;
  HEAP_SIZE = 2 * L_CODES + 1;
  END_BLOCK = 256;
  REP_3_6 = 16;
  REPZ_3_10 = 17;
  REPZ_11_138 = 18;
  Buf_size = 16;

type
  TConfig = record
    good, lazy, nice, chain: Word;
    func: Byte;  { 0 stored, 1 fast, 2 slow }
  end;

const
  { 0x8F3FC5 }
  configuration_table: array[0..9] of TConfig = (
    (good: 0; lazy: 0; nice: 0; chain: 0; func: 0),
    (good: 4; lazy: 4; nice: 8; chain: 4; func: 1),
    (good: 4; lazy: 5; nice: 16; chain: 8; func: 1),
    (good: 4; lazy: 6; nice: 32; chain: 32; func: 1),
    (good: 4; lazy: 4; nice: 16; chain: 16; func: 2),
    (good: 8; lazy: 16; nice: 32; chain: 32; func: 2),
    (good: 8; lazy: 16; nice: 128; chain: 128; func: 2),
    (good: 8; lazy: 32; nice: 128; chain: 256; func: 2),
    (good: 32; lazy: 128; nice: 258; chain: 1024; func: 2),
    (good: 32; lazy: 258; nice: 258; chain: 4096; func: 2));

  { 0x8F4368, 0x8F43DC, 0x8F4454, 0x8F44A0 }
  extra_lbits: array[0..LENGTH_CODES - 1] of Integer =
    (0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0);
  extra_dbits: array[0..D_CODES - 1] of Integer =
    (0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13);
  extra_blbits: array[0..BL_CODES - 1] of Integer = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3, 7);
  bl_order: array[0..BL_CODES - 1] of Byte = (16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15);

var
  static_ltree: array[0..L_CODES + 1] of TCtData;   { 0x90119C }
  static_dtree: array[0..D_CODES - 1] of TCtData;   { 0x90161C }
  dist_code: array[0..511] of Byte;                 { 0x901694 }
  length_code: array[0..255] of Byte;               { 0x901894 }
  base_length: array[0..LENGTH_CODES - 1] of Integer;
  base_dist: array[0..D_CODES - 1] of Integer;
  static_l_desc: TStaticTreeDesc;                   { 0x8F44B3 }
  static_d_desc: TStaticTreeDesc;
  static_bl_desc: TStaticTreeDesc;

{ ---- Huffman trees and the bit output ---- }

{ 0x49D948 }
function bi_reverse(Code: LongWord; Len: Integer): Word;
var
  Res: LongWord;
begin
  Res := 0;
  repeat
    Res := Res or (Code and 1);
    Code := Code shr 1;
    Res := Res shl 1;
    Dec(Len);
  until Len <= 0;
  Result := Word(Res shr 1);
end;

{ 0x49B4C4 }
procedure gen_codes(Tree: PCtArray; max_code: Integer; const bl_count: array of Word);
var
  next_code: array[0..MAX_BITS] of Word;
  Code: Word;
  Bits, N, Len: Integer;
begin
  Code := 0;
  for Bits := 1 to MAX_BITS do
  begin
    Code := Word((Code + bl_count[Bits - 1]) shl 1);
    next_code[Bits] := Code;
  end;
  for N := 0 to max_code do
  begin
    Len := Tree^[N].dl;
    if Len = 0 then
      Continue;
    Tree^[N].fc := bi_reverse(next_code[Len], Len);
    Inc(next_code[Len]);
  end;
end;

{ 0x49AB98; the original runs it at the first deflate, the port at the start of the unit }
procedure tr_static_init;
var
  N, Bits, Len, Code, Dist: Integer;
  bl_count: array[0..MAX_BITS] of Word;
begin
  Len := 0;
  for Code := 0 to LENGTH_CODES - 2 do
  begin
    base_length[Code] := Len;
    for N := 0 to (1 shl extra_lbits[Code]) - 1 do
    begin
      length_code[Len] := Code;
      Inc(Len);
    end;
  end;
  length_code[Len - 1] := LENGTH_CODES - 1;
  Dist := 0;
  for Code := 0 to 15 do
  begin
    base_dist[Code] := Dist;
    for N := 0 to (1 shl extra_dbits[Code]) - 1 do
    begin
      dist_code[Dist] := Code;
      Inc(Dist);
    end;
  end;
  Dist := Dist shr 7;
  for Code := 16 to D_CODES - 1 do
  begin
    base_dist[Code] := Dist shl 7;
    for N := 0 to (1 shl (extra_dbits[Code] - 7)) - 1 do
    begin
      dist_code[256 + Dist] := Code;
      Inc(Dist);
    end;
  end;
  for Bits := 0 to MAX_BITS do
    bl_count[Bits] := 0;
  for N := 0 to L_CODES + 1 do
  begin
    case N of
      0..143, 280..287: Bits := 8;
      144..255: Bits := 9;
    else
      Bits := 7;
    end;
    static_ltree[N].dl := Bits;
    Inc(bl_count[Bits]);
  end;
  gen_codes(@static_ltree, L_CODES + 1, bl_count);
  for N := 0 to D_CODES - 1 do
  begin
    static_dtree[N].dl := 5;
    static_dtree[N].fc := bi_reverse(N, 5);
  end;
  static_l_desc.static_tree := @static_ltree;
  static_l_desc.extra_bits := @extra_lbits;
  static_l_desc.extra_base := LITERALS + 1;
  static_l_desc.elems := L_CODES;
  static_l_desc.max_length := MAX_BITS;
  static_d_desc.static_tree := @static_dtree;
  static_d_desc.extra_bits := @extra_dbits;
  static_d_desc.extra_base := 0;
  static_d_desc.elems := D_CODES;
  static_d_desc.max_length := MAX_BITS;
  static_bl_desc.static_tree := nil;
  static_bl_desc.extra_bits := @extra_blbits;
  static_bl_desc.extra_base := 0;
  static_bl_desc.elems := BL_CODES;
  static_bl_desc.max_length := 7;
end;

{ 0x49AF3C }
procedure init_block(var S: TDeflateState);
var
  N: Integer;
begin
  for N := 0 to L_CODES - 1 do
    S.dyn_ltree[N].fc := 0;
  for N := 0 to D_CODES - 1 do
    S.dyn_dtree[N].fc := 0;
  for N := 0 to BL_CODES - 1 do
    S.bl_tree[N].fc := 0;
  S.dyn_ltree[END_BLOCK].fc := 1;
  S.static_len := 0;
  S.opt_len := 0;
  S.matches := 0;
  S.last_lit := 0;
end;

{ 0x49AE9C }
procedure tr_init(var S: TDeflateState);
begin
  S.l_desc.dyn_tree := @S.dyn_ltree;
  S.l_desc.stat_desc := @static_l_desc;
  S.d_desc.dyn_tree := @S.dyn_dtree;
  S.d_desc.stat_desc := @static_d_desc;
  S.bl_desc.dyn_tree := @S.bl_tree;
  S.bl_desc.stat_desc := @static_bl_desc;
  S.bi_buf := 0;
  S.bi_valid := 0;
  init_block(S);
end;

procedure put_byte(var S: TDeflateState; B: Byte); inline;
begin
  S.pending_buf[S.pending] := B;
  Inc(S.pending);
end;

procedure put_short(var S: TDeflateState; W: Word); inline;
begin
  put_byte(S, Byte(W));
  put_byte(S, Byte(W shr 8));
end;

{ inlined everywhere in the original (e.g. 0x49C7D7) }
procedure send_bits(var S: TDeflateState; Value, Len: Integer);
begin
  S.bi_buf := S.bi_buf or Word(LongWord(Value) shl S.bi_valid);
  if S.bi_valid > Buf_size - Len then
  begin
    put_short(S, S.bi_buf);
    S.bi_buf := Word(Value) shr (Buf_size - S.bi_valid);
    Inc(S.bi_valid, Len - Buf_size);
  end
  else
    Inc(S.bi_valid, Len);
end;

{ 0x49DA24 }
procedure bi_windup(var S: TDeflateState);
begin
  if S.bi_valid > 8 then
    put_short(S, S.bi_buf)
  else if S.bi_valid > 0 then
    put_byte(S, Byte(S.bi_buf));
  S.bi_buf := 0;
  S.bi_valid := 0;
end;

{ 0x49B004 }
procedure pqdownheap(var S: TDeflateState; Tree: PCtArray; K: Integer);

  function Smaller(N, M: Integer): Boolean; inline;
  begin
    Result := (Tree^[N].fc < Tree^[M].fc) or ((Tree^[N].fc = Tree^[M].fc) and (S.depth[N] <= S.depth[M]));
  end;

var
  V, J: Integer;
begin
  V := S.heap[K];
  J := K shl 1;
  while J <= S.heap_len do
  begin
    if (J < S.heap_len) and Smaller(S.heap[J + 1], S.heap[J]) then
      Inc(J);
    if Smaller(V, S.heap[J]) then
      Break;
    S.heap[K] := S.heap[J];
    K := J;
    J := J shl 1;
  end;
  S.heap[K] := V;
end;

{ 0x49B1AC }
procedure gen_bitlen(var S: TDeflateState; var Desc: TTreeDesc);
var
  Tree, STree: PCtArray;
  H, N, M, Bits, XBits, Overflow, max_length: Integer;
  F: Word;
begin
  Tree := Desc.dyn_tree;
  STree := Desc.stat_desc^.static_tree;
  max_length := Desc.stat_desc^.max_length;
  Overflow := 0;
  for Bits := 0 to MAX_BITS do
    S.bl_count[Bits] := 0;
  Tree^[S.heap[S.heap_max]].dl := 0;
  H := S.heap_max + 1;
  while H < HEAP_SIZE do
  begin
    N := S.heap[H];
    Bits := Tree^[Tree^[N].dl].dl + 1;
    if Bits > max_length then
    begin
      Bits := max_length;
      Inc(Overflow);
    end;
    Tree^[N].dl := Bits;
    if N <= Desc.max_code then
    begin
      Inc(S.bl_count[Bits]);
      XBits := 0;
      if N >= Desc.stat_desc^.extra_base then
        XBits := Desc.stat_desc^.extra_bits^[N - Desc.stat_desc^.extra_base];
      F := Tree^[N].fc;
      Inc(S.opt_len, LongWord(F) * LongWord(Bits + XBits));
      if STree <> nil then
        Inc(S.static_len, LongWord(F) * LongWord(STree^[N].dl + XBits));
    end;
    Inc(H);
  end;
  if Overflow = 0 then
    Exit;
  repeat
    Bits := max_length - 1;
    while S.bl_count[Bits] = 0 do
      Dec(Bits);
    Dec(S.bl_count[Bits]);
    Inc(S.bl_count[Bits + 1], 2);
    Dec(S.bl_count[max_length]);
    Dec(Overflow, 2);
  until Overflow <= 0;
  Bits := max_length;
  while Bits <> 0 do
  begin
    N := S.bl_count[Bits];
    while N <> 0 do
    begin
      Dec(H);
      M := S.heap[H];
      if M > Desc.max_code then
        Continue;
      if Tree^[M].dl <> Bits then
      begin
        Inc(S.opt_len, LongWord((Bits - Tree^[M].dl) * Integer(Tree^[M].fc)));
        Tree^[M].dl := Bits;
      end;
      Dec(N);
    end;
    Dec(Bits);
  end;
end;

{ 0x49B588 }
procedure build_tree(var S: TDeflateState; var Desc: TTreeDesc);
var
  Tree, STree: PCtArray;
  N, M, Node, max_code, elems: Integer;
begin
  Tree := Desc.dyn_tree;
  STree := Desc.stat_desc^.static_tree;
  elems := Desc.stat_desc^.elems;
  max_code := -1;
  S.heap_len := 0;
  S.heap_max := HEAP_SIZE;
  for N := 0 to elems - 1 do
    if Tree^[N].fc <> 0 then
    begin
      max_code := N;
      Inc(S.heap_len);
      S.heap[S.heap_len] := N;
      S.depth[N] := 0;
    end
    else
      Tree^[N].dl := 0;
  { at least two codes }
  while S.heap_len < 2 do
  begin
    if max_code < 2 then
    begin
      Inc(max_code);
      Node := max_code;
    end
    else
      Node := 0;
    Inc(S.heap_len);
    S.heap[S.heap_len] := Node;
    Tree^[Node].fc := 1;
    S.depth[Node] := 0;
    Dec(S.opt_len);
    if STree <> nil then
      Dec(S.static_len, STree^[Node].dl);
  end;
  Desc.max_code := max_code;
  for N := S.heap_len div 2 downto 1 do
    pqdownheap(S, Tree, N);
  Node := elems;
  repeat
    N := S.heap[1];
    S.heap[1] := S.heap[S.heap_len];
    Dec(S.heap_len);
    pqdownheap(S, Tree, 1);
    M := S.heap[1];
    Dec(S.heap_max);
    S.heap[S.heap_max] := N;
    Dec(S.heap_max);
    S.heap[S.heap_max] := M;
    Tree^[Node].fc := Word(Tree^[N].fc + Tree^[M].fc);
    if S.depth[N] > S.depth[M] then
      S.depth[Node] := Byte(S.depth[N] + 1)
    else
      S.depth[Node] := Byte(S.depth[M] + 1);
    Tree^[N].dl := Node;
    Tree^[M].dl := Node;
    S.heap[1] := Node;
    Inc(Node);
    pqdownheap(S, Tree, 1);
  until S.heap_len < 2;
  Dec(S.heap_max);
  S.heap[S.heap_max] := S.heap[1];
  gen_bitlen(S, Desc);
  gen_codes(Tree, max_code, S.bl_count);
end;

{ the run limits of scan_tree / send_tree after a code; Same: the next code equals it }
procedure RunLimits(NextLen: Integer; Same: Boolean; out max_count, min_count: Integer); inline;
begin
  if NextLen = 0 then
  begin
    max_count := 138;
    min_count := 3;
  end
  else if Same then
  begin
    max_count := 6;
    min_count := 3;
  end
  else
  begin
    max_count := 7;
    min_count := 4;
  end;
end;

{ 0x49B8B4 }
procedure scan_tree(var S: TDeflateState; Tree: PCtArray; max_code: Integer);
var
  N, PrevLen, CurLen, NextLen, Count, max_count, min_count: Integer;
begin
  PrevLen := -1;
  NextLen := Tree^[0].dl;
  Count := 0;
  RunLimits(NextLen, False, max_count, min_count);
  Tree^[max_code + 1].dl := $FFFF;
  for N := 0 to max_code do
  begin
    CurLen := NextLen;
    NextLen := Tree^[N + 1].dl;
    Inc(Count);
    if (Count < max_count) and (CurLen = NextLen) then
      Continue;
    if Count < min_count then
      Inc(S.bl_tree[CurLen].fc, Count)
    else if CurLen <> 0 then
    begin
      if CurLen <> PrevLen then
        Inc(S.bl_tree[CurLen].fc);
      Inc(S.bl_tree[REP_3_6].fc);
    end
    else if Count <= 10 then
      Inc(S.bl_tree[REPZ_3_10].fc)
    else
      Inc(S.bl_tree[REPZ_11_138].fc);
    Count := 0;
    PrevLen := CurLen;
    RunLimits(NextLen, CurLen = NextLen, max_count, min_count);
  end;
end;

{ 0x49BA38 }
procedure send_tree(var S: TDeflateState; Tree: PCtArray; max_code: Integer);

  procedure SendCode(C: Integer); inline;
  begin
    send_bits(S, S.bl_tree[C].fc, S.bl_tree[C].dl);
  end;

var
  N, PrevLen, CurLen, NextLen, Count, max_count, min_count: Integer;
begin
  PrevLen := -1;
  NextLen := Tree^[0].dl;
  Count := 0;
  RunLimits(NextLen, False, max_count, min_count);
  for N := 0 to max_code do
  begin
    CurLen := NextLen;
    NextLen := Tree^[N + 1].dl;
    Inc(Count);
    if (Count < max_count) and (CurLen = NextLen) then
      Continue;
    if Count < min_count then
      repeat
        SendCode(CurLen);
        Dec(Count);
      until Count = 0
    else if CurLen <> 0 then
    begin
      if CurLen <> PrevLen then
      begin
        SendCode(CurLen);
        Dec(Count);
      end;
      SendCode(REP_3_6);
      send_bits(S, Count - 3, 2);
    end
    else if Count <= 10 then
    begin
      SendCode(REPZ_3_10);
      send_bits(S, Count - 3, 3);
    end
    else
    begin
      SendCode(REPZ_11_138);
      send_bits(S, Count - 11, 7);
    end;
    Count := 0;
    PrevLen := CurLen;
    RunLimits(NextLen, CurLen = NextLen, max_count, min_count);
  end;
end;

{ 0x49C32C }
function build_bl_tree(var S: TDeflateState): Integer;
begin
  scan_tree(S, @S.dyn_ltree, S.l_desc.max_code);
  scan_tree(S, @S.dyn_dtree, S.d_desc.max_code);
  build_tree(S, S.bl_desc);
  Result := BL_CODES - 1;
  while Result >= 3 do
  begin
    if S.bl_tree[bl_order[Result]].dl <> 0 then
      Break;
    Dec(Result);
  end;
  Inc(S.opt_len, 3 * (Result + 1) + 5 + 5 + 4);
end;

{ 0x49C3C8 }
procedure send_all_trees(var S: TDeflateState; LCodes, DCodes, BLCodes: Integer);
var
  Rank: Integer;
begin
  send_bits(S, LCodes - 257, 5);
  send_bits(S, DCodes - 1, 5);
  send_bits(S, BLCodes - 4, 4);
  for Rank := 0 to BLCodes - 1 do
    send_bits(S, S.bl_tree[bl_order[Rank]].dl, 3);
  send_tree(S, @S.dyn_ltree, LCodes - 1);
  send_tree(S, @S.dyn_dtree, DCodes - 1);
end;

{ 0x49C7C8 with copy_block 0x49DAB4 }
procedure tr_stored_block(var S: TDeflateState; Buf: PByte; stored_len: LongWord; Eof: Boolean);
begin
  send_bits(S, Ord(Eof), 3);
  bi_windup(S);
  put_short(S, Word(stored_len));
  put_short(S, Word(not stored_len));
  if stored_len > 0 then
    Move(Buf^, S.pending_buf[S.pending], stored_len);
  Inc(S.pending, stored_len);
end;

function d_code(Dist: LongWord): Integer; inline;
begin
  if Dist < 256 then
    Result := dist_code[Dist]
  else
    Result := dist_code[256 + (Dist shr 7)];
end;

{ 0x49D1A4 }
procedure compress_block(var S: TDeflateState; LTree, DTree: PCtArray);
var
  Dist, LX: LongWord;
  LC, Code, Extra: Integer;
begin
  LX := 0;
  while LX < S.last_lit do
  begin
    Dist := S.d_buf^[LX];
    LC := S.l_buf[LX];
    Inc(LX);
    if Dist = 0 then
      send_bits(S, LTree^[LC].fc, LTree^[LC].dl)
    else
    begin
      Code := length_code[LC];
      send_bits(S, LTree^[Code + LITERALS + 1].fc, LTree^[Code + LITERALS + 1].dl);
      Extra := extra_lbits[Code];
      if Extra <> 0 then
        send_bits(S, LC - base_length[Code], Extra);
      Dec(Dist);
      Code := d_code(Dist);
      send_bits(S, DTree^[Code].fc, DTree^[Code].dl);
      Extra := extra_dbits[Code];
      if Extra <> 0 then
        send_bits(S, Integer(Dist) - base_dist[Code], Extra);
    end;
  end;
  send_bits(S, LTree^[END_BLOCK].fc, LTree^[END_BLOCK].dl);
end;

{ 0x49CCDC }
procedure tr_flush_block(var S: TDeflateState; Buf: PByte; stored_len: LongWord; Eof: Boolean);
var
  opt_lenb, static_lenb: LongWord;
  max_blindex: Integer;
begin
  max_blindex := 0;
  if S.level > 0 then
  begin
    build_tree(S, S.l_desc);
    build_tree(S, S.d_desc);
    max_blindex := build_bl_tree(S);
    opt_lenb := (S.opt_len + 3 + 7) shr 3;
    static_lenb := (S.static_len + 3 + 7) shr 3;
    if static_lenb <= opt_lenb then
      opt_lenb := static_lenb;
  end
  else
  begin
    static_lenb := stored_len + 5;
    opt_lenb := static_lenb;
  end;
  if (stored_len + 4 <= opt_lenb) and (Buf <> nil) then
    tr_stored_block(S, Buf, stored_len, Eof)
  else if static_lenb = opt_lenb then
  begin
    send_bits(S, (1 shl 1) + Ord(Eof), 3);
    compress_block(S, @static_ltree, @static_dtree);
  end
  else
  begin
    send_bits(S, (2 shl 1) + Ord(Eof), 3);
    send_all_trees(S, S.l_desc.max_code + 1, S.d_desc.max_code + 1, max_blindex + 1);
    compress_block(S, @S.dyn_ltree, @S.dyn_dtree);
  end;
  init_block(S);
  if Eof then
    bi_windup(S);
end;

{ 0x49D01C; True: the block must be flushed now }
function tr_tally(var S: TDeflateState; Dist, LC: LongWord): Boolean;
var
  out_length, in_length: LongWord;
  DCode: Integer;
begin
  S.d_buf^[S.last_lit] := Word(Dist);
  S.l_buf[S.last_lit] := Byte(LC);
  Inc(S.last_lit);
  if Dist = 0 then
    Inc(S.dyn_ltree[LC].fc)
  else
  begin
    Inc(S.matches);
    Dec(Dist);
    Inc(S.dyn_ltree[length_code[LC] + LITERALS + 1].fc);
    Inc(S.dyn_dtree[d_code(Dist)].fc);
  end;
  { is it worth to stop the block here? (paszlib has this switched off) }
  if (S.level > 2) and (S.last_lit and $FFF = 0) then
  begin
    out_length := S.last_lit * 8;
    in_length := S.strstart - LongWord(S.block_start);
    for DCode := 0 to D_CODES - 1 do
      Inc(out_length, LongWord(S.dyn_dtree[DCode].fc) * LongWord(5 + extra_dbits[DCode]));
    out_length := out_length shr 3;
    if (S.matches < S.last_lit shr 1) and (out_length < in_length shr 1) then
    begin
      Result := True;
      Exit;
    end;
  end;
  Result := S.last_lit = LIT_BUFSIZE - 1;
end;

{ ---- the matches ---- }

function D7Adler32(Adler: LongWord; Buf: PByte; Len: Integer): LongWord;
var
  S1, S2: LongWord;
  K: Integer;
begin
  S1 := Adler and $FFFF;
  S2 := Adler shr 16;
  while Len > 0 do
  begin
    K := Len;
    if K > 5552 then
      K := 5552;
    Dec(Len, K);
    while K > 0 do
    begin
      Inc(S1, Buf^);
      Inc(S2, S1);
      Inc(Buf);
      Dec(K);
    end;
    S1 := S1 mod 65521;
    S2 := S2 mod 65521;
  end;
  Result := (S2 shl 16) or S1;
end;

{ 0x4983F8 }
procedure flush_pending(var Strm: TD7ZStream);
var
  Len: Integer;
  S: PDeflateState;
begin
  S := Strm.state;
  Len := S^.pending;
  if Len > Strm.avail_out then
    Len := Strm.avail_out;
  if Len = 0 then
    Exit;
  Move(S^.pending_out^, Strm.next_out^, Len);
  Inc(Strm.next_out, Len);
  Inc(S^.pending_out, Len);
  Inc(Strm.total_out, Len);
  Dec(Strm.avail_out, Len);
  Dec(S^.pending, Len);
  if S^.pending = 0 then
    S^.pending_out := S^.pending_buf;
end;

{ 0x498950 }
function read_buf(var Strm: TD7ZStream; Buf: PByte; Size: LongWord): LongWord;
begin
  Result := Strm.avail_in;
  if Result > Size then
    Result := Size;
  if Result = 0 then
    Exit;
  Dec(Strm.avail_in, Result);
  if Strm.state^.noheader = 0 then
    Strm.adler := D7Adler32(Strm.adler, Strm.next_in, Result);
  Move(Strm.next_in^, Buf^, Result);
  Inc(Strm.next_in, Result);
  Inc(Strm.total_in, Result);
end;

procedure SlideTable(T: PWordArr; Count: Integer);
var
  N: Integer;
begin
  for N := 0 to Count - 1 do
    if T^[N] >= W_SIZE then
      T^[N] := T^[N] - W_SIZE
    else
      T^[N] := 0;
end;

{ 0x498D7C }
procedure fill_window(var Strm: TD7ZStream; var S: TDeflateState);
var
  More: LongWord;
begin
  repeat
    More := WINDOW_SIZE - S.lookahead - S.strstart;
    if S.strstart >= W_SIZE + MAX_DIST then
    begin
      Move(S.window[W_SIZE], S.window^, W_SIZE);
      Dec(S.match_start, W_SIZE);
      Dec(S.strstart, W_SIZE);
      Dec(S.block_start, W_SIZE);
      SlideTable(S.head, HASH_SIZE);
      SlideTable(S.prev, W_SIZE);
      Inc(More, W_SIZE);
    end;
    if Strm.avail_in = 0 then
      Exit;
    Inc(S.lookahead, read_buf(Strm, S.window + S.strstart + S.lookahead, More));
    if S.lookahead >= MIN_MATCH then
    begin
      S.ins_h := S.window[S.strstart];
      S.ins_h := ((S.ins_h shl HASH_SHIFT) xor S.window[S.strstart + 1]) and HASH_MASK;
    end;
  until (S.lookahead >= MIN_LOOKAHEAD) or (Strm.avail_in = 0);
end;

{ INSERT_STRING of zlib; the head of the hash chain before }
function insert_string(var S: TDeflateState): LongWord; inline;
begin
  S.ins_h := ((S.ins_h shl HASH_SHIFT) xor S.window[S.strstart + (MIN_MATCH - 1)]) and HASH_MASK;
  Result := S.head^[S.ins_h];
  S.prev^[S.strstart and W_MASK] := Word(Result);
  S.head^[S.ins_h] := Word(S.strstart);
end;

{ 0x498AC8 }
function longest_match(var S: TDeflateState; cur_match: LongWord): LongWord;
var
  Chain, Limit: LongWord;
  Scan, Match: PByte;
  best_len, nice_match, Len: Integer;
  scan_end1, scan_end: Byte;
begin
  Chain := S.max_chain_length;
  Scan := S.window + S.strstart;
  best_len := S.prev_length;
  nice_match := S.nice_match;
  if S.strstart > MAX_DIST then
    Limit := S.strstart - MAX_DIST
  else
    Limit := 0;
  scan_end1 := Scan[best_len - 1];
  scan_end := Scan[best_len];
  if S.prev_length >= S.good_match then
    Chain := Chain shr 2;
  if LongWord(nice_match) > S.lookahead then
    nice_match := S.lookahead;
  repeat
    Match := S.window + cur_match;
    if (Match[best_len] = scan_end) and (Match[best_len - 1] = scan_end1) and (Match[0] = Scan[0]) and
      (Match[1] = Scan[1]) then
    begin
      Len := 2;
      repeat
        Inc(Len);
      until (Scan[Len] <> Match[Len]) or (Len >= MAX_MATCH);
      if Len > best_len then
      begin
        S.match_start := cur_match;
        best_len := Len;
        if Len >= nice_match then
          Break;
        scan_end1 := Scan[best_len - 1];
        scan_end := Scan[best_len];
      end;
    end;
    cur_match := S.prev^[cur_match and W_MASK];
    if cur_match <= Limit then
      Break;
    Dec(Chain);
  until Chain = 0;
  if LongWord(best_len) <= S.lookahead then
    Result := best_len
  else
    Result := S.lookahead;
end;

{ FLUSH_BLOCK_ONLY of zlib }
procedure flush_block_only(var Strm: TD7ZStream; var S: TDeflateState; Eof: Boolean);
var
  Buf: PByte;
begin
  if S.block_start >= 0 then
    Buf := S.window + S.block_start
  else
    Buf := nil;
  tr_flush_block(S, Buf, LongWord(Integer(S.strstart) - S.block_start), Eof);
  S.block_start := S.strstart;
  flush_pending(Strm);
end;

{ the common end of the three deflate_* routines: the input is used up }
function finish_block(var Strm: TD7ZStream; var S: TDeflateState; Flush: Integer): Integer;
begin
  flush_block_only(Strm, S, Flush = D7Z_FINISH);
  if Flush <> D7Z_FINISH then
    Result := need_more
  else if Strm.avail_out = 0 then
    Result := finish_started
  else
    Result := finish_done;
end;

{ 0x498F80 }
function deflate_stored(var Strm: TD7ZStream; var S: TDeflateState; Flush: Integer): Integer;
begin
  while True do
  begin
    if S.lookahead <= 1 then
    begin
      fill_window(Strm, S);
      if (S.lookahead = 0) and (Flush = D7Z_NO_FLUSH) then
      begin
        Result := need_more;
        Exit;
      end;
      if S.lookahead = 0 then
        Break;
    end;
    Inc(S.strstart, S.lookahead);
    S.lookahead := 0;
    if (S.strstart = 0) or (S.strstart >= $FFFF) then
    begin
      S.lookahead := S.strstart - $FFFF;
      S.strstart := $FFFF;
    end;
    if LongWord(Integer(S.strstart) - S.block_start) >= MAX_DIST then
    begin
      flush_block_only(Strm, S, False);
      if Strm.avail_out = 0 then
      begin
        Result := need_more;
        Exit;
      end;
    end;
  end;
  Result := finish_block(Strm, S, Flush);
end;

{ 0x499104 }
function deflate_fast(var Strm: TD7ZStream; var S: TDeflateState; Flush: Integer): Integer;
var
  hash_head: LongWord;
  bflush: Boolean;
begin
  hash_head := 0;
  while True do
  begin
    if S.lookahead < MIN_LOOKAHEAD then
    begin
      fill_window(Strm, S);
      if (S.lookahead < MIN_LOOKAHEAD) and (Flush = D7Z_NO_FLUSH) then
      begin
        Result := need_more;
        Exit;
      end;
      if S.lookahead = 0 then
        Break;
    end;
    if S.lookahead >= MIN_MATCH then
      hash_head := insert_string(S);
    if (hash_head <> 0) and (S.strstart - hash_head <= MAX_DIST) then
      S.match_length := longest_match(S, hash_head);
    if S.match_length >= MIN_MATCH then
    begin
      bflush := tr_tally(S, S.strstart - S.match_start, S.match_length - MIN_MATCH);
      Dec(S.lookahead, S.match_length);
      if (S.match_length <= S.max_lazy_match) and (S.lookahead >= MIN_MATCH) then
      begin
        Dec(S.match_length);
        repeat
          Inc(S.strstart);
          hash_head := insert_string(S);
          Dec(S.match_length);
        until S.match_length = 0;
        Inc(S.strstart);
      end
      else
      begin
        Inc(S.strstart, S.match_length);
        S.match_length := 0;
        S.ins_h := S.window[S.strstart];
        S.ins_h := ((S.ins_h shl HASH_SHIFT) xor S.window[S.strstart + 1]) and HASH_MASK;
      end;
    end
    else
    begin
      bflush := tr_tally(S, 0, S.window[S.strstart]);
      Dec(S.lookahead);
      Inc(S.strstart);
    end;
    if bflush then
    begin
      flush_block_only(Strm, S, False);
      if Strm.avail_out = 0 then
      begin
        Result := need_more;
        Exit;
      end;
    end;
  end;
  Result := finish_block(Strm, S, Flush);
end;

{ 0x49945C }
function deflate_slow(var Strm: TD7ZStream; var S: TDeflateState; Flush: Integer): Integer;
var
  hash_head, max_insert: LongWord;
  bflush: Boolean;
begin
  hash_head := 0;
  while True do
  begin
    if S.lookahead < MIN_LOOKAHEAD then
    begin
      fill_window(Strm, S);
      if (S.lookahead < MIN_LOOKAHEAD) and (Flush = D7Z_NO_FLUSH) then
      begin
        Result := need_more;
        Exit;
      end;
      if S.lookahead = 0 then
        Break;
    end;
    if S.lookahead >= MIN_MATCH then
      hash_head := insert_string(S);
    S.prev_length := S.match_length;
    S.prev_match := S.match_start;
    S.match_length := MIN_MATCH - 1;
    if (hash_head <> 0) and (S.prev_length < S.max_lazy_match) and (S.strstart - hash_head <= MAX_DIST) then
    begin
      S.match_length := longest_match(S, hash_head);
      if (S.match_length = MIN_MATCH) and (S.strstart - S.match_start > TOO_FAR) then
        S.match_length := MIN_MATCH - 1;
    end;
    if (S.prev_length >= MIN_MATCH) and (S.match_length <= S.prev_length) then
    begin
      max_insert := S.strstart + S.lookahead - MIN_MATCH;
      bflush := tr_tally(S, S.strstart - 1 - S.prev_match, S.prev_length - MIN_MATCH);
      Dec(S.lookahead, S.prev_length - 1);
      Dec(S.prev_length, 2);
      repeat
        Inc(S.strstart);
        if S.strstart <= max_insert then
          hash_head := insert_string(S);
        Dec(S.prev_length);
      until S.prev_length = 0;
      S.match_available := False;
      S.match_length := MIN_MATCH - 1;
      Inc(S.strstart);
      if bflush then
      begin
        flush_block_only(Strm, S, False);
        if Strm.avail_out = 0 then
        begin
          Result := need_more;
          Exit;
        end;
      end;
    end
    else if S.match_available then
    begin
      if tr_tally(S, 0, S.window[S.strstart - 1]) then
        flush_block_only(Strm, S, False);
      Inc(S.strstart);
      Dec(S.lookahead);
      if Strm.avail_out = 0 then
      begin
        Result := need_more;
        Exit;
      end;
    end
    else
    begin
      S.match_available := True;
      Inc(S.strstart);
      Dec(S.lookahead);
    end;
  end;
  if S.match_available then
  begin
    tr_tally(S, 0, S.window[S.strstart - 1]);
    S.match_available := False;
  end;
  Result := finish_block(Strm, S, Flush);
end;

{ ---- the interface ---- }

{ 0x497D28, deflateInit2 0x497D5C, deflateReset 0x4981B8, lm_init 0x4989EC }
function D7DeflateInit(var Strm: TD7ZStream; Level: Integer): Integer;
var
  S: PDeflateState;
begin
  if Level = -1 then
    Level := 6;
  if (Level < 0) or (Level > 9) then
  begin
    Result := D7Z_STREAM_ERROR;
    Exit;
  end;
  { the original's allocator clears its blocks (AllocMem 0x40BC58) }
  S := AllocMem(SizeOf(TDeflateState));
  Strm.state := S;
  S^.window := AllocMem(WINDOW_SIZE);
  S^.prev := AllocMem(W_SIZE * 2);
  S^.head := AllocMem(HASH_SIZE * 2);
  { PORT: 16 bytes more than the original's LIT_BUFSIZE * 4: a stored block of 65535 bytes with its header
    (level 0, not used by the game) is up to 6 bytes longer than that buffer }
  S^.pending_buf := AllocMem(LIT_BUFSIZE * 4 + 16);
  S^.d_buf := PWordArr(S^.pending_buf + LIT_BUFSIZE);
  S^.l_buf := S^.pending_buf + 3 * LIT_BUFSIZE;
  S^.level := Level;
  Strm.total_in := 0;
  Strm.total_out := 0;
  Strm.adler := 1;
  S^.pending_out := S^.pending_buf;
  S^.status := INIT_STATE;
  tr_init(S^);
  S^.max_lazy_match := configuration_table[Level].lazy;
  S^.good_match := configuration_table[Level].good;
  S^.nice_match := configuration_table[Level].nice;
  S^.max_chain_length := configuration_table[Level].chain;
  S^.prev_length := MIN_MATCH - 1;
  S^.match_length := MIN_MATCH - 1;
  Result := D7Z_OK;
end;

{ 0x4983B8 }
procedure putShortMSB(var S: TDeflateState; B: LongWord);
begin
  put_byte(S, Byte(B shr 8));
  put_byte(S, Byte(B));
end;

function D7Deflate(var Strm: TD7ZStream; Flush: Integer): Integer;
var
  S: PDeflateState;
  OldFlush, BState: Integer;
  Header, LevelFlags: LongWord;
begin
  S := Strm.state;
  if (S = nil) or ((Flush <> D7Z_NO_FLUSH) and (Flush <> D7Z_FINISH)) or (Strm.next_out = nil) or
    ((Strm.next_in = nil) and (Strm.avail_in <> 0)) or
    ((S^.status = FINISH_STATE) and (Flush <> D7Z_FINISH)) then
  begin
    Result := D7Z_STREAM_ERROR;
    Exit;
  end;
  if Strm.avail_out = 0 then
  begin
    Result := D7Z_BUF_ERROR;
    Exit;
  end;
  OldFlush := S^.last_flush;
  S^.last_flush := Flush;
  if S^.status = INIT_STATE then
  begin
    Header := (8 + ((W_BITS - 8) shl 4)) shl 8;
    LevelFlags := LongWord(SarLongint(S^.level - 1, 1));   { level 0: 3, as in the original }
    if LevelFlags > 3 then
      LevelFlags := 3;
    Header := Header or (LevelFlags shl 6);
    Inc(Header, 31 - Header mod 31);
    S^.status := BUSY_STATE;
    putShortMSB(S^, Header);
    Strm.adler := 1;
  end;
  if S^.pending <> 0 then
  begin
    flush_pending(Strm);
    if Strm.avail_out = 0 then
    begin
      S^.last_flush := -1;
      Result := D7Z_OK;
      Exit;
    end;
  end
  else if (Strm.avail_in = 0) and (Flush <= OldFlush) and (Flush <> D7Z_FINISH) then
  begin
    Result := D7Z_BUF_ERROR;
    Exit;
  end;
  if (S^.status = FINISH_STATE) and (Strm.avail_in <> 0) then
  begin
    Result := D7Z_BUF_ERROR;
    Exit;
  end;
  if (Strm.avail_in <> 0) or (S^.lookahead <> 0) or ((Flush <> D7Z_NO_FLUSH) and (S^.status <> FINISH_STATE)) then
  begin
    case configuration_table[S^.level].func of
      0: BState := deflate_stored(Strm, S^, Flush);
      1: BState := deflate_fast(Strm, S^, Flush);
    else
      BState := deflate_slow(Strm, S^, Flush);
    end;
    if (BState = finish_started) or (BState = finish_done) then
      S^.status := FINISH_STATE;
    if (BState = need_more) or (BState = finish_started) then
    begin
      if Strm.avail_out = 0 then
        S^.last_flush := -1;
      Result := D7Z_OK;
      Exit;
    end;
  end;
  if Flush <> D7Z_FINISH then
  begin
    Result := D7Z_OK;
    Exit;
  end;
  if S^.noheader <> 0 then
  begin
    Result := D7Z_STREAM_END;
    Exit;
  end;
  putShortMSB(S^, Strm.adler shr 16);
  putShortMSB(S^, Strm.adler and $FFFF);
  flush_pending(Strm);
  S^.noheader := -1;
  if S^.pending <> 0 then
    Result := D7Z_OK
  else
    Result := D7Z_STREAM_END;
end;

function D7DeflateEnd(var Strm: TD7ZStream): Integer;
var
  S: PDeflateState;
begin
  S := Strm.state;
  if S = nil then
  begin
    Result := D7Z_STREAM_ERROR;
    Exit;
  end;
  if S^.status = BUSY_STATE then
    Result := D7Z_DATA_ERROR
  else
    Result := D7Z_OK;
  FreeMem(S^.pending_buf);
  FreeMem(S^.head);
  FreeMem(S^.prev);
  FreeMem(S^.window);
  FreeMem(S);
  Strm.state := nil;
end;

initialization
  tr_static_init;
end.
