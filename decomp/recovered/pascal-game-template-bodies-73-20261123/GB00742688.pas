unit GB00742688;
interface
type
TVec = record X, Y, Z: Single; end;
TA = class(TObject)
  Pad0: array[0..$94-5] of Byte;
  F94: Integer;
  F98: Integer;
  Pad1: array[0..$C4-$9C-1] of Byte;
  FC4: TVec;
end;
TG = class(TObject)
  procedure dep_00890D34(I: Integer; V: Single);
end;
TF = class(TObject)
  function dep_00849434: TObject;
end;
TV = class(TObject)
  F4: TA;
  Pad0: array[0..$F4-9] of Byte;
  FF4: TF;
  FF8: TObject;
  Pad1: array[0..$100-$FC-1] of Byte;
  F100: TG;
  F104: Byte;
  procedure sub_00742688;
  procedure dep_00742628(B: Boolean);
  procedure dep_00740770(O: TObject);
  procedure dep_007422B8(B: Boolean);
  procedure dep_007420D8(const V: TVec; A, B: Integer);
  procedure dep_0074209C(const V: TVec; A, B: Integer);
  procedure dep_00741494(B: Boolean);
  procedure dep_007414A8(const V: TVec);
  procedure dep_007414D4(const V: TVec);
end;
implementation
procedure TG.dep_00890D34(I: Integer; V: Single); begin end;
function TF.dep_00849434: TObject; begin Result := nil; end;
procedure TV.dep_00742628(B: Boolean); begin end;
procedure TV.dep_00740770(O: TObject); begin end;
procedure TV.dep_007422B8(B: Boolean); begin end;
procedure TV.dep_007420D8(const V: TVec; A, B: Integer); begin end;
procedure TV.dep_0074209C(const V: TVec; A, B: Integer); begin end;
procedure TV.dep_00741494(B: Boolean); begin end;
procedure TV.dep_007414A8(const V: TVec); begin end;
procedure TV.dep_007414D4(const V: TVec); begin end;
procedure TV.sub_00742688;
begin
  dep_00742628(True);
  if FF8 = nil then dep_00740770(FF4.dep_00849434);
  if (F104 = 1) or (F104 = 2) or (F104 = 3) then begin
    if F104 = 2 then begin
      F100.dep_00890D34(0, F4.FC4.X);
      F100.dep_00890D34(1, 0);
      F100.dep_00890D34(2, -F4.FC4.Y);
      F104 := 3;
    end;
    dep_007422B8(True);
    dep_007420D8(F4.FC4, F4.F94, F4.F98);
    dep_0074209C(F4.FC4, F4.F94, F4.F98);
  end else if (F104 = 4) or (F104 = 6) or (F104 = 7) then begin
    F100.dep_00890D34(0, F4.FC4.X);
    F100.dep_00890D34(1, 0);
    F100.dep_00890D34(2, -F4.FC4.Y);
    if F104 = 4 then F104 := 9
    else if F104 = 6 then F104 := 10
    else if F104 = 7 then F104 := 11;
  end else if (F104 = 5) or (F104 = 8) or (F104 = 12) then begin
    if F104 = 8 then begin
      F100.dep_00890D34(0, F4.FC4.X);
      F100.dep_00890D34(1, 0);
      F100.dep_00890D34(2, -F4.FC4.Y);
      F104 := 12;
    end;
    dep_00741494(True);
    dep_007414A8(F4.FC4);
    dep_007414D4(F4.FC4);
  end;
end;

end.
