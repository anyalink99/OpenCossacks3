unit GB005BBF84;
interface
type
TStates = set of 0..31;
TGS = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  States: TStates;
  Pad1: array[0..$131-$90-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  procedure dep_0088EFE8(S: Byte);
  procedure dep_0088EF90(S: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088F0E0(S: Byte; On: Boolean);
end;
TRCI = record
  Pad0: array[0..$63] of Byte;
  GLStates: TGS;
end;
TItem = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  Pad1: array[0..$24-$11-1] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
end;
TM = class(TObject)
  function dep_00822140(I: Integer): Single;
  function dep_008221B0(I: Integer): Single;
  function dep_00822004: Single;
  function dep_00822014: Single;
end;
TN = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TM;
end;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TN;
  function dep_00425DDC: Integer;
  function dep_00768D30(I: Integer): TItem;
end;
TH = class(TObject)
  function dep_0080FFE0(X, Y: Single): Single;
end;
TVec = array[0..2] of Single;
TBase = class(TObject)
  procedure DoRender(var rci: TRCI; renderSelf, renderChildren: Boolean); virtual;
end;
TV005BBF84 = class(TBase)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$A0-$65-1] of Byte;
  FA0: TC;
  FA4: TH;
  FA8, FAC, FB0, FB4: Single;
  FB8: Single;
  procedure DoRender(var rci: TRCI; renderSelf, renderChildren: Boolean); override;
end;
procedure dep_004AFC6C(Mode: Integer); stdcall;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure TGS.dep_0088EFE8(S: Byte); begin end;
procedure TGS.dep_0088EF90(S: Byte); begin end;
procedure TGS.dep_0088FB78(A, B: Byte); begin end;
procedure TGS.dep_0088F0E0(S: Byte; On: Boolean); begin end;
function TM.dep_00822140(I: Integer): Single; begin Result := 0; end;
function TM.dep_008221B0(I: Integer): Single; begin Result := 0; end;
function TM.dep_00822004: Single; begin Result := 0; end;
function TM.dep_00822014: Single; begin Result := 0; end;
function TC.dep_00425DDC: Integer; begin Result := 0; end;
function TC.dep_00768D30(I: Integer): TItem; begin Result := nil; end;
function TH.dep_0080FFE0(X, Y: Single): Single; begin Result := 0; end;
procedure TBase.DoRender(var rci: TRCI; renderSelf, renderChildren: Boolean); begin end;
procedure dep_004AFC6C(Mode: Integer); stdcall; begin end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TV005BBF84.DoRender(var rci: TRCI; renderSelf, renderChildren: Boolean);
var
  CX, CY, H: Single;
  PM1, PM2: Byte;
  X1, X2, Y1, Y2: Single;
  bCull, bTex, bLight, bBlend, bDepth: Boolean;
  I: Integer;
  V: TVec;
begin
  if F64 and (FA4 <> nil) and (FA0 <> nil) then
  begin
    bCull := 4 in rci.GLStates.States;
    bLight := 8 in rci.GLStates.States;
    bTex := 20 in rci.GLStates.States;
    bBlend := 2 in rci.GLStates.States;
    PM1 := rci.GLStates.F131;
    PM2 := rci.GLStates.F133;
    bDepth := 5 in rci.GLStates.States;
    rci.GLStates.dep_0088EFE8(4);
    rci.GLStates.dep_0088EFE8(8);
    rci.GLStates.dep_0088EFE8(20);
    rci.GLStates.dep_0088FB78(1, 1);
    rci.GLStates.dep_0088EF90(2);
    rci.GLStates.dep_0088EFE8(5);
    dep_004AFC6C(7);
    dep_004AFC9C(FA8, FAC, FB0, FB4);
    for I := 0 to FA0.dep_00425DDC - 1 do
      if FA0.dep_00768D30(I).F10 then
      begin
        X1 := FA0.F18.F40.dep_00822140(FA0.dep_00768D30(I).F24);
        X2 := FA0.F18.F40.dep_00822140(FA0.dep_00768D30(I).F2C);
        Y1 := FA0.F18.F40.dep_008221B0(FA0.dep_00768D30(I).F28);
        Y2 := FA0.F18.F40.dep_008221B0(FA0.dep_00768D30(I).F30);
        CX := (X1 + X2) * 0.5;
        CY := (Y1 + Y2) * 0.5;
        H := FA4.dep_0080FFE0(CX, -CY);
        V[0] := X1 - FA0.F18.F40.dep_00822004 * 0.5;
        V[1] := H + FB8;
        V[2] := Y1 - FA0.F18.F40.dep_00822014 * 0.5;
        dep_004AFE94(V[0], V[1], V[2]);
        V[0] := FA0.F18.F40.dep_00822004 * 0.5 + X2;
        V[1] := H + FB8;
        V[2] := Y1 - FA0.F18.F40.dep_00822014 * 0.5;
        dep_004AFE94(V[0], V[1], V[2]);
        V[0] := FA0.F18.F40.dep_00822004 * 0.5 + X2;
        V[1] := H + FB8;
        V[2] := FA0.F18.F40.dep_00822014 * 0.5 + Y2;
        dep_004AFE94(V[0], V[1], V[2]);
        V[0] := X1 - FA0.F18.F40.dep_00822004 * 0.5;
        V[1] := H + FB8;
        V[2] := FA0.F18.F40.dep_00822014 * 0.5 + Y2;
        dep_004AFE94(V[0], V[1], V[2]);
      end;
    dep_004AFCD4;
    rci.GLStates.dep_0088F0E0(5, bDepth);
    rci.GLStates.dep_0088F0E0(2, bBlend);
    rci.GLStates.dep_0088FB78(PM1, PM2);
    rci.GLStates.dep_0088F0E0(20, bTex);
    rci.GLStates.dep_0088F0E0(8, bLight);
    rci.GLStates.dep_0088F0E0(4, bCull);
    inherited DoRender(rci, renderSelf, renderChildren);
  end;
end;
end.
