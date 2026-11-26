unit GB004FC468;
interface
type
TMat = array[0..15] of Single;
TMatArr = array[0..1000] of TMat;
PMatArr = ^TMatArr;
TM = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_004F83CC(var R: TMat; I: Integer; A, B: Integer; S: Single);
end;
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TM;
  Pad64: array[$64..$A3] of Byte;
  FA4: PMatArr;
  procedure dep_004FF2F0(const A5: TMat; A6, A7, A8, A9, A10: Integer);
  procedure sub_004FC468(P1, P2, A1, A2: Integer; A3, A4: Single; const A5: TMat; A6, A7, A8, A9, A10: Integer);
end;
var dep_008F5C78: Integer;
function dep_0040BC58(Size: Integer): Pointer;
procedure dep_004A2C34(const A, B: TMat; var C: TMat; S: Single);
implementation
procedure TM.dep_004F83CC(var R: TMat; I: Integer; A, B: Integer; S: Single); begin end;
procedure TX.dep_004FF2F0(const A5: TMat; A6, A7, A8, A9, A10: Integer); begin end;
function dep_0040BC58(Size: Integer): Pointer; begin Result := nil; end;
procedure dep_004A2C34(const A, B: TMat; var C: TMat; S: Single); begin end;
procedure TX.sub_004FC468(P1, P2, A1, A2: Integer; A3, A4: Single; const A5: TMat; A6, A7, A8, A9, A10: Integer);
var T1, T2: TMat; I: Integer;
begin
  if FA4 = nil then FA4 := dep_0040BC58(F60.FC * 64);
  for I := F60.FC - 1 downto 0 do begin
    F60.dep_004F83CC(T1, I, A1, A2, A3);
    F60.dep_004F83CC(T2, I, P1, P2, A3);
    dep_004A2C34(T1, T2, FA4^[I], A4);
  end;
  dep_004FF2F0(A5, A6, A7, A8, A9, A10);
  Inc(dep_008F5C78);
end;
end.
