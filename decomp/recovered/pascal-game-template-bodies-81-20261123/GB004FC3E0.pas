unit GB004FC3E0;
interface
type
TRec = record X, Y, Z: Single; end;
TR64 = array[0..15] of Single;
TArr = array[0..0] of TR64;
PArr = ^TArr;
TL = class(TObject) public
  F4, F8, FC: Integer;
  procedure dep_004F83CC(var R: TR64; I: Integer; B, A: Integer; P1: Single);
end;
TS = class(TObject) public
  FPad: array[0..$5B] of Byte; F60: TL; FPad2: array[0..$3F] of Byte; FA4: PArr;
  procedure dep_004FF2F0(const P2: TRec; P3, P4, P5, P6, P7: Integer);
  procedure sub_004FC3E0(A, B: Integer; P1: Single; const P2: TRec; P3, P4, P5, P6, P7: Integer);
end;
var dep_008F5C74: Integer;
function dep_0040BC58(N: Integer): Pointer;
implementation
procedure TL.dep_004F83CC(var R: TR64; I: Integer; B, A: Integer; P1: Single); begin end;
procedure TS.dep_004FF2F0(const P2: TRec; P3, P4, P5, P6, P7: Integer); begin end;
function dep_0040BC58(N: Integer): Pointer; begin Result := nil; end;
procedure TS.sub_004FC3E0(A, B: Integer; P1: Single; const P2: TRec; P3, P4, P5, P6, P7: Integer);
var I: Integer;
begin
  if FA4 = nil then FA4 := dep_0040BC58(F60.FC * 64);
  for I := F60.FC - 1 downto 0 do
    F60.dep_004F83CC(FA4^[I], I, B, A, P1);
  dep_004FF2F0(P2, P3, P4, P5, P6, P7);
  Inc(dep_008F5C74);
end;
end.
