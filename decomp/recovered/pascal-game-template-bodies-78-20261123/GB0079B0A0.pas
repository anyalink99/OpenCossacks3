unit GB0079B0A0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = class(TObject)
  Pad0: array[0..$DC-5] of Byte;
  FDC: Single;
  procedure dep_007B4F58(B: Boolean; var R: TVec3);
end;
TX = class(TObject)
  function dep_0079AF38(I: Integer): TE;
  function dep_0079AF6C: Integer;
  procedure dep_0079AF04(I, J: Integer);
  procedure sub_0079B0A0(V: TVec3);
end;
var dep_008FC308: Pointer;
procedure dep_004A3C30(const V: TVec3; var R: TVec3; A: Single);
procedure dep_0050E688(A: TVec3; M: Pointer; const B: TVec3; var R: TVec3);
function dep_004A2504(A: TVec3; M: Pointer): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
implementation
procedure TE.dep_007B4F58(B: Boolean; var R: TVec3); begin end;
function TX.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
function TX.dep_0079AF6C: Integer; begin Result := 0; end;
procedure TX.dep_0079AF04(I, J: Integer); begin end;
procedure dep_004A3C30(const V: TVec3; var R: TVec3; A: Single); begin end;
procedure dep_0050E688(A: TVec3; M: Pointer; const B: TVec3; var R: TVec3); begin end;
function dep_004A2504(A: TVec3; M: Pointer): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
procedure TX.sub_0079B0A0(V: TVec3);
var M: Pointer; I, J: Integer; E: TE; D, A, P: TVec3;
begin
  M := dep_008FC308;
  dep_004A3C30(V, D, Pi / 2);
  for I := dep_0079AF6C - 1 downto 0 do begin
    E := dep_0079AF38(I);
    E.dep_007B4F58(True, P);
    dep_0050E688(P, M, D, A);

    E.FDC := dep_004A29D0(dep_004A2504(A, M), D);
  end;
  for I := 0 to dep_0079AF6C - 2 do
    for J := I + 1 to dep_0079AF6C - 1 do
      if dep_0079AF38(I).FDC > dep_0079AF38(J).FDC then
        dep_0079AF04(I, J);
end;
end.
