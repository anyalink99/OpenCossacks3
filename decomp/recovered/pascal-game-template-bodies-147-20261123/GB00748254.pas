unit GB00748254;
{$G+}
interface
uses GC00748254;
type
TR24 = record A, B, C, D, E, F: Single; end;
TNode = class(TObject)
  function dep_00890D28: TVec3;
end;
TN = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TNode;
  Pad1: array[$48..$4B] of Byte;
  F4C: TNode;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  function V22: TR24; virtual;
  function dep_007CC45C: TVec3;
end;
TList7C = class(TObject)
  procedure dep_0089E558(O: TObject);
end;
TX = class;
TRes = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: Integer;
  F14: TVec3;
  F20: TVec3;
  constructor dep_0074B02C;
  procedure dep_0074B1A8(X: TX);
end;
TResC = class of TRes;
TX = class(TObject)
  Pad0: array[4..$7B] of Byte;
  F7C: TList7C;
  function dep_00745584(A: Integer): TN;
  function sub_00748254(A, B: Integer): TRes;
end;
var
  dep_007490A8: TResC;
procedure dep_004A3B9C(var V: TVec3; A: Single);
function dep_004A3564(const V: TVec3): TVec3;
function dep_00510528(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Extended;
function dep_004A27A4(const A, B: TVec3; S: Single): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function TNode.dep_00890D28: TVec3; begin end;
procedure TN.V0; begin end; procedure TN.V1; begin end; procedure TN.V2; begin end; procedure TN.V3; begin end;
procedure TN.V4; begin end; procedure TN.V5; begin end; procedure TN.V6; begin end; procedure TN.V7; begin end;
procedure TN.V8; begin end; procedure TN.V9; begin end; procedure TN.V10; begin end; procedure TN.V11; begin end;
procedure TN.V12; begin end; procedure TN.V13; begin end; procedure TN.V14; begin end; procedure TN.V15; begin end;
procedure TN.V16; begin end; procedure TN.V17; begin end; procedure TN.V18; begin end; procedure TN.V19; begin end;
procedure TN.V20; begin end; procedure TN.V21; begin end;
function TN.V22: TR24; begin end;
function TN.dep_007CC45C: TVec3; begin end;
procedure TList7C.dep_0089E558(O: TObject); begin end;
constructor TRes.dep_0074B02C; begin end;
procedure TRes.dep_0074B1A8(X: TX); begin end;
function TX.dep_00745584(A: Integer): TN; begin Result := nil; end;
procedure dep_004A3B9C(var V: TVec3; A: Single); begin end;
function dep_004A3564(const V: TVec3): TVec3; begin end;
function dep_00510528(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Extended; begin Result := 0; end;
function dep_004A27A4(const A, B: TVec3; S: Single): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function TX.sub_00748254(A, B: Integer): TRes;
var
  NB, NA: TN;
  S: Single;
  V10, V1C: TVec3;
  NA2: TN;
begin
  Result := dep_007490A8.dep_0074B02C;
  Self := Self;
  A := A;
  NA := dep_00745584(A);
  S := NA.V22.D;
  NA2 := dep_00745584(A);
  NA2 := NA2;
  NB := dep_00745584(B);
  V10 := NA.F4C.dep_00890D28;
  dep_004A3B9C(V10, Pi / 2);
  V1C := dep_004A3564(V10);
  if dep_004A29D0(NA2.dep_007CC45C, dep_00510528(NA2.F44.dep_00890D28, NB.F44.dep_00890D28)) < 0 then
  begin
    Result.F10 := A;
    Result.F14 := dep_004A27A4(NA2.F44.dep_00890D28, dep_008F4A74, 3.25);
    Result.F14 := dep_004A2338(Result.F14, dep_004A368C(V10, S));
    Result.F20 := dep_004A27A4(NB.F44.dep_00890D28, dep_008F4A74, 3.25);
    Result.F20 := dep_004A2338(Result.F20, dep_004A368C(V1C, S));
  end
  else
  begin
    Result.F10 := B;
    Result.F14 := dep_004A27A4(NB.F44.dep_00890D28, dep_008F4A74, 3.25);
    Result.F14 := dep_004A2338(Result.F14, dep_004A368C(V1C, S));
    Result.F20 := dep_004A27A4(NA2.F44.dep_00890D28, dep_008F4A74, 3.25);
    Result.F20 := dep_004A2338(Result.F20, dep_004A368C(V10, S));
  end;
  Result.dep_0074B1A8(Self);
  F7C.dep_0089E558(Result);
end;
end.
