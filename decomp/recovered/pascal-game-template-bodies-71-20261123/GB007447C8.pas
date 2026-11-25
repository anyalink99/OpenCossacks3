//sym TV007447C8.sub_007447C8
//extra u/gc7447c8.pas
unit GB007447C8;
{$G+}
interface
uses GC007447C8;
type
TVec = record X, Y, Z: Single; end;
TV007447C8 = class(TObject)
  Pad0: array[0..263] of Byte;
  F10C: Single;
  Pad1: array[0..35] of Byte;
  F134: TVec;
  F140: TVec;
  function sub_007447C8(const A, B: TVec; const P3: TVec; var P4: TVec): Boolean;
end;
function dep_004A368C(const A: TVec; S: Single): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_004A3B34(const A, B: TVec; S: Single): TVec;
procedure dep_004A5B0C(const A, B, C, D: TVec; var E, F: TVec);
function dep_004A3910(const A, B: TVec): Single;
implementation
function dep_004A368C(const A: TVec; S: Single): TVec; begin Result.X := 0; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_004A3B34(const A, B: TVec; S: Single): TVec; begin Result.X := 0; end;
procedure dep_004A5B0C(const A, B, C, D: TVec; var E, F: TVec); begin end;
function dep_004A3910(const A, B: TVec): Single; begin Result := 0; end;
function TV007447C8.sub_007447C8(const A, B: TVec; const P3: TVec; var P4: TVec): Boolean;
var D: Single; Prev, Cur, Hit, N, Far: TVec; I: Integer;
begin
  Result := False;
  Far := dep_004A2338(F134, dep_004A368C(F140, 10000));
  for I := 32 downto 0 do begin
    Cur := dep_004A3B34(A, B, dep_008F4BE8 / 32 * I);
    Cur := dep_004A368C(Cur, F10C);
    Cur := dep_004A2338(Cur, P3);
    if I <> 32 then begin
      dep_004A5B0C(Prev, Cur, F134, Far, Hit, N);
      D := dep_004A3910(Hit, N);
      if 0.02 > D then begin
        Result := True;
        P4 := Hit;
        Exit;
      end;
    end;
    Prev := Cur;
  end;
end;
end.
