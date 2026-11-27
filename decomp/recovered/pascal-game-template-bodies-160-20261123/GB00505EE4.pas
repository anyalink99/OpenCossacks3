unit GB00505EE4;
{$G+}
interface
uses Classes, GC00505EE4;
type
PAffineVector = ^TAffineVector;
TMatrix = array[0..3] of TVector;
TAL = class(TObject)
  procedure dep_004A9E64(I: Integer; const V: TAffineVector);
  function dep_004A9D98(I: Integer): TAffineVector;
end;
TC004F57F8 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TAL;
  F10: TAL;
  constructor dep_004F7318;
  procedure dep_004F7ABC(V: TAL);
  procedure dep_004F7AC8(V: TAL);
end;
TBO = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TMatrix;
end;
TVB = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  function dep_V50(X: Integer): TBO; virtual;
end;
TD8 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TVB;
end;
T1C = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: TD8;
end;
T30 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: T1C;
end;
TCnt = class(TAL)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TRec8 = record A: Integer; B: Integer; end;
TA8 = array[0..0] of TRec8;
PA8 = ^TA8;
TPA8 = array[0..0] of PA8;
PPA8 = ^TPA8;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TCnt;
  F10: TCnt;
  Pad1: array[0..$30-$14-1] of Byte;
  F30: T30;
  Pad2: array[0..$64-$34-1] of Byte;
  F64: PPA8;
  Pad3: array[0..$70-$68-1] of Byte;
  F70: Integer;
  Pad4: array[0..$7C-$74-1] of Byte;
  F7C: TList;
  procedure sub_00505EE4;
end;
procedure dep_004A22D8(var V: TVector; const A: TAffineVector);
procedure dep_004A227C(var V: TVector; const A: TAffineVector; W: Single);
procedure dep_004A50B8(var M: TMatrix);
function dep_004A4814(const V: TVector; const M: TMatrix): TVector;
implementation
{$R-}
procedure TAL.dep_004A9E64(I: Integer; const V: TAffineVector); begin end;
function TAL.dep_004A9D98(I: Integer): TAffineVector; begin end;
constructor TC004F57F8.dep_004F7318; begin end;
procedure TC004F57F8.dep_004F7ABC(V: TAL); begin end;
procedure TC004F57F8.dep_004F7AC8(V: TAL); begin end;
procedure TVB.V00; begin end;
procedure TVB.V04; begin end;
procedure TVB.V08; begin end;
procedure TVB.V0C; begin end;
procedure TVB.V10; begin end;
procedure TVB.V14; begin end;
procedure TVB.V18; begin end;
procedure TVB.V1C; begin end;
procedure TVB.V20; begin end;
procedure TVB.V24; begin end;
procedure TVB.V28; begin end;
procedure TVB.V2C; begin end;
procedure TVB.V30; begin end;
procedure TVB.V34; begin end;
procedure TVB.V38; begin end;
procedure TVB.V3C; begin end;
procedure TVB.V40; begin end;
procedure TVB.V44; begin end;
procedure TVB.V48; begin end;
procedure TVB.V4C; begin end;
function TVB.dep_V50(X: Integer): TBO; begin Result := nil; end;
procedure dep_004A22D8(var V: TVector; const A: TAffineVector); begin end;
procedure dep_004A227C(var V: TVector; const A: TAffineVector; W: Single); begin end;
procedure dep_004A50B8(var M: TMatrix); begin end;
function dep_004A4814(const V: TVector; const M: TMatrix): TVector; begin end;
procedure TX.sub_00505EE4;
var I, J, K: Integer; MO: TC004F57F8; B: TBO; M: TMatrix; V: TVector;
begin
  for I := 0 to F7C.Count - 1 do
    TObject(F7C[I]).Free;
  F7C.Clear;
  for J := 0 to F70 - 1 do begin
    MO := TC004F57F8.dep_004F7318;
    F7C.Add(MO);
    MO.dep_004F7ABC(FC);
    MO.dep_004F7AC8(F10);
    for I := 0 to FC.F8 - 1 do begin
      K := F64[I][J].A;
      B := F30.F1C.FD8.FC.dep_V50(K);
      dep_004A22D8(V, FC.dep_004A9D98(I));
      M := B.F20;
      dep_004A50B8(M);
      V := dep_004A4814(V, M);
      MO.FC.dep_004A9E64(I, PAffineVector(@V)^);
      dep_004A227C(V, F10.dep_004A9D98(I), 0);
      M := B.F20;
      M[3] := dep_008F4B34;
      dep_004A50B8(M);
      V := dep_004A4814(V, M);
      MO.F10.dep_004A9E64(I, PAffineVector(@V)^);
    end;
  end;
end;
end.
