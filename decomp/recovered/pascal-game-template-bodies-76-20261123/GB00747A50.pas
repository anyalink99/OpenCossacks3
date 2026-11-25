unit GB00747A50;
{$G+}
interface
uses GC00747A50;
type
TR24 = record P: TVec3; L: Single; Q, Z: Single; end;
TE = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  Pad1: array[0..14] of Byte;
  F40: TE;
  F44: TE;
end;
TPos = class(TObject)
  function dep_00890D28: TVec3;
end;
TN = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TPos;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual;
  procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual;
  procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual;
  procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual;
  procedure V22(var R: TR24); virtual;
end;
TG = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TE;
  F14: TVec3;
  F20: TVec3;
  procedure dep_0074B1A8(B: Boolean);
  procedure dep_0074B468(A, B: TG);
end;
TD0074B02C = class(TG) constructor dep_0074B02C; end; TD0074B02CC = class of TD0074B02C;
TF7C = class(TObject)
  procedure dep_0089E558(A: TG);
  function dep_0089DF38(G: TG): TObject;
  procedure dep_0089E128(X: TObject);
end;
TV00747A50 = class(TObject)
  Pad0: array[0..119] of Byte;
  F7C: Pointer;
  function dep_00747558(S: AnsiString): TE;
  function dep_00745584(E: TE): TN;
  function dep_007481E0(E: TE): TG;
  procedure M(S: AnsiString);
end;
var dep_007490A8: TD0074B02CC;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_004A27A4(const A, B: TVec3; S: Single): TVec3;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A3528(const A, B: TVec3): Single;
implementation
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A27A4(const A, B: TVec3; S: Single): TVec3; begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function TPos.dep_00890D28: TVec3; begin end;
procedure TN.V0; begin end; procedure TN.V1; begin end; procedure TN.V2; begin end; procedure TN.V3; begin end; procedure TN.V4; begin end;
procedure TN.V5; begin end; procedure TN.V6; begin end; procedure TN.V7; begin end; procedure TN.V8; begin end; procedure TN.V9; begin end;
procedure TN.V10; begin end; procedure TN.V11; begin end; procedure TN.V12; begin end; procedure TN.V13; begin end; procedure TN.V14; begin end;
procedure TN.V15; begin end; procedure TN.V16; begin end; procedure TN.V17; begin end; procedure TN.V18; begin end; procedure TN.V19; begin end;
procedure TN.V20; begin end; procedure TN.V21; begin end;
procedure TN.V22(var R: TR24); begin end;
procedure TG.dep_0074B1A8(B: Boolean); begin end;
procedure TG.dep_0074B468(A, B: TG); begin end;
constructor TD0074B02C.dep_0074B02C; begin end;
procedure TF7C.dep_0089E558(A: TG); begin end;
function TF7C.dep_0089DF38(G: TG): TObject; begin Result := nil; end;
procedure TF7C.dep_0089E128(X: TObject); begin end;
function TV00747A50.dep_00747558(S: AnsiString): TE; begin Result := nil; end;
function TV00747A50.dep_00745584(E: TE): TN; begin Result := nil; end;
function TV00747A50.dep_007481E0(E: TE): TG; begin Result := nil; end;
procedure TV00747A50.M(S: AnsiString);
var P, Q, E: TE; V18, V1C, V20: TN; G: TG; Len: Single; D, Tmp: TVec3; R: TR24;
  A, B: TG; X: TE; T: TObject;
