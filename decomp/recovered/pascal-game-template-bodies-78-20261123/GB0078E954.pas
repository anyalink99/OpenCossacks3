unit GB0078E954;
interface
type
TT = record F0: Double; end;
TO1 = class(TObject)
  Pad0: array[0..$178-5] of Byte;
  F178: Single;
  F17C: Integer;
  procedure dep_007CA4F8(N: Integer);
end;
TO2 = class(TObject)
  Pad0: array[0..$1A4-5] of Byte;
  F1A4: Single;
  F1A8: Integer;
  procedure dep_007B2004(N: Integer);
end;
TA1 = array[0..1000] of TO1;
TA2 = array[0..1000] of TO2;
TL1 = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: ^TA1;
  FC: Integer;
  procedure dep_0089DEC0(A, B: Integer);
  procedure dep_0089E560;
end;
TL2 = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: ^TA2;
  FC: Integer;
  procedure dep_0089DEC0(A, B: Integer);
  procedure dep_0089E560;
end;
TV0078E954 = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: TL1;
  F78: TL2;
  function dep_0078E3DC: Pointer;
  procedure sub_0078E954(const T: TT);
end;
function dep_00872DBC(P: Pointer): Double;
implementation
procedure TO1.dep_007CA4F8(N: Integer); begin end;
procedure TO2.dep_007B2004(N: Integer); begin end;
procedure TL1.dep_0089DEC0(A, B: Integer); begin end;
procedure TL1.dep_0089E560; begin end;
procedure TL2.dep_0089DEC0(A, B: Integer); begin end;
procedure TL2.dep_0089E560; begin end;
function TV0078E954.dep_0078E3DC: Pointer; begin Result := nil; end;
function dep_00872DBC(P: Pointer): Double; begin Result := 0; end;
procedure TV0078E954.sub_0078E954(const T: TT);
var D: Single; I, N: Integer; O1: TO1; O2: TO2;
begin
  D := dep_00872DBC(dep_0078E3DC) * T.F0;
  for I := F74.FC - 1 downto 0 do
  begin
    O1 := F74.F8^[I]; O1 := O1;
    O1.F178 := O1.F178 - D;
    if O1.F178 <= 0 then
    begin
      F74.dep_0089DEC0(I, F74.FC - 1);
      F74.dep_0089E560;
      N := O1.F17C;
      if N > 0 then
      begin
        O1.F17C := 0;
        O1.F178 := -1;
        O1.dep_007CA4F8(N - 1);
      end
      else
      begin
        O1.F17C := 0;
        O1.F178 := -1;
      end;
    end;
  end;
  for I := F78.FC - 1 downto 0 do
  begin
    O2 := F78.F8^[I]; O2 := O2;
    O2.F1A4 := O2.F1A4 - D;
    if O2.F1A4 <= 0 then
    begin
      F78.dep_0089DEC0(I, F78.FC - 1);
      F78.dep_0089E560;
      N := O2.F1A8;
      if N >= 0 then
      begin
        O2.F1A8 := -1;
        O2.F1A4 := -1;
        O2.dep_007B2004(N);
      end
      else
      begin
        O2.F1A8 := -1;
        O2.F1A4 := -1;
      end;
    end;
  end;
end;
end.
