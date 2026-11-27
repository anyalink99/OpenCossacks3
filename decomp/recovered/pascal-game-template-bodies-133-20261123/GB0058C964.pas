unit GB0058C964;
{$G+}
interface
uses GC0058C964;
type
TV4 = array[0..3] of Single;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  procedure Outer;
end;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFEAC(V: Pointer); stdcall;
function dep_004A64E4(A: Single): Single;
procedure dep_004A6634(const T: Single; var S, C: Single);
procedure dep_004A6644(const T, R: Single; var S, C: Single);
implementation
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFEAC(V: Pointer); stdcall; begin end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
procedure dep_004A6634(const T: Single; var S, C: Single); begin end;
procedure dep_004A6644(const T, R: Single; var S, C: Single); begin end;
procedure TX.Outer;
var A8, AC: Single;
  procedure sub_0058C964(A, B: Single);
  var Step, R1, R2: Single; V1, V2: TV4; I: Integer;
  begin
    V1[3] := 1;
    V2[3] := 1;
    dep_004AFC6C(5);
    Step := 2 * Pi / F14;
    dep_004A6634(dep_004A64E4(A), V1[1], R1);
    dep_004A6634(dep_004A64E4(B), V2[1], R2);
    for I := 0 to F14 do
    begin
      dep_004A6644(I * Step, R1, V1[2], V1[0]);
      dep_00902E08(I * Step / (2 * Pi), A8 / 2 + 0.5);
      dep_004AFEAC(@V1);
      dep_004A6644(I * Step, R2, V2[2], V2[0]);
      dep_00902E08(I * Step / (2 * Pi), AC / 2 + 0.5);
      dep_004AFEAC(@V2);
    end;
    dep_004AFCD4;
  end;
begin
  sub_0058C964(A8, AC);
end;
end.
