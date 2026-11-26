unit GB006D5C0C;
interface
type
TVec4 = record
  X, Y, Z, W: Single;
end;
TMat = record
  R: array[0..3] of TVec4;
end;
THold = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  V: TVec4;
end;
TParm = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TN = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: THold;
  F48: THold;
  F4C: THold;
  F50: TParm;
end;
TOpt = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
end;
TP = class(TObject)
  procedure Outer;
end;
implementation
function dep_004C9D90(N: TObject): Integer; begin Result := 0; end;
function dep_004C9D70(N: TObject; I: Integer): TN; begin Result := nil; end;
function dep_004CA574(N: TN): TVec4; begin end;
procedure dep_004A36F8(const V: TVec4; var R: TVec4; S: Single); begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure dep_004C9DF0(N: TN; K: Integer); begin end;
function dep_004CC268(P: TP): TMat; begin end;
function dep_004A405C(const A, B: TMat): TMat; begin end;
procedure dep_004CA110(N: TN; const M: TMat); begin end;
procedure TP.Outer;
var PM: TMat; Opt: TOpt;
  procedure sub_006D5C0C(Node: TObject);
  var I: Integer; N: TN; M: TMat;
  begin
    for I := 1 to dep_004C9D90(Node) - 1 do
    begin
      N := dep_004C9D70(Node, I);
      dep_004A36F8(dep_004CA574(N), M.R[0], N.F50.F1C);
      dep_004A36F8(N.F4C.V, M.R[1], N.F50.F20);
      dep_004A36F8(N.F48.V, M.R[2], N.F50.F24);
      dep_004A229C(M.R[3], N.F44.V);
      dep_004C9DF0(N, 0);
      dep_004CA110(N, dep_004A405C(dep_004A405C(dep_004CC268(Self), PM), M));
      if Opt.F10 then
        sub_006D5C0C(N);
    end;
  end;
begin
  Opt := nil;
  sub_006D5C0C(nil);
end;
end.
