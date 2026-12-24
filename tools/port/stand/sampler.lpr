program sampler;
{ Reads the units of one running copy of the game from its memory, again and again, and writes them to a file. Nothing
  is written into the game and it is never stopped, so what is measured does not change. One process per copy.

    sampler <pid> <layout file> <output file> <stop file>

  The layout file (name=number per line, made by layout.py) holds the places of the fields in this exe, the first
  unique id that is not a part of the map, and the times: fast = ms between two looks, full = every how many looks all
  units are written. All copies look at the same moments (whole multiples of fast on the clock of the computer).
  Output: a row of blocks, read by matchdata.py.
    'T' each look: time, how long it took, game time, frames since the last look, their sum and maximum, next unique id,
        bytes of the replay list by sender, and the events (a new unit, a death, a removal, an order, a walk, a jump)
    'F' a full look: every unit }
{$mode delphi}{$O+}{$MINFPCONSTPREC 64}   { without it X / 1e7 is worked out in Single: a clock of 128 s steps }
uses Windows, SysUtils, Classes;

type
  TRec = packed record
    Uid: Integer; X, Z: Single; Hp: Integer; Tag: Cardinal; Sto: Integer; SX, SZ: Single;
    Squad, Id: SmallInt; Pl, Cid, Flags, Order: Byte;
  end;
  TEvent = packed record
    Kind, Uid: Integer; I1, I2: Integer; X, Z: Single; Tag: Cardinal; I3: Integer;
  end;
  TKnown = record
    Obj, TObj, Pos: Cardinal;
    State: Byte;                { 0 not looked at, 1 a unit or building, 2 of no interest }
    Tries: Byte;
    Dead, Walk: Boolean;
    OType, OTrg: Integer; OX, OZ, SX, SZ, NX, NZ, PX, PZ: Single;
    PG: Double;                 { the place and the game time of the last look; 0: none }
  end;
  TSender = packed record Id, Count: Cardinal; Bytes: Int64; end;

const
  EvNew = 1; EvDead = 2; EvGone = 3; EvOrder = 4; EvWalk = 5; EvSecond = 6; EvJump = 7;
  TObjMax = 400;               { room for the record up to the second order of the list }
  TagWalk = 1 shl 4;

var
  H: THandle;
  L: TStringList;
  Known: array of TKnown;
  Table: array of Cardinal;
  Out_: TFileStream;
  Recs: array of TRec;
  Evs: array of TEvent;
  NRec, NEv: Integer;
  Senders: array[0..15] of TSender;
  NSenders, PkgSeen: Integer;
  Prj, OStart, OSize: Cardinal;
  aDms, aPrj, aRecM, aTime, aDt, aRender, aTree, aPart, aObjs, aLPtr, aLCnt, aSto, aStp, aData, aUid, aTag, aPos, aXyz,
    aSmp, aMach, aArgs, aVals, aPList, aReplay, aBuf, First: Cardinal;
  { the record TObj of the scripts: dead, built, insideofuid, squad, the orders, the size of one, its bexecute. A mod can
    have it otherwise (gamemod.py); a layout file without these names means the record as shipped }
  oDead, oBuilt, oIn, oSquad, oOrd, oNext, oExec, TObjSize: Integer;

procedure GetSystemTimePreciseAsFileTime(var T: TFileTime); stdcall; external 'kernel32.dll';
function timeBeginPeriod(P: DWORD): DWORD; stdcall; external 'winmm.dll';

function Now_: Double;
var F: TFileTime;
begin
  GetSystemTimePreciseAsFileTime(F);
  Result := (Int64(F) - Int64(116444736000000000)) / 1e7;
end;

function V(const Name: string): Cardinal;
begin
  if L.IndexOfName(Name) < 0 then begin WriteLn('no ', Name, ' in the layout'); Halt(2); end;
  Result := StrToInt64(L.Values[Name]);
end;

function VO(const Name: string; Shipped: Integer): Integer;
begin
  if L.IndexOfName(Name) < 0 then Result := Shipped else Result := StrToInt(L.Values[Name]);
end;

function Get(A: Cardinal; var B; N: PtrUInt): Boolean;
var G: PtrUInt;
begin
  G := 0;
  Result := (A > $FFFF) and ReadProcessMemory(H, Pointer(PtrUInt(A)), @B, N, G) and (G = N);
end;

function U(A: Cardinal): Cardinal;
begin
  if not Get(A, Result, 4) then Result := 0;
end;

