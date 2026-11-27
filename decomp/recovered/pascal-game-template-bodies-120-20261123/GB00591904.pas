unit GB00591904;
interface
type
PCl = ^TCl;
TCl = record
  Pad0: array[0..$24-1] of Byte;
  F24: Word;
  F26: Word;
  Pad1: array[0..$30-$28-1] of Byte;
  F30: Single;
  F34: Byte;
end;
TB8 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00590364(I: Integer): PCl;
end;
TX = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: TB8;
  Pad1: array[0..$EC-$BC-1] of Byte;
  FEC: array[0..3, 0..99] of array of Word;
  procedure sub_00591904;
end;
function dep_004A6E54(V, A, B: Integer): Integer;
function dep_004A6A5C(X: Single): Integer;
implementation
function TB8.dep_00425DDC: Integer; begin Result := 0; end;
function TB8.dep_00590364(I: Integer): PCl; begin Result := nil; end;
function dep_004A6E54(V, A, B: Integer): Integer; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure TX.sub_00591904;
var C, D: Integer; A, B, E: Integer;
begin
  for A := 0 to 3 do
    for B := 0 to 99 do
      FEC[A, B] := nil;
  for C := 0 to FB8.dep_00425DDC - 1 do begin
    FB8.dep_00590364(C).F26 := dep_004A6A5C(dep_004A6E54(FB8.dep_00590364(C).F26, 0, 99));
    FB8.dep_00590364(C).F24 := dep_004A6A5C(dep_004A6E54(FB8.dep_00590364(C).F24, 0, 99));
    for B := dep_004A6A5C(FB8.dep_00590364(C).F24) to dep_004A6A5C(FB8.dep_00590364(C).F26) do begin
      A := FB8.dep_00590364(C).F34;
      D := Length(FEC[A, B]);
      SetLength(FEC[A, B], D + 1);
      FEC[A, B][D] := C;
    end;
  end;
  for A := 0 to 3 do
    for B := 0 to 99 do
      for C := 0 to Length(FEC[A, B]) - 1 do
        for E := 0 to Length(FEC[A, B]) - 2 - C do
          if FB8.dep_00590364(FEC[A, B][E]).F30 > FB8.dep_00590364(FEC[A, B][E + 1]).F30 then begin
            D := FEC[A, B][E];
            FEC[A, B][E] := FEC[A, B][E + 1];
            FEC[A, B][E + 1] := D;
          end;
end;
end.