begin
  E := dep_00747558(S);
  if E <> nil then
  begin
    dep_00745584(E).V22(R);
    Len := R.L;
    G := dep_007481E0(E);
    A := nil;
    B := nil;
    P := E.F40;
    Q := E.F44;
    if P <> nil then P.F44 := nil;
    if Q <> nil then Q.F40 := nil;
    E.F44 := nil;
    E.F40 := nil;
    if E <> nil then V18 := dep_00745584(E) else V18 := nil;
    if P <> nil then V1C := dep_00745584(P) else V1C := nil;
    if Q <> nil then V20 := dep_00745584(Q) else V20 := nil;
  if P <> nil then
  begin
    A := dep_007490A8.dep_0074B02C;
    A.F14 := G.F14;
    A.F20 := G.F20;
    A.F10 := G.F10;
    X := P;
    while (X.F40 <> nil) and not X.F40.F30 do
      X := X.F40;
    D := dep_004A2504(V18.F44.dep_00890D28, V1C.F44.dep_00890D28);
    dep_004A328C(D);
    if Q <> nil then
    begin
      if X = A.F10 then
      begin
        A.F20 := dep_004A27A4(V1C.F44.dep_00890D28, dep_008F4A74, 3.25);
        A.F20 := dep_004A2338(A.F20, dep_004A368C(D, Len));
      end
      else
      begin
        A.F10 := P;
        A.F14 := dep_004A27A4(V1C.F44.dep_00890D28, dep_008F4A74, 3.25);
        A.F14 := dep_004A2338(A.F14, dep_004A368C(D, Len));
      end;
    end
    else
    begin
      A.F10 := P;
      if dep_005103E0(V1C.F44.dep_00890D28, A.F14) < dep_005103E0(V1C.F44.dep_00890D28, A.F20) then
      begin
        A.F14 := dep_004A27A4(V1C.F44.dep_00890D28, dep_008F4A74, 3.25);
        A.F14 := dep_004A2338(A.F14, dep_004A368C(D, Len));
      end
      else
      begin
        A.F20 := dep_004A27A4(V1C.F44.dep_00890D28, dep_008F4A74, 3.25);
        A.F20 := dep_004A2338(A.F20, dep_004A368C(D, Len));
      end;
    end;
  end;

  if Q <> nil then
  begin
    B := dep_007490A8.dep_0074B02C;
    B.F14 := G.F14;
    B.F20 := G.F20;
    B.F10 := G.F10;
    X := Q;
    while (X.F44 <> nil) and not X.F44.F30 do
      X := X.F44;
    D := dep_004A2504(V18.F44.dep_00890D28, V20.F44.dep_00890D28);
    dep_004A328C(D);
    if P <> nil then
    begin
      if X = B.F10 then
      begin
        B.F20 := dep_004A27A4(V20.F44.dep_00890D28, dep_008F4A74, 3.25);
        B.F20 := dep_004A2338(B.F20, dep_004A368C(D, Len));
      end
      else
      begin
        B.F10 := Q;
        B.F14 := dep_004A27A4(V20.F44.dep_00890D28, dep_008F4A74, 3.25);
        B.F14 := dep_004A2338(B.F14, dep_004A368C(D, Len));
      end;
    end
    else
    begin
      B.F10 := Q;
      if dep_005103E0(V18.F44.dep_00890D28, B.F14) < dep_005103E0(V18.F44.dep_00890D28, B.F20) then
      begin
        B.F14 := dep_004A27A4(V20.F44.dep_00890D28, dep_008F4A74, 3.25);
        B.F14 := dep_004A2338(B.F14, dep_004A368C(D, Len));
      end
      else
      begin
        B.F20 := dep_004A27A4(V20.F44.dep_00890D28, dep_008F4A74, 3.25);
        B.F20 := dep_004A2338(B.F20, dep_004A368C(D, Len));
      end;
    end;
  end;

    if (A <> nil) and (B <> nil) then
    begin
      if dep_004A3528(dep_004A2504(A.F14, B.F14), dep_004A2504(A.F14, B.F20)) < 0 then
      begin
        Tmp := B.F20;
        B.F20 := A.F14;
        A.F14 := Tmp;
        P := B.F10;
        B.F10 := A.F10;
        A.F10 := P;
      end;
      if dep_004A3528(dep_004A2504(A.F20, B.F14), dep_004A2504(A.F20, B.F20)) < 0 then
      begin
        Tmp := B.F14;
        B.F14 := A.F20;
        A.F20 := Tmp;
      end;
    end;
    if A <> nil then
    begin
      A.dep_0074B1A8(False);
      TF7C(F7C).dep_0089E558(A);
    end;
    if B <> nil then
    begin
      B.dep_0074B1A8(False);
      TF7C(F7C).dep_0089E558(B);
    end;
    if G <> nil then
    begin
      G.dep_0074B468(A, B);
      T := TF7C(F7C).dep_0089DF38(G);
      TF7C(F7C).dep_0089E128(T);
    end;
    E.Free;
  end;
end;

end.
