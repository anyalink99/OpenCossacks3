unit GB00765E00;
interface
type
  TVec3 = record X, Y, Z: Single; end;
  TItem = class(TObject)
    Pad0: array[0..$C-5] of Byte;
    P: array[0..3] of TVec3;
  end;
  TList2 = class(TObject)
    function dep_0078A374: Integer;
    function dep_0078A03C(I: Integer): TItem;
  end;
  TR = class(TObject)
    Pad0: array[0..$168-5] of Byte;
    F168: Single;
    procedure dep_0088FCEC(W: Single);
  end;
  TP1 = class(TObject)
    Pad0: array[0..$64-5] of Byte;
    F64: TR;
  end;
  TX = class(TObject)
    function dep_00766174(X, Z: Single): Single;
    procedure sub_00765E00(P1: TP1; P2: TList2);
  end;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004A2C00(const A, B: TVec3; var R: TVec3; T: Single);
implementation
procedure dep_004AFC6C(M: Cardinal); begin end;
procedure dep_004AFE9C(P: Pointer); begin end;
procedure dep_004AFCD4; begin end;
procedure dep_004A2C00(const A, B: TVec3; var R: TVec3; T: Single); begin end;
function TList2.dep_0078A374: Integer; begin Result := 0; end;
function TList2.dep_0078A03C(I: Integer): TItem; begin Result := nil; end;
procedure TR.dep_0088FCEC(W: Single); begin end;
function TX.dep_00766174(X, Z: Single): Single; begin Result := 0; end;
procedure TX.sub_00765E00(P1: TP1; P2: TList2);
var W: Single; I: Integer; Mid, V1, V2, V3, V4: TVec3;
begin
  if P2 <> nil then
    for I := 0 to P2.dep_0078A374 - 1 do begin
      dep_004AFC6C(2);
      V1.X := P2.dep_0078A03C(I).P[0].X;
      V1.Z := P2.dep_0078A03C(I).P[0].Z;
      V2.X := P2.dep_0078A03C(I).P[1].X;
      V2.Z := P2.dep_0078A03C(I).P[1].Z;
      V3.X := P2.dep_0078A03C(I).P[2].X;
      V3.Z := P2.dep_0078A03C(I).P[2].Z;
      V4.X := P2.dep_0078A03C(I).P[3].X;
      V4.Z := P2.dep_0078A03C(I).P[3].Z;
      V1.Y := dep_00766174(V1.X, V1.Z);
      V2.Y := dep_00766174(V2.X, V2.Z);
      V3.Y := dep_00766174(V3.X, V3.Z);
      V4.Y := dep_00766174(V4.X, V4.Z);
      dep_004AFE9C(@V1);
      dep_004AFE9C(@V2);
      dep_004AFE9C(@V3);
      dep_004AFE9C(@V4);
      dep_004AFCD4;
      W := P1.F64.F168;
      P1.F64.dep_0088FCEC(4);
      dep_004AFC6C(0);
      dep_004A2C00(V1, V2, Mid, 0.5);
      dep_004AFE9C(@Mid);
      dep_004AFCD4;
      P1.F64.dep_0088FCEC(W);
    end;
end;
end.
