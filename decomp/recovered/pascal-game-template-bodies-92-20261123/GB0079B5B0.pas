// symbol=GB0079B5B0.TX.sub_0079B5B0 keep=@TX.sub_0079B5B0
unit GB0079B5B0;
interface
type
  TVec = record X, Y, Z: Single; end;
  TF10C = class(TObject)
    function dep_0084B714(const A, B: TVec; F: Single; var H, N: TVec): Byte;
  end;
  TObj = class(TObject)
    Pad0: array[0..$10C-4-1] of Byte;
    F10C: TF10C;
  end;
  TX = class(TObject)
    F4: Integer;
    function sub_0079B5B0(O: TObj; P: TVec; B: TVec; F: Single; var R: TVec): Byte;
  end;
function dep_004A368C(const V: TVec; S: Single): TVec;
function dep_004A2338(const A, B: TVec): TVec;
implementation
function TF10C.dep_0084B714(const A, B: TVec; F: Single; var H, N: TVec): Byte; begin Result := 0; end;
function dep_004A368C(const V: TVec; S: Single): TVec; begin Result := V; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result := A; end;
function TX.sub_0079B5B0(O: TObj; P: TVec; B: TVec; F: Single; var R: TVec): Byte;
var SA: Pointer absolute Self; H, N, Cur: TVec; K: Byte;
  procedure dep_0079B4C8;
  begin
    F4 := Result;
    R.X := 0;
  end;
begin
  R := P;
  Cur := P;
  Result := 0;
  repeat
    K := O.F10C.dep_0084B714(Cur, B, F, H, N);
    if K = 1 then
    begin
      R := H;
      Result := 1;
      dep_0079B4C8;
      Exit;
    end
    else if K = 2 then
    begin
      Result := 2;
      Cur := dep_004A2338(N, dep_004A368C(B, 0.005));
    end
    else
      R := Cur;
  until K = 0;
  Result := 0;
  dep_0079B4C8;
end;
end.
