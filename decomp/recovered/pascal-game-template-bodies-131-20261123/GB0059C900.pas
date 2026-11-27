unit GB0059C900;
interface
type
TH = packed record A, B: Byte; end;
PHA = ^THA;
THA = array[0..1000] of TH;
TInfo = record
  F0, F4: PHA;
  R: Byte;
  Full: Boolean;
  Pad: array[$A..$17] of Byte;
  F18: Boolean;
  F1A: SmallInt;
end;
TX = class(TObject)
  function dep_0059B7CC(P2, P3: PHA): Boolean;
  procedure sub_0059C900(const Info: TInfo; var R: Byte);
end;
function dep_0082E02C(P: Pointer): Single;
implementation
function TX.dep_0059B7CC(P2, P3: PHA): Boolean; begin Result := False; end;
function dep_0082E02C(P: Pointer): Single; begin Result := 0; end;
procedure TX.sub_0059C900(const Info: TInfo; var R: Byte);
  procedure dep_0059C810(A, B: Pointer; C: Byte); begin if Self = nil then Exit; end;
var H1, H2, T, D: Single; I, J: Integer; PA, PB: Pointer;
begin
  R := Info.R;
  if not Info.F18 and (Info.F1A > -1) then begin
    H1 := dep_0082E02C(Info.F0);
    H2 := dep_0082E02C(Info.F4);
    T := Sqr(Info.R * 2);
    if dep_0059B7CC(Info.F0, Info.F4) then
      for I := -Info.R to Info.R do
        for J := -Info.R to Info.R do begin
          PA := Pointer(Integer(Info.F0) + I * 2);
          PB := Pointer(Integer(Info.F4) + J * 2);
          D := Sqr(dep_0082E02C(PA) - H1) + Sqr(dep_0082E02C(PB) - H2);
          if not Info.Full or (D <= T) then
            dep_0059C810(PA, PB, Info.F1A);
        end;
  end;
end;
end.
