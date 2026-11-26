unit GB00855F44;
interface
type TQ = class(TObject)
  procedure dep_004C0710;
end;
TS = class(TObject)
  procedure dep_004EFD18;
end;
TR = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TS;
end;
TX = class(TObject)
  Pad: array[0..$E0-5] of Byte;
  FE0: TQ;
  Pad2: array[0..$160-$E4-1] of Byte;
  F160: TR;
  procedure dep_00855D10;
  procedure dep_00855EC4;
  procedure dep_00855F00;
  procedure sub_00855F44;
end;
implementation
procedure TQ.dep_004C0710; begin end;
procedure TS.dep_004EFD18; begin end;
procedure TX.dep_00855D10; begin end;
procedure TX.dep_00855EC4; begin end;
procedure TX.dep_00855F00; begin end;
procedure TX.sub_00855F44;
begin
  dep_00855D10;
  try
    if FE0 <> nil then FE0.dep_004C0710;
  except
  end;
  try
    if F160 <> nil then F160.F18.dep_004EFD18;
  except
  end;
  dep_00855EC4;
  dep_00855F00;
end;
end.
