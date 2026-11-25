unit GB0079DF90;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TVec3;
  Pad1: array[0..$F8-$F4-1] of Byte;
  FF8: TVec3;
  function dep_00791F04(I: Integer): Single;
  function dep_00791F28: Single;
end;
TB = class(TObject)
  function dep_0079AF38(I: Integer): TE;
  function dep_0079AF6C: Integer;
end;
TX = class(TObject)
  function sub_0079DF90(const P: TVec3; U: Integer; B: TB): Single;
end;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
implementation
function TE.dep_00791F04(I: Integer): Single; begin Result := 0; end;
function TE.dep_00791F28: Single; begin Result := 0; end;
function TB.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
function TB.dep_0079AF6C: Integer; begin Result := 0; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function TX.sub_0079DF90(const P: TVec3; U: Integer; B: TB): Single;
var E: TE; X, A, D: Single; I: Integer; V: TVec3;
begin
  X := X;
  Result := -3.4E38;
  for I := 0 to B.dep_0079AF6C - 1 do begin
    E := B.dep_0079AF38(I);
    A := E.dep_00791F04(0);
    E.dep_00791F28;
    D := dep_004A3910(P, E.FE8);
    if D > Result then Result := D;
    V := dep_004A2338(E.FE8, dep_004A368C(E.FF8, A / 2));
    D := dep_004A3910(P, V);
    if D > Result then Result := D;
    V := dep_004A2338(E.FE8, dep_004A368C(E.FF8, -A / 2));
    D := dep_004A3910(P, V);
    if D > Result then Result := D;
  end;
end;
end.
