unit GB008895B8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMat = array[0..15] of Single;
TFlags = set of 0..31;
TGLS = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: TFlags;
  Pad1: array[0..$114-$90-1] of Byte;
  F114, F115: Boolean;
  Pad2: array[0..$131-$116-1] of Byte;
  F131: Boolean;
  Pad3: Byte;
  F133: Boolean;
  procedure dep_0088EFE8(A: Byte);
  procedure dep_0088EF90(A: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088F0E0(A: Byte; B: Boolean);
  procedure dep_0088FB14(A: Byte);
  procedure dep_0088FAF8(B: Boolean);
  function dep_0088FD34(A: Integer): Byte;
end;
TCtx = packed record
  Pad0: array[0..7] of Byte;
  F8: TVec3;
  Pad1: array[0..3] of Byte;
  F18: TVec3;
  Pad2: array[0..$64-$24-1] of Byte;
  F64: TGLS;
  Pad3: array[0..$8C-$68-1] of Byte;
  F8C: Single;
  Pad4: array[0..$102-$90-1] of Byte;
  F102: Boolean;
end;
TObjL = class;
TItem = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObjL;
  F14: TVec3;
end;
TItems = array[0..65535] of TItem;
PItems = ^TItems;
T3C = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: PItems;
end;
TObjL = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: T3C;
  Pad1: array[0..$5E-$40-1] of Byte;
  F5E: Boolean;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  function V38: Integer; virtual; abstract;
  procedure V3C(const P: TCtx); virtual; abstract;
  procedure V40(const P: TCtx; It: TItem); virtual; abstract;
  procedure V44(const P: TCtx); virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  function V50: Integer; virtual; abstract;
end;
TDyn = class(TObject)
  procedure D1; dynamic; abstract;
  procedure D2; dynamic; abstract;
  procedure D3; dynamic; abstract;
  procedure D4; dynamic; abstract;
  procedure D5; dynamic; abstract;
  procedure D6; dynamic; abstract;
  procedure D7; dynamic; abstract;
  procedure D8; dynamic; abstract;
  procedure D9; dynamic; abstract;
  procedure D10; dynamic; abstract;
  procedure D11; dynamic; abstract;
  procedure D12; dynamic; abstract;
  procedure D13; dynamic; abstract;
  procedure D14; dynamic; abstract;
  procedure D15; dynamic; abstract;
  procedure D16; dynamic; abstract;
  procedure D17(const P: TCtx); dynamic; abstract;
  procedure D18(const P: TCtx); dynamic; abstract;
end;
TPtrList = array[0..65535] of TDyn;
PPtrList = ^TPtrList;
TLst = class(TObject)
  F4: PPtrList;
  F8: Integer;
  function dep_00424D50(I: Integer): TObjL;
end;
TPair = packed record Item: TItem; Key: Integer; end;
PPair = ^TPair;
TPairs = array[0..65535] of TPair;
PPairs = ^TPairs;
TPPairs = array[0..65535] of PPair;
PPPairs = ^TPPairs;
TBucket = packed record
  Count, Cap: Integer;
  Arr: PPairs;
  Ptrs: PPPairs;
end;
PBucket = ^TBucket;
T4C = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Single;
end;
T50 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TMat;
end;
T5C = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: T4C;
  F50: T50;
end;
TS = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  Pad1: array[0..$A0-$60-1] of Byte;
  FA0: TLst;
  Pad2: array[0..3] of Byte;
  FA8: Double;
  FB0: Integer;
  FB4, FB5, FB6: Boolean;
  FB7: Byte;
  FB8: Single;
  FBC: Byte;
  Buckets: array[0..127] of TBucket;
  procedure sub_008895B8(const P: TCtx);
end;
function dep_0089164C: Int64;
function dep_00891660(T: Int64): Single;
procedure dep_004A21A0(var V: TVec3; const S: TVec3);
function dep_004A2A20(const A, B, C: TVec3): Single;
function dep_004A698C(X: Single): Integer;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD54(M: Pointer); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
procedure TGLS.dep_0088EFE8(A: Byte); begin end;
procedure TGLS.dep_0088EF90(A: Byte); begin end;
procedure TGLS.dep_0088FB78(A, B: Byte); begin end;
procedure TGLS.dep_0088F0E0(A: Byte; B: Boolean); begin end;
procedure TGLS.dep_0088FB14(A: Byte); begin end;
procedure TGLS.dep_0088FAF8(B: Boolean); begin end;
function TGLS.dep_0088FD34(A: Integer): Byte; begin Result := 0; end;
function TLst.dep_00424D50(I: Integer): TObjL; begin Result := nil; end;
function dep_0089164C: Int64; begin Result := 0; end;
function dep_00891660(T: Int64): Single; begin Result := 0; end;
procedure dep_004A21A0(var V: TVec3; const S: TVec3); begin end;
function dep_004A2A20(const A, B, C: TVec3): Single; begin Result := 0; end;
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD54(M: Pointer); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TS.sub_008895B8(const P: TCtx);
var
  V, Lo, Scale: Single;
  Idx: Integer;
  I: Integer;
  MinI, MaxI: Integer;
  Obj: TObjL;
  Items: PItems;
  L30: PPPairs;
  T: Int64;
  L3C: Integer;
  S131, S133, S115, F4, F20, F8, F2, S114, F5: Boolean;
  L5C, L68: TVec3;
  J: Integer;
  It: TItem;
  N: Integer;
  PB: PBucket;

  procedure dep_0088958C;
  begin
    Idx := dep_004A698C((V - Lo) * Scale);
  end;

  procedure dep_008894C4(L, R: Integer; B: PBucket);
  begin
    B^.Count := Idx;
  end;

begin
  if P.F102 then Exit;
  while False and ((@Obj = nil) or (@Items = nil)) do ;
  T := dep_0089164C;
  PSingle(@MinI)^ := F5C.F4C.FA8 + 1.0;
  if FB8 <= 0 then
  begin
    PSingle(@MaxI)^ := P.F8C + 1.0;
    Scale := 126.0 / (P.F8C - F5C.F4C.FA8);
  end
  else
  begin
    PSingle(@MaxI)^ := F5C.F4C.FA8 + FB8 + 1.0;
    Scale := 126.0 / FB8;
  end;
  Lo := 0.49999 / Scale + (F5C.F4C.FA8 + 1.0);
  dep_004A21A0(L5C, P.F8);
  dep_004A21A0(L68, P.F18);
  try
    FB0 := 0;
    for I := 0 to FA0.F8 - 1 do
    begin
      Obj := FA0.dep_00424D50(I);
      Items := Obj.F3C.F10;
      FB0 := FB0 + Obj.V50;
      for J := 0 to Obj.V50 - 1 do
      begin
        It := Items^[J];
        V := dep_004A2A20(It.F14, L5C, L68) + 1.0;
        if not FB6 then
          if PInteger(@V)^ < MinI then PInteger(@V)^ := MinI;
        if not Obj.F5E then PInteger(@V)^ := MinI;
        if (PInteger(@V)^ >= MinI) and (PInteger(@V)^ <= MaxI) then
        begin
          dep_0088958C;
          PB := @Buckets[Idx];
          if PB^.Count = PB^.Cap then
          begin
            Inc(PB^.Cap, 128);
            ReallocMem(PB^.Arr, PB^.Cap * 8);
            ReallocMem(PB^.Ptrs, PB^.Cap * 4);
          end;
          with PB^.Arr^[PB^.Count] do
          begin
            Item := It;
            Key := PInteger(@V)^;
          end;
          Inc(PB^.Count);
        end;
      end;
    end;
    case FB7 of
      0: N := 0;
      1: N := 12;
      2: N := 42;
      3: N := 64;
    else
      N := 128;
    end;
    for Idx := 0 to 127 do
    begin
      PB := @Buckets[Idx];
      if PB^.Count > 1 then
      begin
        with PB^ do
          for J := 0 to Count - 1 do
            Ptrs^[J] := @Arr^[J];
        if (Idx < N) and (FBC <> 2) then
          dep_008894C4(0, PB^.Count - 1, PB);
      end
      else if PB^.Count = 1 then
        PB^.Ptrs^[0] := @PB^.Arr^[0];
    end;
    FA8 := dep_00891660(T) * 1000.0;
    dep_004AFDCC;
    dep_004AFD54(@F5C.F50.F68);
    F4 := 4 in P.F64.F8C;
    F20 := 20 in P.F64.F8C;
    F8 := 8 in P.F64.F8C;
    F2 := 2 in P.F64.F8C;
    S131 := P.F64.F131;
    S133 := P.F64.F133;
    S115 := P.F64.F115;
    S114 := P.F64.F114;
    F5 := 5 in P.F64.F8C;
    P.F64.dep_0088EFE8(4);
    P.F64.dep_0088EFE8(20);
    L3C := 0;
    P.F64.dep_0088EFE8(8);
    case FBC of
      2:
        begin
          P.F64.dep_0088FB78(6, 1);
          P.F64.dep_0088EF90(2);
        end;
      1:
        begin
          P.F64.dep_0088FB78(6, 7);
          P.F64.dep_0088EF90(2);
        end;
      5:
        begin
          P.F64.dep_0088FB78(4, 0);
          P.F64.dep_0088EF90(2);
        end;
    end;
    P.F64.dep_0088FB14(3);
    if not FB4 then P.F64.dep_0088FAF8(False);
    if not FB5 then P.F64.dep_0088EFE8(5);
    try
      for I := 0 to FA0.F8 - 1 do
        FA0.F4^[I].D17(P);
      try
        Obj := nil;
        for Idx := 127 downto 0 do
        begin
          PB := @Buckets[Idx];
          if PB^.Count > 0 then
            begin
              L30 := PB^.Ptrs;
              for J := PB^.Count - 1 downto 0 do
              begin
                It := L30^[J]^.Item;
                if It.F10 <> Obj then
                begin
                  if Obj <> nil then Obj.V44(P);
                  Obj := It.F10;
                  if Obj.V38 <> L3C then
                  begin
                    if L3C <> 0 then P.F64.dep_0088EFE8(P.F64.dep_0088FD34(L3C));
                    L3C := Obj.V38;
                    if L3C <> 0 then P.F64.dep_0088EF90(P.F64.dep_0088FD34(L3C));
                  end;
                  Obj.V3C(P);
                end;
                Obj.V40(P, It);
              end;
            end;
        end;
        if Obj <> nil then Obj.V44(P);
      finally
        for I := 0 to FA0.F8 - 1 do
          FA0.F4^[I].D18(P);
      end;
    finally
      P.F64.dep_0088F0E0(5, F5);
      if not FB4 then P.F64.dep_0088FAF8(S114);
      P.F64.dep_0088FB14(Byte(S115));
      P.F64.dep_0088F0E0(2, F2);
      P.F64.dep_0088FB78(Byte(S131), Byte(S133));
      P.F64.dep_0088F0E0(8, F8);
      P.F64.dep_0088F0E0(20, F20);
      P.F64.dep_0088F0E0(4, F4);
      dep_004AFDBC;
    end;
  finally
    for Idx := 127 downto 0 do
      Buckets[Idx].Count := 0;
  end;
end;
end.
