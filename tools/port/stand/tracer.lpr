program tracer;
{ The way of every unit of one running copy, read from its memory: place, heading, state, goal and the points of its path.
  Nothing is written into the game. tracer <pid> <layout> <output> <stop file>. All copies look at the same moments.
  Block 'L': t f64, took f64, gt f64, N, N x TPos; NS, NS x TState (only what changed); NP, NP x (uid, count, cur, points x,z) }
{$mode delphi}{$O+}{$MINFPCONSTPREC 64}
uses Windows, SysUtils, Classes, Math;
type
  TPos = packed record Uid: Integer; X, Z: Single; Dir: SmallInt; Mv, Fl: Byte; end;
  TState = packed record
    Uid: Integer; Tag: Cardinal; Sto: Integer; SX, SZ, TX, TZ, Speed, Turn: Single; NPts, Cur: SmallInt;
    OType, OTrg: Integer; OX, OZ: Single; Hp: Integer; Squad: SmallInt; Pl, Cid: Byte; Id: SmallInt; TMode, Ext: Byte; Angle: Single;
  end;
  TKnown = record
    Obj, TObj, Pos, TP: Cardinal; State, Tries: Byte; Last: TState; Pts: array of array[0..1] of Single; Ptr: array of Cardinal; end;
var
  H: THandle; L: TStringList; Known: array of TKnown; Table: array of Cardinal; F: TFileStream;
  P: array of TPos; S: array of TState; PM: TMemoryStream; NPos, NS, NP: Integer;
  Prj, OStart, OSize, First: Cardinal;
  aDms, aPrj, aRecM, aTime, aRender, aTree, aPart, aObjs, aLPtr, aLCnt, aSto, aStp, aData, aUid, aTag, aPos, aXyz, aSmp, aMach, aArgs,
    aVals, aPList, aTP, aDir, aAng, tPts, tCur, tF20, tExt, tSpeed, tTurn, tMode, tTMode, tEnd, pPos: Cardinal;
  oDead, oSquad, oOrd: Integer;                             { the record of a unit, see sampler.lpr }
procedure GetSystemTimePreciseAsFileTime(var T: TFileTime); stdcall; external 'kernel32.dll';
function timeBeginPeriod(P: DWORD): DWORD; stdcall; external 'winmm.dll';
function Now_: Double; var T: TFileTime;
begin GetSystemTimePreciseAsFileTime(T); Result := (Int64(T) - Int64(116444736000000000)) / 1e7; end;
function V(const N: string): Cardinal;
begin if L.IndexOfName(N) < 0 then begin WriteLn('no ', N); Halt(2); end; Result := StrToInt64(L.Values[N]); end;
function VO(const N: string; Shipped: Integer): Integer;
begin if L.IndexOfName(N) < 0 then Result := Shipped else Result := StrToInt(L.Values[N]); end;
function Get(A: Cardinal; var B; N: PtrUInt): Boolean; var G: PtrUInt;
begin G := 0; Result := (A > $FFFF) and ReadProcessMemory(H, Pointer(PtrUInt(A)), @B, N, G) and (G = N); end;
function U(A: Cardinal): Cardinal; begin if not Get(A, Result, 4) then Result := 0; end;
function D(A: Cardinal): Double; begin if not Get(A, Result, 8) then Result := 0; end;

procedure Look;
var
  N, I, K, Cnt: Integer; Lst, Ob, FCO: Cardinal; W: array[0..1023] of Byte; T: array[0..399] of Byte; R: array[0..511] of Byte;
  C: array[0..2] of Single; X: TState; LC: array[0..31] of Byte; NPt: array of Cardinal; New: Boolean; DX, DZ: Single;
  function WU(A: Cardinal): Cardinal; begin Result := PCardinal(@W[A - OStart])^; end;
  function WS(A: Cardinal): Single; begin Result := PSingle(@W[A - OStart])^; end;
  function TI(A: Integer): Integer; begin Result := PInteger(@T[A])^; end;
  function TS(A: Integer): Single; begin Result := PSingle(@T[A])^; end;
  function RI(A: Integer): Integer; begin Result := PInteger(@R[A])^; end;
  function RS(A: Integer): Single; begin Result := PSingle(@R[A])^; end;
