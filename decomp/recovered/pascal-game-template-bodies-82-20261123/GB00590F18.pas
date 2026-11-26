unit GB00590F18;
interface
type
TGS = record A, B: Integer; end;
TCtx = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: ^TGS;
end;
TF = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Single;
end;
TM = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TF;
  procedure dep_004D0CB4(A: Integer);
end;
TQ = class(TObject)
  Pad0: array[0..$111-5] of Byte;
  F111: Boolean;
  Pad1: array[0..$12C-$112-1] of Byte;
  F12C: TM;
end;
TS = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TQ;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TS;
  procedure sub_00590F18(P: TCtx);
end;
procedure dep_004AFCEC(A: Cardinal; V: Single); stdcall;
procedure dep_0088F148(const G: TGS; B: Byte);
implementation
procedure TM.dep_004D0CB4(A: Integer); begin end;
procedure dep_004AFCEC(A: Cardinal; V: Single); stdcall; begin end;
procedure dep_0088F148(const G: TGS; B: Byte); begin end;
procedure TX.sub_00590F18(P: TCtx);
begin
  if (F5C <> nil) and (F5C.F50 <> nil) and F5C.F50.F111 then begin
    dep_004AFCEC($B62, F5C.F50.F12C.F1C.F24);
    F5C.F50.F12C.dep_004D0CB4(0);
  end else
    dep_0088F148(P.F64^, 7);
end;
end.
