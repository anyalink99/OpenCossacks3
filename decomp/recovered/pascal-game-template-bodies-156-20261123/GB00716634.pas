unit GB00716634;
interface
type
  TVector = array[0..3] of Single;
  TAffineVector = array[0..2] of Single;
  PVector = ^TVector;
  TC007C3160 = class(TObject)
    function dep_007CCFF8: Boolean;
    function dep_007CD1E0(const S, D: TVector; P, N: PVector): Boolean;
  end;
  TN = class(TObject)
    function dep_004C9D90: Integer;
    function dep_004C9D70(I: Integer): TC007C3160;
  end;
  TL = class(TObject)
    Pad: array[0..7] of Byte;
    FC: Integer;
    function dep_0089DF30(I: Integer): TObject;
    procedure dep_0089E0F0(B: Boolean);
  end;
  TQ = class(TObject)
    procedure dep_00821BB8(L: TL; const A, B: TAffineVector);
  end;
  TR = class(TObject)
    procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v18; virtual;
  procedure v19; virtual;
  procedure v20; virtual;
  procedure v21; virtual;
  procedure v22; virtual;
  procedure v23; virtual;
  procedure v24; virtual; 
    function RayCast(const S, D: TVector; P, N: PVector): Boolean; virtual;
  end;
  TX = class(TObject)
    Pad: array[0..$1B4-5] of Byte;
    F1B4: TL;
    function dep_00710238: TQ;
    function dep_007101F8: TR;
    function sub_00716634(L: TL; const A, B: TAffineVector; var HitObj: TObject; var Res: TAffineVector): Boolean;
  end;
function dep_004A21C8(const V: TAffineVector; W: Single): TVector;
function dep_004A2504(const V1, V2: TAffineVector): TAffineVector;
function dep_004A3308(const V: TAffineVector): TAffineVector;
function dep_004A215C(const V: TVector): TAffineVector;
function dep_004A3910(const V1, V2: TAffineVector): Single;
function dep_004A3930(const V1, V2: TVector): Single;
implementation
function TC007C3160.dep_007CCFF8: Boolean; begin Result := False; end;
function TC007C3160.dep_007CD1E0(const S, D: TVector; P, N: PVector): Boolean; begin Result := False; end;
function TN.dep_004C9D90: Integer; begin Result := 0; end;
function TN.dep_004C9D70(I: Integer): TC007C3160; begin Result := nil; end;
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TL.dep_0089E0F0(B: Boolean); begin end;
procedure TQ.dep_00821BB8(L: TL; const A, B: TAffineVector); begin end;
procedure TR.v0; begin end; procedure TR.v1; begin end; procedure TR.v2; begin end; procedure TR.v3; begin end; procedure TR.v4; begin end; procedure TR.v5; begin end; procedure TR.v6; begin end; procedure TR.v7; begin end; procedure TR.v8; begin end; procedure TR.v9; begin end; procedure TR.v10; begin end; procedure TR.v11; begin end; procedure TR.v12; begin end; procedure TR.v13; begin end; procedure TR.v14; begin end; procedure TR.v15; begin end; procedure TR.v16; begin end; procedure TR.v17; begin end; procedure TR.v18; begin end; procedure TR.v19; begin end; procedure TR.v20; begin end; procedure TR.v21; begin end; procedure TR.v22; begin end; procedure TR.v23; begin end; procedure TR.v24; begin end; 
function TR.RayCast(const S, D: TVector; P, N: PVector): Boolean; begin Result := False; end;
function TX.dep_00710238: TQ; begin Result := nil; end;
function TX.dep_007101F8: TR; begin Result := nil; end;
function dep_004A21C8(const V: TAffineVector; W: Single): TVector; begin end;
function dep_004A2504(const V1, V2: TAffineVector): TAffineVector; begin end;
function dep_004A3308(const V: TAffineVector): TAffineVector; begin end;
function dep_004A215C(const V: TVector): TAffineVector; begin end;
function dep_004A3910(const V1, V2: TAffineVector): Single; begin Result := 0; end;
function dep_004A3930(const V1, V2: TVector): Single; begin Result := 0; end;
function TX.sub_00716634(L: TL; const A, B: TAffineVector; var HitObj: TObject; var Res: TAffineVector): Boolean;
var
  V, P4, Dir: TVector;
  Found: Boolean;

  procedure dep_007164F4(Item: TObject; Node: TN);
  var J: Integer;
  begin
    if Node <> nil then
      for J := 1 to Node.dep_004C9D90 - 1 do
      begin
        if Node.dep_004C9D70(J).dep_007CCFF8 then
          if Node.dep_004C9D70(J).dep_007CD1E0(P4, Dir, @V, nil) then
            if not Found then
            begin
              Found := True;
              Res := dep_004A215C(V);
              HitObj := Item;
            end
            else if dep_004A3910(dep_004A215C(P4), Res) > dep_004A3930(P4, V) then
            begin
              Res := dep_004A215C(V);
              HitObj := Item;
            end;
        dep_007164F4(Item, TN(Node.dep_004C9D70(J)));
      end;
  end;

var
  W: TVector;
  I: Integer;
begin
  P4 := dep_004A21C8(A, 1.0);
  Dir := dep_004A21C8(dep_004A3308(dep_004A2504(B, A)), 0);
  if L = nil then
    L := F1B4;
  L.dep_0089E0F0(False);
  dep_00710238.dep_00821BB8(L, A, B);
  HitObj := nil;
  Found := False;
  for I := 0 to L.FC - 1 do
    if (L.dep_0089DF30(I) is TC007C3160) and TC007C3160(L.dep_0089DF30(I)).dep_007CCFF8 then
    begin
      if TC007C3160(L.dep_0089DF30(I)).dep_007CD1E0(P4, Dir, @V, nil) then
        if not Found then
        begin
          Found := True;
          Res := dep_004A215C(V);
          HitObj := L.dep_0089DF30(I);
        end
        else if dep_004A3910(dep_004A215C(P4), Res) > dep_004A3930(P4, V) then
        begin
          Res := dep_004A215C(V);
          HitObj := L.dep_0089DF30(I);
        end;
      dep_007164F4(L.dep_0089DF30(I), TN(L.dep_0089DF30(I)));
    end;
  if HitObj <> nil then if Found then
    if dep_007101F8.RayCast(P4, Dir, @W, nil) then
    begin
      V := dep_004A21C8(Res, 0);
      if dep_004A3930(P4, W) < dep_004A3930(P4, V) then
      begin
        Res := dep_004A215C(W);
        HitObj := nil;
        Found := False;
      end;
    end;
  Result := Found;
end;
end.
