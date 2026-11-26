unit GB004CB524;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TMatrix = array[0..3] of TVec4;
TN = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TVec4;
  procedure dep_00890B8C;
end;
T70 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Single;
end;
TV004CB524 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TN;
  F4C: TN;
  Pad1: array[0..31] of Byte;
  F70: T70;
  F74: Boolean;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  procedure v27; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v29; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v31; virtual; abstract;
  procedure v32; virtual; abstract;
  procedure v33; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v35; virtual; abstract;
  procedure v36; virtual; abstract;
  procedure v37; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v39; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v41; virtual; abstract;
  procedure VA8; virtual; abstract;
  procedure M(A: Single);
end;
function dep_004A64B8(X: Extended): Single;
function dep_004A4040(const Axis: TVec4; Angle: Single): TMatrix;
function dep_004A4814(const V: TVec4; const M: TMatrix): TVec4;
function dep_004A65BC(A: Single): Single;
implementation
procedure TN.dep_00890B8C; begin end;
function dep_004A64B8(X: Extended): Single; begin Result := 0; end;
function dep_004A4040(const Axis: TVec4; Angle: Single): TMatrix; begin end;
function dep_004A4814(const V: TVec4; const M: TMatrix): TVec4; begin end;
function dep_004A65BC(A: Single): Single; begin Result := 0; end;
procedure TV004CB524.M(A: Single);
var R: Single; Mx: TMatrix;
begin
  if A <> F70.F20 then
  begin
    F74 := True;
    R := dep_004A64B8(F70.F20 - A);
    Mx := dep_004A4040(F4C.F1C, R);
    F4C.F1C := dep_004A4814(F4C.F1C, Mx);
    F4C.dep_00890B8C;
    F48.F1C := dep_004A4814(F48.F1C, Mx);
    F48.dep_00890B8C;
    VA8;
    F74 := False;
    F70.F20 := dep_004A65BC(A);
  end;
end;
end.