begin
  NPos := 0; NS := 0; NP := 0; PM.Clear;
  Lst := U(U(U(U(Prj + aRender) + aTree) + aPart) + aObjs); N := Integer(U(Lst + aLCnt));
  if (N <= 0) or (N > 4000000) then Exit;
  SetLength(Table, N);
  if not Get(U(Lst + aLPtr), Table[0], 4 * PtrUInt(N)) then Exit;
  if Length(Known) < N then SetLength(Known, N + 4096);
  if Length(P) < N then begin SetLength(P, N + 4096); SetLength(S, N + 4096); end;
  for I := First to N - 1 do with Known[I] do begin
    Ob := Table[I];
    if State = 2 then Continue;
    if (Ob = 0) or ((Known[I].Obj <> 0) and (Known[I].Obj <> Ob)) then begin
      if State = 1 then State := 2;
      Known[I].Obj := 0; if Ob = 0 then Continue;
    end;
    if not Get(Ob + OStart, W[0], OSize) then Continue;
    if WU(aUid) <> Cardinal(I) then Continue;
    if Known[I].Obj = 0 then begin
      TObj := U(U(U(U(U(U(WU(aData) + aSmp) + aMach) + aArgs) + aVals) + aPList));
      Pos := U(Ob + aPos) + aXyz; TP := WU(aTP);
      if (TObj = 0) or not Get(TObj, T[0], oOrd + 16) or (TI(0) <> 1) or (TP < $10000) then begin
        Inc(Tries); if (Tries > 20) then State := 2; Continue; end;
      Known[I].Obj := Ob; State := 1; FillChar(Known[I].Last, SizeOf(TState), 0);
    end;
    if not Get(TObj, T[0], oOrd + 16) or not Get(Pos, C, 12) or not Get(TP, R[0], tEnd) then Continue;
    DX := WS(aDir); DZ := WS(aDir + 8);
    with P[NPos] do begin
      Uid := I; X := C[0]; Z := C[2]; Dir := Round(ArcTan2(DX, DZ) * (180 / Pi) * 10); Mv := R[tMode];
      Fl := Ord(T[oDead] <> 0) or (Ord(R[tExt] <> 0) shl 1) or (Ord(R[tTMode] <> 0) shl 2);
    end;
    Inc(NPos);
    FillChar(X, SizeOf(X), 0);
    X.Uid := I; X.Tag := WU(aTag); if WU(aSto) <> 0 then X.Sto := Integer(U(WU(aSto) + aUid)); X.SX := WS(aStp); X.SZ := WS(aStp + 8);
    X.TX := RS(tF20); X.TZ := RS(tF20 + 8); X.Speed := RS(tSpeed); X.Turn := RS(tTurn); X.Cur := RI(tCur);
    X.OType := TI(oOrd); X.OTrg := TI(oOrd + 4); X.OX := TS(oOrd + 8); X.OZ := TS(oOrd + 12); X.Hp := TI(20); X.Squad := TI(oSquad); X.Pl := TI(12); X.Cid := TI(16);
    X.Id := TI(4); X.TMode := R[tTMode]; X.Ext := R[tExt]; X.Angle := WS(aAng);
    { the points: new objects, or a goal that is not the stored point }
    FCO := PCardinal(@R[tPts])^; New := False; Cnt := 0;
    if Get(FCO, LC, 32) then begin
      Cnt := PInteger(@LC[aLCnt])^; if (Cnt < 0) or (Cnt > 4000) then Cnt := 0;
      SetLength(NPt, Cnt);
      if (Cnt > 0) and not Get(PCardinal(@LC[aLPtr])^, NPt[0], 4 * Cnt) then Cnt := 0;
      New := Cnt <> Length(Known[I].Ptr);
      if not New then for K := 0 to Cnt - 1 do if NPt[K] <> Known[I].Ptr[K] then begin New := True; Break; end;
      if not New and (Cnt > 0) and (X.Ext = 0) and (X.Cur >= 0) and (X.Cur < Cnt) then
        New := (Abs(Pts[X.Cur][0] - X.TX) > 0.001) or (Abs(Pts[X.Cur][1] - X.TZ) > 0.001);
      if not New and (X.Cur < Known[I].Last.Cur) and (Cnt > 0) then New := True;
    end;
    X.NPts := Cnt;
    if New then begin
      SetLength(Known[I].Ptr, Cnt); SetLength(Pts, Cnt);
      for K := 0 to Cnt - 1 do begin
        Known[I].Ptr[K] := NPt[K];
        if Get(NPt[K] + pPos, C, 12) then begin Pts[K][0] := C[0]; Pts[K][1] := C[2]; end;
      end;
      Inc(NP); PM.WriteBuffer(I, 4); PM.WriteBuffer(Cnt, 4); K := X.Cur; PM.WriteBuffer(K, 4);
      if Cnt > 0 then PM.WriteBuffer(Pts[0], 8 * Cnt);
    end;
    if not CompareMem(@X, @Known[I].Last, SizeOf(X)) then begin Known[I].Last := X; S[NS] := X; Inc(NS); end;
  end;