function D(A: Cardinal): Double;
begin
  if not Get(A, Result, 8) then Result := 0;
end;

procedure Ev(AKind, AUid, A1, A2: Integer; AX, AZ: Single; ATag: Cardinal; A3: Integer);
var E: ^TEvent;
begin
  if NEv = Length(Evs) then SetLength(Evs, 2 * NEv + 256);
  E := @Evs[NEv]; Inc(NEv);
  E.Kind := AKind; E.Uid := AUid; E.I1 := A1; E.I2 := A2; E.X := AX; E.Z := AZ; E.Tag := ATag; E.I3 := A3;
end;

procedure Look(Full: Boolean; Quiet: Boolean; Gt: Double);
var
  N, I, K: Integer;
  Lst, Obj, Part: Cardinal;
  W: array[0..1023] of Byte;
  T: array[0..TObjMax - 1] of Byte;
  P: array[0..2] of Single;
  R: ^TRec;
  function WU(Off: Cardinal): Cardinal; begin Result := PCardinal(@W[Off - OStart])^; end;
  function WS(Off: Cardinal): Single; begin Result := PSingle(@W[Off - OStart])^; end;
  function TI(Off: Integer): Integer; begin Result := PInteger(@T[Off])^; end;
  function TS(Off: Integer): Single; begin Result := PSingle(@T[Off])^; end;
