unit GB005F3D70;
interface
type
TR = record A, B, C, D: Single; end;
T1B0 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  function dep_004AA220(I: Integer): TR;
end;
TB = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad1: array[0..$B8-$B0-1] of Byte;
  FB8: Integer;
  FBC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad1: array[0..$1B0-$B0-1] of Byte;
  F1B0: T1B0;
  procedure sub_005F3D70(B: TB);
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A6B30(A, B, C: Single): Boolean;
implementation
function T1B0.dep_004AA220(I: Integer): TR; begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A6B30(A, B, C: Single): Boolean; begin Result := False; end;
procedure TX.sub_005F3D70(B: TB);
var Z1, Z2, Y2, Y1: Integer; I, X: Integer;
begin
  for I := F1B0.F8 - 1 downto 0 do
    case dep_004A6A5C(F1B0.dep_004AA220(I).D) of
      0: begin
        X := dep_004A6A5C(F1B0.dep_004AA220(I).A);
        Y1 := dep_004A6A5C(F1B0.dep_004AA220(I).B);
        Z1 := dep_004A6A5C(F1B0.dep_004AA220(I).C);
        if dep_004A6B30(B.FBC, X, Y1) then
          if B.FB8 < Z1 then B.FB8 := Z1;
      end;
      1: begin
        X := dep_004A6A5C(F1B0.dep_004AA220(I).A);
        Y2 := dep_004A6A5C(F1B0.dep_004AA220(I).B);
        Z2 := dep_004A6A5C(F1B0.dep_004AA220(I).C);
        if dep_004A6B30(B.FB8, X, Y2) then
          if B.FBC < Z2 then B.FBC := Z2;
      end;
      2: begin
        X := dep_004A6A5C(F1B0.dep_004AA220(I).A);
        Y1 := dep_004A6A5C(F1B0.dep_004AA220(I).B);
        Z1 := dep_004A6A5C(F1B0.dep_004AA220(I).C);
        if dep_004A6B30(B.FBC, X, Y1) then
          if B.FB8 + B.FA8 > Z1 then B.FB8 := Z1 - B.FA8;
      end;
      3: begin
        X := dep_004A6A5C(F1B0.dep_004AA220(I).A);
        Y2 := dep_004A6A5C(F1B0.dep_004AA220(I).B);
        Z2 := dep_004A6A5C(F1B0.dep_004AA220(I).C);
        if dep_004A6B30(B.FB8, X, Y2) then
          if B.FBC + B.FAC > Z2 then B.FBC := Z2 - B.FAC;
      end;
    end;
  if B.FB8 < 0 then B.FB8 := 0
  else if B.FB8 + B.FA8 > FA8 then B.FB8 := FA8 - B.FA8;
  if B.FBC < 0 then B.FBC := 0
  else if B.FBC + B.FAC > FAC then B.FBC := FAC - B.FAC;
end;
end.
