unit GB0056DCC0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TVec3 = record X, Y, Z: Single; end;
TP8 = procedure(P, V: Pointer; FX, FY, FZ, TX, TY, TZ: Single); stdcall;
TP0 = procedure; stdcall;
TX = class(TObject)
  procedure dep_00515E98(var A, B, C, D: TVec4);
  procedure dep_005165A8;
  procedure sub_0056DCC0;
end;
implementation
uses GC0056DCC0pv;
procedure TX.dep_00515E98(var A, B, C, D: TVec4); begin end;
procedure TX.dep_005165A8; begin end;
procedure dep_0056D890(const A: TVec4; var R: TVec3); begin end;
procedure TX.sub_0056DCC0;
var A, B, C, D: TVec4; E, F, G, H: TVec3;
begin
  dep_00515E98(A, B, C, D);
  dep_0056D890(A, E);
  dep_0056D890(B, F);
  dep_0056D890(C, G);
  dep_0056D890(D, H);
  dep_00903238(@E, @F, G.X, G.Y, G.Z, H.X, H.Y, H.Z);
  dep_005165A8;
  dep_00903100;
end;
end.