begin
  NRec := 0; NEv := 0;
  Part := U(U(U(Prj + aRender) + aTree) + aPart);
  Lst := U(Part + aObjs);
  N := Integer(U(Lst + aLCnt));
  if (N <= 0) or (N > 4000000) then begin SetLength(Table, 0); Exit; end;
  SetLength(Table, N);
  if not Get(U(Lst + aLPtr), Table[0], 4 * PtrUInt(N)) then begin SetLength(Table, 0); Exit; end;
  if Length(Known) < N then begin
    K := Length(Known);
    SetLength(Known, N + 4096);
    FillChar(Known[K], (Length(Known) - K) * SizeOf(TKnown), 0);
  end;
  if Length(Recs) < N then SetLength(Recs, N + 4096);
  for I := First to N - 1 do begin
    Obj := Table[I];
    if Known[I].State = 2 then Continue;
    if (Obj = 0) or ((Known[I].Obj <> 0) and (Known[I].Obj <> Obj)) then begin
      if (Known[I].State = 1) and (Known[I].Obj <> 0) then Ev(EvGone, I, Ord(Known[I].Dead), 0, 0, 0, 0, 0);
      if (Obj = 0) and (Known[I].State = 1) then Known[I].State := 2;
      Known[I].Obj := 0; Known[I].TObj := 0;
      if Obj = 0 then Continue;
    end;
    if not Get(Obj + OStart, W[0], OSize) then Continue;
    if WU(aUid) <> Cardinal(I) then Continue;
    if Known[I].TObj = 0 then begin
      Known[I].Obj := Obj;
      Known[I].TObj := U(U(U(U(U(U(WU(aData) + aSmp) + aMach) + aArgs) + aVals) + aPList));
      Known[I].Pos := U(Obj + aPos) + aXyz;
      if Known[I].TObj = 0 then begin
        Inc(Known[I].Tries); if Known[I].Tries > 20 then Known[I].State := 2;
        Known[I].Obj := 0;
        Continue;
      end;
    end;
    if not Get(Known[I].TObj, T[0], TObjSize) then Continue;
    if TI(0) <> 1 then begin                       { trees, stones, decoration, shots }
      Inc(Known[I].Tries);
      if (Known[I].Tries > 20) or (TI(0) in [2, 3]) then Known[I].State := 2;
      Continue;
    end;
    if not Get(Known[I].Pos, P, 12) then Continue;
    if Known[I].State = 0 then begin
      Known[I].State := 1;
      if not Quiet then Ev(EvNew, I, TI(12), TI(16) * 1000 + TI(4), P[0], P[2], 0, 0);
      Known[I].Dead := False;
      Known[I].OType := TI(oOrd); Known[I].OX := TS(oOrd + 8); Known[I].OZ := TS(oOrd + 12); Known[I].OTrg := TI(oOrd + 4);
    end;
    if (T[oDead] <> 0) and not Known[I].Dead then begin
      Known[I].Dead := True;
      Ev(EvDead, I, TI(12), TI(16) * 1000 + TI(4), P[0], P[2], WU(aTag), TI(20));
    end;
    if (TI(oOrd) <> Known[I].OType) or (TS(oOrd + 8) <> Known[I].OX) or (TS(oOrd + 12) <> Known[I].OZ) or (TI(oOrd + 4) <> Known[I].OTrg) then
    begin
      Known[I].OType := TI(oOrd); Known[I].OX := TS(oOrd + 8); Known[I].OZ := TS(oOrd + 12); Known[I].OTrg := TI(oOrd + 4);
      if T[oDead] = 0 then Ev(EvOrder, I, TI(oOrd), TI(12), TS(oOrd + 8), TS(oOrd + 12), WU(aTag), T[oOrd + oExec]);
    end;
    { more than one cell since the last look: matchdata.py tells whether the unit can run that far }
    if (Known[I].PG > 0) and (T[oDead] = 0) and (Sqr(P[0] - Known[I].PX) + Sqr(P[2] - Known[I].PZ) > 1) then
      Ev(EvJump, I, TI(12), TI(16) * 1000 + TI(4), Sqrt(Sqr(P[0] - Known[I].PX) + Sqr(P[2] - Known[I].PZ)),
        Gt - Known[I].PG, WU(aTag), 0);
    Known[I].PX := P[0]; Known[I].PZ := P[2]; Known[I].PG := Gt;
    { a player's move that waits behind an order of the host itself }
    if (TI(oOrd + oNext) = 1) and ((TS(oOrd + oNext + 8) <> Known[I].NX) or (TS(oOrd + oNext + 12) <> Known[I].NZ)) then begin
      Known[I].NX := TS(oOrd + oNext + 8); Known[I].NZ := TS(oOrd + oNext + 12);
      if T[oDead] = 0 then Ev(EvSecond, I, 1, TI(12), TS(oOrd + oNext + 8), TS(oOrd + oNext + 12), WU(aTag), TI(oOrd));
    end;
    if (WU(aTag) and TagWalk) <> 0 then begin
      if not Known[I].Walk or (Known[I].SX <> WS(aStp)) or (Known[I].SZ <> WS(aStp + 8)) then begin
        Known[I].Walk := True; Known[I].SX := WS(aStp); Known[I].SZ := WS(aStp + 8);
        if T[oDead] = 0 then Ev(EvWalk, I, TI(oOrd), TI(12), Known[I].SX, Known[I].SZ, WU(aTag), 0);
      end;
    end
    else Known[I].Walk := False;
    if Full then begin
      R := @Recs[NRec]; Inc(NRec);
      R.Uid := I; R.X := P[0]; R.Z := P[2]; R.Hp := TI(20); R.Tag := WU(aTag);
      if WU(aSto) = 0 then R.Sto := 0 else R.Sto := Integer(U(WU(aSto) + aUid));
      R.SX := WS(aStp); R.SZ := WS(aStp + 8);
      R.Squad := TI(oSquad); R.Id := TI(4); R.Pl := TI(12); R.Cid := TI(16); R.Order := TI(oOrd);
      R.Flags := Ord(T[oDead] <> 0) or (Ord(T[oBuilt] <> 0) shl 1) or (Ord(TI(oIn) > 0) shl 2);
    end;
  end;
end;

procedure Packages;
var
  Lst, Buf: Cardinal;
  N, I, K: Integer;
  A: array of Cardinal;
  Hd: packed record Size: Integer; Kind: Word; Sender, Receiver: Cardinal; end;
begin
  Lst := U(U(Prj + aRecM) + aReplay);
  N := Integer(U(Lst + aLCnt));
  if N < PkgSeen then PkgSeen := 0;
  if (N <= PkgSeen) or (N > 100000000) then Exit;
  SetLength(A, N - PkgSeen);
  if not Get(U(Lst + aLPtr) + 4 * Cardinal(PkgSeen), A[0], 4 * PtrUInt(Length(A))) then Exit;
  for I := 0 to High(A) do begin
    Buf := U(A[I] + aBuf);
    if not Get(Buf, Hd, 14) then Continue;
    K := 0;
    while (K < NSenders) and (Senders[K].Id <> Hd.Sender) do Inc(K);
    if K = NSenders then begin
      if NSenders > High(Senders) then K := High(Senders) else Inc(NSenders);
      Senders[K].Id := Hd.Sender;
    end;
    Inc(Senders[K].Count); Inc(Senders[K].Bytes, 14 + Hd.Size);
  end;
  PkgSeen := N;
end;

procedure W4(I: Integer); begin Out_.WriteBuffer(I, 4); end;
procedure W8(X: Double); begin Out_.WriteBuffer(X, 8); end;

var
  Fast: Double;
  FullEvery, Ticks, Frames, Pid: Integer;
  Next, T0, T1, Gt, G, LastG, DtSum, DtMax, X, LastFrame, Gap, GapMax: Double;
  Code: DWORD;
begin
  Pid := StrToInt(ParamStr(1));
  L := TStringList.Create; L.LoadFromFile(ParamStr(2));
  aDms := V('dms'); aPrj := V('prj'); aRecM := V('rec'); aTime := V('rectime'); aDt := V('dt'); aRender := V('render');
  aTree := V('tree'); aPart := V('part'); aObjs := V('objs'); aLPtr := V('lptr'); aLCnt := V('lcnt'); aSto := V('sto');
  aStp := V('stp'); aData := V('data'); aUid := V('uid'); aTag := V('tag'); aPos := V('pos'); aXyz := V('xyz');
  aSmp := V('sm'); aMach := V('mach'); aArgs := V('args'); aVals := V('vals'); aPList := V('plist'); aReplay := V('replay');
  aBuf := V('buf'); First := V('first');
  oDead := VO('o_dead', 40); oBuilt := VO('o_built', 41); oIn := VO('o_inside', 44); oSquad := VO('o_squad', 52);
  oOrd := VO('o_order', 172); oNext := VO('o_next', 56); oExec := VO('o_exec', 52);
  TObjSize := oOrd + 2 * oNext; if TObjSize > TObjMax then Halt(3);
  Fast := V('fast') / 1000; FullEvery := V('full');
  OStart := aSto; if aData < OStart then OStart := aData; if aStp < OStart then OStart := aStp;
  OSize := aTag + 4 - OStart;
  if OSize > 1024 then Halt(3);
  timeBeginPeriod(1);
  H := OpenProcess($0410 or $00100000, False, Pid);
  if H = 0 then begin WriteLn('no access'); Halt(4); end;
  Prj := U(U(aDms) + aPrj);
  Out_ := TFileStream.Create(ParamStr(3), fmCreate or fmShareDenyNone);
  Look(False, True, 0);
  Ticks := 0; Frames := 0; DtSum := 0; DtMax := 0; GapMax := 0;
  LastG := D(U(Prj + aRecM) + aTime); LastFrame := Now_;
  Next := (Trunc(Now_ / Fast) + 1) * Fast;
  while True do begin
    while Now_ < Next do begin
      G := D(U(Prj + aRecM) + aTime);
      if G <> LastG then begin
        X := D(Prj + aDt); Inc(Frames); DtSum := DtSum + X; if X > DtMax then DtMax := X;
        Gap := Now_ - LastFrame; if Gap > GapMax then GapMax := Gap;
        LastFrame := Now_; LastG := G;
      end;
      Sleep(3);
    end;
    T0 := Now_;
    if T0 - LastFrame > GapMax then GapMax := T0 - LastFrame;
    Gt := D(U(Prj + aRecM) + aTime);
    { a full look at whole multiples of FullEvery, the same on all copies }
    Look(Round(Next / Fast) mod FullEvery = 0, False, Gt / 10);
    T1 := Now_;
    Packages;
    W4(Ord('T')); W8(T0); W8(T1 - T0); W8(Gt / 10); W4(Frames); W8(DtSum); W8(DtMax); W8(GapMax); W4(Length(Table));
    W4(NSenders); if NSenders > 0 then Out_.WriteBuffer(Senders, NSenders * SizeOf(TSender));
    W4(NEv); if NEv > 0 then Out_.WriteBuffer(Evs[0], NEv * SizeOf(TEvent));
    if Round(Next / Fast) mod FullEvery = 0 then begin
      W4(Ord('F')); W8(T0); W8(T1 - T0); W8(Gt / 10); W4(Length(Table)); W4(NRec);
      if NRec > 0 then Out_.WriteBuffer(Recs[0], NRec * SizeOf(TRec));
    end;
    Frames := 0; DtSum := 0; DtMax := 0; GapMax := 0;
    Inc(Ticks);
    if FileExists(ParamStr(4)) then Break;
    if GetExitCodeProcess(H, Code) and (Code <> STILL_ACTIVE) then begin W4(Ord('X')); W8(Now_); W4(Integer(Code)); Break; end;
    Next := (Trunc(Now_ / Fast) + 1) * Fast;
  end;
  Out_.Free;
end.
