// symbol=GB0053D314.sub_0053D314 keep=@Outer
unit GB0053D314;
interface
type
  TObj = class(TObject)
    Pad0: array[0..$38-4-1] of Byte;
    F38: Integer;
    Pad1: array[0..$48-$3C-1] of Byte;
    F48: Integer;
  end;
function dep_004A6A5C(V: Single): Integer;
procedure Outer(P0, P1, P2, P3, P4, P5, P6, P7, P8: Integer; Mode: Byte); stdcall;
implementation
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
procedure Outer(P0, P1, P2, P3, P4, P5, P6, P7, P8: Integer; Mode: Byte); stdcall;
var S: string;
  function sub_0053D314(P: TObj): Single;
  var N, I: Integer;
  begin
    N := 1;
    for I := 1 to Length(S) do
      if S[I] = #13 then Inc(N);
    case Mode of
      0: Result := 0;
      2: Result := (P.F48 + P.F38) * N - P.F38;
    else
      Result := dep_004A6A5C(((P.F48 + P.F38) * N - P.F38) * 0.5);
    end;
  end;
begin
  sub_0053D314(nil);
end;
end.
