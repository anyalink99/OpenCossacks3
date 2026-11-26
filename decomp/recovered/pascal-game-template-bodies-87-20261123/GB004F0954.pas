unit GB004F0954;
interface
type
TX = class;
TM = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  procedure dep_004F0540(O: TX);
  procedure dep_004F0534(O: TX);
end;
TX = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: AnsiString;
  Pad1: array[0..$74-$6C-1] of Byte;
  F74: TM;
  procedure dep_004F054C;
  procedure sub_004F0954(Value: TM);
end;
implementation
procedure TM.dep_004F0540(O: TX); begin end;
procedure TM.dep_004F0534(O: TX); begin end;
procedure TX.dep_004F054C; begin end;
procedure TX.sub_004F0954(Value: TM);
begin
  if F74 <> Value then begin
    if F74 <> nil then begin
      F74.dep_004F0540(Self);
      F74 := nil;
    end;
    if Value <> nil then begin
      F68 := Value.F10;
      F74 := Value;
      F74.dep_004F0534(Self);
    end else begin
      F68 := '';
      F74 := nil;
    end;
    dep_004F054C;
  end;
end;
end.
