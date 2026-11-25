unit GB0088A56C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TOb = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TVec3;
  F20: TVec3;
  Pad1: array[0..3] of Byte;
  F30: Single;
  F34: Single;
end;
TF10 = class(TObject)
  procedure v0; virtual; procedure v1; virtual; procedure v2; virtual; procedure v3; virtual;
  procedure v4; virtual; procedure v5; virtual; procedure v6; virtual; procedure v7; virtual;
  procedure v8; virtual; procedure v9; virtual; procedure v10; virtual; procedure v11; virtual;
  procedure v12; virtual; procedure v13; virtual; procedure v14; virtual; procedure v15; virtual;
  procedure v16; virtual; procedure v17; virtual; procedure v18; virtual;
  function v4C: TOb; virtual;
end;
TM = class(TObject)
  function dep_004CA538(const V: TVec3): TVec3;
end;
TX = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TF10;
  Pad1: array[0..11] of Byte;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  procedure dep_0088A394(var P: TVec3);
  function dep_004CC5C8: TM;
  procedure sub_0088A56C(N: Integer; A1, A2, Lo, Hi: Single);
end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
procedure dep_004A328C(var V: TVec3);
procedure dep_004A35D4(var V: TVec3; S: Single);
procedure dep_00888BDC(B: Byte; var Q: TVec3; const S; I: Integer);
procedure dep_004A2370(const A, B: TVec3; var R: TVec3);
implementation
procedure TF10.v0; begin end; procedure TF10.v1; begin end; procedure TF10.v2; begin end; procedure TF10.v3; begin end;
procedure TF10.v4; begin end; procedure TF10.v5; begin end; procedure TF10.v6; begin end; procedure TF10.v7; begin end;
procedure TF10.v8; begin end; procedure TF10.v9; begin end; procedure TF10.v10; begin end; procedure TF10.v11; begin end;
procedure TF10.v12; begin end; procedure TF10.v13; begin end; procedure TF10.v14; begin end; procedure TF10.v15; begin end;
procedure TF10.v16; begin end; procedure TF10.v17; begin end; procedure TF10.v18; begin end;
function TF10.v4C: TOb; begin Result := nil; end;
function TM.dep_004CA538(const V: TVec3): TVec3; begin end;
procedure TX.dep_0088A394(var P: TVec3); begin end;
function TX.dep_004CC5C8: TM; begin Result := nil; end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
procedure dep_00888BDC(B: Byte; var Q: TVec3; const S; I: Integer); begin end;
procedure dep_004A2370(const A, B: TVec3; var R: TVec3); begin end;
procedure TX.sub_0088A56C(N: Integer; A1, A2, Lo, Hi: Single);
var V, P, Q: TVec3; O: TOb;
begin
  if (F10 = nil) and (N <= 0) then Exit;
  dep_0088A394(P);
  while N > 0 do begin
    dep_004A2188(V, Random - 0.5, Random - 0.5, Random - 0.5);
    dep_004A328C(V);
    dep_004A35D4(V, Random * (Hi - Lo) + Lo);
    O := F10.v4C;
    dep_00888BDC(F32, Q, F28, F20);
    dep_004A2370(P, Q, O.F14);
    dep_00888BDC(F32, Q, F24, 0);
    dep_004A2370(V, Q, O.F20);
    if F30 = 1 then
      O.F20 := dep_004CC5C8.dep_004CA538(O.F20);
    O.F30 := A2;
    O.F34 := A1;
    Dec(N);
  end;
end;
end.
