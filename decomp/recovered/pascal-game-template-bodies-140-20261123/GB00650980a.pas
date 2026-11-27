unit GB00650980a;
interface
type
TC007C3160 = class(TObject) end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TObject;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: Boolean;
end;
TY = class(TObject)
  procedure Outer;
end;
implementation
procedure TY.Outer;
  function sub_00650980(O: TX): TX;
  begin
    if (O.F58 <> nil) and (O.F58 is TC007C3160) then begin
      if O.FA0 then Result := O
      else Result := sub_00650980(TX(O.F58));
    end else Result := O;
  end;
begin
  sub_00650980(nil);
end;
end.
