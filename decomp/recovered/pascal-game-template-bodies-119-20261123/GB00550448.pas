unit GB00550448;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVecArr = array[0..100000] of TVec3;
PVecArr = ^TVecArr;
TPVecArr = array[0..100000] of PVecArr;
PPVecArr = ^TPVecArr;
TFace = record V: array[0..2] of Integer; T: array[0..5] of Integer; end;
TFaceArr = array[0..100000] of TFace;
PFaceArr = ^TFaceArr;
TFV = record P: TVec3; N: Integer; end;
TFrame = record Name: array[0..15] of Char; V: array[0..81919] of TFV; end;
PFrame = ^TFrame;
THdr = record H0, H1, H2, H3, H4, H5, H6, H7, H8, H9, H10, H11, H12, H13, H14, H15, H16: Integer; end;
TTri = record V: array[0..2] of Integer; T: array[0..2] of Integer; end;
TST = record S, T: Integer; end;
TS = class(TObject)
  function V0: Int64; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buf; Count: Integer): Integer; virtual;
  function dep_00427C64: Int64;
end;
T18 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Pointer;
  procedure dep_004A95B4(I: Integer);
  function dep_004A967C: Integer;
end;
TX = class(TObject)
  F4, F8, FC: Integer;
  F10: PChar;
  F14: Integer;
  F18: T18;
  F1C: PPVecArr;
  F20: PFaceArr;
  procedure sub_00550448(S: TS);
end;
function dep_0040C138(const S: AnsiString): AnsiString;
implementation
function TS.V0: Int64; begin Result := 0; end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.Read(var Buf; Count: Integer): Integer; begin Result := 0; end;
function TS.dep_00427C64: Int64; begin Result := 0; end;
procedure T18.dep_004A95B4(I: Integer); begin end;
function T18.dep_004A967C: Integer; begin Result := 0; end;
function dep_0040C138(const S: AnsiString): AnsiString; begin Result := S; end;
procedure TX.sub_00550448(S: TS);
var SA: Pointer absolute S; I: Integer; Str: AnsiString; PF: PFrame; A, B: Integer;
  H: THdr; Tri: TTri; ST: array[0..81919] of TST; Skins: array[0..31] of array[0..63] of Char;
  Buf: array[0..$140000] of Byte;
  E, Sz, J: Integer;
begin
  with Tri do begin
  S.Read(H, SizeOf(H));
  F4 := H.H10;
  F8 := H.H6;
  FC := H.H8;
  E := H.H8 * 36;
  A := H.H10 * 4;
  B := H.H6 * 12;
  Sz := A + E + B * H.H10;
  if F10 = nil then begin
    F14 := Sz;
    GetMem(F10, F14);
  end else if Sz > F14 then begin
    F14 := Sz;
    ReallocMem(F10, F14);
  end;
  F20 := Pointer(F10);
  F1C := Pointer(F10 + E);
  for I := 0 to H.H10 - 1 do
    F1C^[I] := Pointer(F10 + E + A + I * B);
  S.Read(Skins, H.H5 shl 6);
  S.Read(ST, H.H7 shl 3);
  for I := 0 to H.H8 - 1 do begin
    S.Read(Tri, $18);
    with F20^[I] do begin
      V[0] := Tri.V[2];
      V[1] := Tri.V[1];
      V[2] := Tri.V[0];
      T[0] := ST[Tri.T[2]].S;
      T[1] := ST[Tri.T[2]].T;
      T[2] := ST[Tri.T[1]].S;
      T[3] := ST[Tri.T[1]].T;
      T[4] := ST[Tri.T[0]].S;
      T[5] := ST[Tri.T[0]].T;
    end;
  end;
  for I := 0 to H.H10 - 1 do begin
    PF := @Buf;
    S.Read(PF^, H.H4);
    Str := dep_0040C138(string(PF^.Name));
    if Copy(Str, Length(Str) - 1, 1)[1] in ['0'..'9'] then
      Str := Copy(Str, 1, Length(Str) - 2)
    else
      Str := Copy(Str, 1, Length(Str) - 1);
    for J := 0 to H.H6 - 1 do
      F1C^[I]^[J] := PF^.V[J].P;
  end;
  if S.dep_00427C64 < S.V0 then begin
    F18.dep_004A95B4(H.H6);
    S.Read(F18.F24^, F18.dep_004A967C);
  end;
  end;
end;
end.
