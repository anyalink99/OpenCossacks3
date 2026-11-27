unit GB005D90C8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = record A: array[0..3] of Single; end;
TEv = procedure(X, Z: Single; var H: Single) of object;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_004A9D98(I: Integer): TVec3;
end;
TG = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TR;
  F20: TR;
  F30: TL;
  F34: Single;
end;
TF = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TEv;
  Pad1: array[0..51] of Byte;
  FFC: TR;
  procedure dep_005D8454(X, Z: Single; var H: Single);
end;
TX = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TF;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: Single;
  F24: Single;
  F28: Single;
  function dep_005D9008(P: TObject): TG;
  procedure M(P1, P2: TObject);
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
function dep_004A7F04(const V: TVec3; const R: TR): Boolean;
function dep_004A3910(const A, B: TVec3): Single;
function dep_00439FBC(X: Extended): Integer;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function TL.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TF.dep_005D8454(X, Z: Single; var H: Single); begin end;
function TX.dep_005D9008(P: TObject): TG; begin Result := nil; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
function dep_004A7F04(const V: TVec3; const R: TR): Boolean; begin Result := False; end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_00439FBC(X: Extended): Integer; begin Result := 0; end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.M(P1, P2: TObject);
var Ev: TEv; I, N: Integer; T1, T2: Single; J: Integer; G: TG;
  V20, V2C, V38, V44, V50, V5C, V68, V74, V80: TVec3;
begin
  if Assigned(F18.FC0) then Ev := F18.FC0 else Ev := F18.dep_005D8454;
  G := dep_005D9008(P2);
  for I := 0 to G.F30.F8 - 2 do begin
    V20 := dep_004A2504(G.F30.dep_004A9D98(I + 1), G.F30.dep_004A9D98(I));
    V2C := dep_004A3308(dep_004A3C30(V20, Pi / 2));
    V38 := dep_004A3308(dep_004A3C30(V20, -Pi / 2));
    V44 := dep_004A2338(G.F30.dep_004A9D98(I), dep_004A368C(V2C, F20 * G.F34));
    V50 := dep_004A2338(G.F30.dep_004A9D98(I + 1), dep_004A368C(V2C, F20 * G.F34));
    V5C := dep_004A2338(G.F30.dep_004A9D98(I), dep_004A368C(V38, F20 * G.F34));
    V68 := dep_004A2338(G.F30.dep_004A9D98(I + 1), dep_004A368C(V38, F20 * G.F34));
    if not (dep_004A7F04(V44, F18.FFC) or dep_004A7F04(V68, F18.FFC)) then Continue;
    begin
      dep_004AFC6C(5);
      N := dep_00439FBC(dep_004A3910(G.F30.dep_004A9D98(I + 1), G.F30.dep_004A9D98(I)) / F28);
      for J := 0 to N do begin
        V74 := dep_004A2C00(V44, V50, J / N);
        V80 := dep_004A2C00(V5C, V68, J / N);
        if F1C then begin
          Ev(V74.X, V74.Z, T1);
          Ev(V80.X, V80.Z, T2);
          T1 := T1 + F24;
          T2 := T2 + F24;
        end else begin
          T1 := F24;
          T2 := F24;
        end;
        dep_004AFCA4(@G.F20);
        dep_004AFE94(V74.X, T1, V74.Z);
        dep_004AFCA4(@G.F10);
        dep_004AFE94(V80.X, T2, V80.Z);
      end;
      dep_004AFCD4;
    end;
  end;
end;
end.
