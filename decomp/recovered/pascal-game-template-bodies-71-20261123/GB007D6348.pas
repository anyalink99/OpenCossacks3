unit GB007D6348;
{$G+}
interface
uses GC007D6348;
type
TV007D6348 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TVec;
  Pad1: array[0..27] of Byte;
  F48: Boolean;
  procedure sub_007D6348(P1, P2, P3, P4: TVec);
end;
function dep_004A29D0(const A, B: TVec): Single;
function dep_004A2504(const A, B: TVec): TVec;
function dep_004A3264(const A: TVec): Single;
function dep_004A31FC(const A: TVec): Single;
function dep_004A27A4(const A, B: TVec; S: Single): TVec;
implementation
function dep_004A29D0(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_004A3264(const A: TVec): Single; begin Result := 0; end;
function dep_004A31FC(const A: TVec): Single; begin Result := 0; end;
function dep_004A27A4(const A, B: TVec; S: Single): TVec; begin Result.X := 0; end;
procedure TV007D6348.sub_007D6348(P1, P2, P3, P4: TVec);
var T1, T2: TVec;
begin
  if F48 then
    if Abs(dep_004A29D0(P4, dep_008F4A74)) <= 0.34 then begin
      T1 := dep_004A2504(P2, P1);
      T1.Y := 0;
      if dep_004A3264(T1) >= dep_008F5CC4 then begin
        T2 := dep_004A2504(F20, P1);
        T2.Y := 0;
        if dep_004A29D0(T2, P4) <= 0 then begin
          T2 := dep_004A2504(P3, P1);
          T2.Y := 0;
          P4.Y := 0;
          F20 := dep_004A27A4(F20, P4, dep_004A31FC(T1) - dep_004A31FC(T2));
        end;
      end;
    end;
end;
end.