end;
procedure W4(I: Integer); begin F.WriteBuffer(I, 4); end;
procedure W8(X: Double); begin F.WriteBuffer(X, 8); end;
var Pid: Integer; Fast, Next, T0, T1, Gt: Double; Code: DWORD;
begin
  Pid := StrToInt(ParamStr(1)); L := TStringList.Create; L.LoadFromFile(ParamStr(2)); PM := TMemoryStream.Create;
  aDms := V('dms'); aPrj := V('prj'); aRecM := V('rec'); aTime := V('rectime'); aRender := V('render'); aTree := V('tree'); aPart := V('part');
  aObjs := V('objs'); aLPtr := V('lptr'); aLCnt := V('lcnt'); aSto := V('sto'); aStp := V('stp'); aData := V('data'); aUid := V('uid');
  aTag := V('tag'); aPos := V('pos'); aXyz := V('xyz'); aSmp := V('sm'); aMach := V('mach'); aArgs := V('args'); aVals := V('vals');
  aPList := V('plist'); First := V('first'); aTP := V('tp'); aDir := V('vdir'); aAng := V('ang'); tPts := V('t_pts'); tCur := V('t_cur');
  tF20 := V('t_goal'); tExt := V('t_ext'); tSpeed := V('t_speed'); tTurn := V('t_turn'); tMode := V('t_mode'); tTMode := V('t_tmode');
  pPos := V('p_pos'); tEnd := tTMode + 4; if tPts + 4 > tEnd then tEnd := tPts + 4;
  oDead := VO('o_dead', 40); oSquad := VO('o_squad', 52); oOrd := VO('o_order', 172); if oOrd > 380 then Halt(3);
  Fast := V('trace') / 1000;
  OStart := aSto; if aData < OStart then OStart := aData; if aStp < OStart then OStart := aStp; if aTP < OStart then OStart := aTP;
  if aDir < OStart then OStart := aDir; if aAng < OStart then OStart := aAng;
  OSize := aTag + 4 - OStart; if (OSize > 1024) or (tEnd > 512) then Halt(3);
  timeBeginPeriod(1); H := OpenProcess($0410 or $00100000, False, Pid); if H = 0 then Halt(4);
  Prj := U(U(aDms) + aPrj); F := TFileStream.Create(ParamStr(3), fmCreate or fmShareDenyNone);
  Next := (Trunc(Now_ / Fast) + 1) * Fast;
  while True do begin
    while Now_ < Next do Sleep(2);
    T0 := Now_; Gt := D(U(Prj + aRecM) + aTime) / 10; Look; T1 := Now_;
    W4(Ord('L')); W8(T0); W8(T1 - T0); W8(Gt); W4(NPos); if NPos > 0 then F.WriteBuffer(P[0], NPos * SizeOf(TPos));
    W4(NS); if NS > 0 then F.WriteBuffer(S[0], NS * SizeOf(TState)); W4(NP); if PM.Size > 0 then F.WriteBuffer(PM.Memory^, PM.Size);
    if FileExists(ParamStr(4)) then Break;
    if GetExitCodeProcess(H, Code) and (Code <> STILL_ACTIVE) then Break;
    Next := (Trunc(Now_ / Fast) + 1) * Fast;
  end;
  F.Free;
end.
