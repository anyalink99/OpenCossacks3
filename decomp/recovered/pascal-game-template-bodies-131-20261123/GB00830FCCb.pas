unit GB00830FCCb;
interface
type
TH = packed record A, B: Byte; end;
PHA = ^THA;
THA = array[0..1000] of TH;
TInfo = record
  F0, F4: PHA;
  Pad8: Word;
  FA: SmallInt;
  PadC: array[$C..$17] of Byte;
  F18: Byte;
end;
PInfo = ^TInfo;
TX = class(TObject)
  function dep_0082EB4C(P2, P3: PHA): Boolean;
  function dep_00830B74(A, B: Pointer; C, D: PHA): Boolean;
  procedure dep_00830C68(A, B: Pointer; C, D: Byte);
  procedure sub_00830FCC(Info: PInfo; K: Byte; R: Integer);
end;
var dep_008FA718: array[0..255] of Byte;
implementation
function TX.dep_0082EB4C(P2, P3: PHA): Boolean; begin Result := False; end;
function TX.dep_00830B74(A, B: Pointer; C, D: PHA): Boolean; begin Result := False; end;
procedure TX.dep_00830C68(A, B: Pointer; C, D: Byte); begin end;
procedure TX.sub_00830FCC(Info: PInfo; K: Byte; R: Integer);
  function dep_00830F34(var A, B: Pointer): Boolean; begin Result := Self = nil; end;
var I, J: Integer; PA, PB: Pointer;
begin
  if (Info^.F18 = 1) and (Info^.FA > -1) and dep_0082EB4C(Info^.F0, Info^.F4) then begin
    R := Abs(R);
    for I := -R to R do
      for J := -R to R do begin
        Info := Info; R := R;
        if (Abs(I) = R) or (Abs(J) = R) then begin
          PA := Pointer(Integer(Info^.F0) + 0 + I * 2);
          PB := Pointer(Integer(Info^.F4) + 0 + J * 2);
          if dep_00830F34(PA, PB) then
            if not dep_00830B74(PA, PB, Info^.F0, Info^.F4) then
              dep_00830C68(PA, PB, Info^.FA, dep_008FA718[K]);
        end;
      end;
  end;
end;
end.
