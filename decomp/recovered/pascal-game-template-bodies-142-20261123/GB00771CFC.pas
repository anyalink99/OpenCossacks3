unit GB00771CFC;
interface
type
TOb = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Single;
  FA4: Single;
  FA8: Single;
  FAC: Single;
end;
TS = class(TObject)
  Pad0: array[0..$188-5] of Byte;
  F188: TOb;
  Pad1: array[0..$204-$18C-1] of Byte;
  F204: Integer;
  F208: Integer;
  procedure sub_00771CFC(P2, P3, A, B: Integer; var R: Integer);
end;
function dep_004A6D18(A, B: Integer): Integer;
procedure dep_004AFDA4(L, R, B, T, N, F: Double); stdcall;
implementation
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
procedure dep_004AFDA4(L, R, B, T, N, F: Double); stdcall; begin end;
procedure TS.sub_00771CFC(P2, P3, A, B: Integer; var R: Integer);
var
  Z, K: Single;
  W: Integer;
  O: TOb;
begin
  W := dep_004A6D18(F204, F208);
  K := 0.2;
  O := F188;
  O.FA8 := O.FA0 * 2 * B / (dep_004A6D18(P3, A) * 25.4) * O.FAC;
  Z := O.FA8 + O.FA4;
  dep_004AFDA4(-W / 2 + K, W / 2 - K, -W / 2 + K, W / 2 - K, O.FA8, Z);
  R := 0;
end;
end.
