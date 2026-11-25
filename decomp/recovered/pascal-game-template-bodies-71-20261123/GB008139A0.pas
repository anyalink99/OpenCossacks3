unit GB008139A0;
interface
type
TW5 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  function dep_0085AAE4: Boolean;
  procedure dep_0085AB7C(B: Byte);
end;
TW4 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW5;
end;
TW1 = class(TObject)
  F4: Pointer;
  F8: Pointer;
end;
TV008139A0 = class;
TW3 = class;
PW2 = ^TW2;
TW2 = record
  Pad0: array[0..99] of Byte;
  F64: TW3;
  Pad1: array[0..153] of Byte;
  F102: Boolean;
end;
TW3 = class(TObject)
  Pad0: array[0..267] of Byte;
  F110: Integer;
  procedure dep_0088F1B8(X: TW5; const A: TW2; O: TV008139A0);
  procedure dep_0088F244(X: TW5; const A: TW2);
end;
TV008139A0 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW1;
  Pad1: array[0..7] of Byte;
  FAC: Pointer;
  Pad2: array[0..199] of Byte;
  F178: TW4;
  Pad3: array[0..7] of Byte;
  F184: Boolean;
  Pad4: array[0..2] of Byte;
  F188: Single;
  procedure dep_00813AC8(A: PW2);
  procedure dep_00814EF8(A: PW2);
  procedure sub_008139A0(A: PW2);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
implementation
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
function TW5.dep_0085AAE4: Boolean; begin Result := False; end;
procedure TW5.dep_0085AB7C(B: Byte); begin end;
procedure TW3.dep_0088F1B8(X: TW5; const A: TW2; O: TV008139A0); begin end;
procedure TW3.dep_0088F244(X: TW5; const A: TW2); begin end;
procedure TV008139A0.dep_00813AC8(A: PW2); begin end;
procedure TV008139A0.dep_00814EF8(A: PW2); begin end;
procedure TV008139A0.sub_008139A0(A: PW2);
begin
  if (FA0 <> nil) and (FA0.F4 <> nil) and (FA0.F8 <> nil) and (FAC <> nil) then
    if not A.F102 then begin
      if A.F64.F110 = 1 then begin
        if F178.F190.F30 and F178.F190.dep_0085AAE4 then begin
          F178.F190.dep_0085AB7C(2);
          A.F64.dep_0088F1B8(F178.F190, A^, Self);
        end;
        dep_00813AC8(A);
        if F178.F190.F30 and F178.F190.dep_0085AAE4 then A.F64.dep_0088F244(F178.F190, A^);
      end else
        dep_00814EF8(A);
    end else if F184 then begin
      dep_004AFD74($1700);
      dep_004AFDCC;
      dep_004AFE74(0, 0, F188);
      dep_00813AC8(A);
      dep_004AFD74($1700);
      dep_004AFDBC;
    end;
end;
end.
