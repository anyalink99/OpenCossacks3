unit GB0088D1C8;
{$G+}
interface
uses GC0088D1C8;
type
TV3 = array[0..2] of Single;
TMat = array[0..3, 0..3] of Single;
TD004A9B84 = class(TObject)
  F4: Integer;
  F8: Integer;
  constructor dep_004A9B84;
  procedure dep_004A9C10(const V: TV3);
  procedure dep_004A9F20(const M: TMat);
  procedure dep_004A95B4(P: Integer);
end;
TC004A89AC = class(TD004A9B84) end;
TX = class(TObject)
  Pad0: array[0..$9C-5] of Byte;
  F9C: Single;
  Pad1: array[0..$BC-$A0-1] of Byte;
  FBC: TV3;
  FC8: TV3;
  FD4: TV3;
  FE0: TD004A9B84;
  FE4: TD004A9B84;
  FE8: Single;
  FEC: Single;
  procedure dep_0088C634;
  procedure sub_0088D1C8;
end;
procedure dep_004AFBBC(PName: Cardinal; Params: Pointer); stdcall;
procedure dep_004A6634(T: Single; var A, B: Single);
function dep_004A27D0(const P, Q: TV3; A, B: Single): TV3;
function dep_004A3F34(const P: TV3; A: Single): TMat;
implementation
constructor TD004A9B84.dep_004A9B84; begin end;
procedure TD004A9B84.dep_004A9C10(const V: TV3); begin end;
procedure TD004A9B84.dep_004A9F20(const M: TMat); begin end;
procedure TD004A9B84.dep_004A95B4(P: Integer); begin end;
procedure TX.dep_0088C634; begin end;
procedure dep_004AFBBC(PName: Cardinal; Params: Pointer); stdcall; begin end;
procedure dep_004A6634(T: Single; var A, B: Single); begin end;
function dep_004A27D0(const P, Q: TV3; A, B: Single): TV3; begin end;
function dep_004A3F34(const P: TV3; A: Single): TMat; begin end;
procedure TX.sub_0088D1C8;
var S0, S4, A, B: Single; M: TMat; I: Integer;
begin
  dep_0088C634;
  dep_004AFBBC($BA6, @M);
  A := Sqrt(FE8) * F9C;
  B := Sqr(F9C) / A;
  for I := 0 to 2 do begin
    FBC[I] := M[I][0] * A;
    FC8[I] := M[I][1] * B;
    FD4[I] := M[I][2];
  end;
  FE0 := TC004A89AC.dep_004A9B84;
  for I := 0 to 3 do begin
    dep_004A6634(I * dep_008F4BEC + dep_008F4BF0, S0, S4);
    FE0.dep_004A9C10(dep_004A27D0(FBC, FC8, S4, S0));
  end;
  if FEC <> 0 then begin
    M := dep_004A3F34(FD4, -FEC);
    FE0.dep_004A9F20(M);
  end;
  FE4 := TC004A89AC.dep_004A9B84;
  FE4.dep_004A95B4(FE0.F8);
end;
end.
