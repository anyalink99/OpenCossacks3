unit GB00851D84;
interface
type
TR = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0, FB4, FB8: Integer;
  Pad1: array[0..$F4-$BC-1] of Byte;
  FF4, FF8, FFC, F100, F104, F108, F10C, F110, F114: Integer;
end;
TW18 = class(TObject)
  function dep_00739BD8: TR;
end;
TW10 = class(TObject)
  procedure dep_00857870;
  procedure dep_00857864(V: Integer);
end;
TV00851D84 = class(TObject)
  F4: Byte;
  Pad0: array[0..$10-6] of Byte;
  F10: TW10;
  Pad1: array[0..3] of Byte;
  F18: TW18;
  procedure Apply;
end;
implementation
function TW18.dep_00739BD8: TR; begin Result := nil; end;
procedure TW10.dep_00857870; begin end;
procedure TW10.dep_00857864(V: Integer); begin end;
procedure TV00851D84.Apply;
begin
  if F18 <> nil then begin
    F10.dep_00857870;
    case F4 of
      0..1: F10.dep_00857864(F18.dep_00739BD8.FB8);
      2: begin
           F10.dep_00857864(F18.dep_00739BD8.FB8);
           F10.dep_00857864(F18.dep_00739BD8.FB4);
           F10.dep_00857864(F18.dep_00739BD8.FB0);
         end;
      3: begin
           F10.dep_00857864(F18.dep_00739BD8.FB8);
           F10.dep_00857864(F18.dep_00739BD8.FB4);
           F10.dep_00857864(F18.dep_00739BD8.FB0);
           F10.dep_00857864(F18.dep_00739BD8.FFC);
           F10.dep_00857864(F18.dep_00739BD8.F100);
           F10.dep_00857864(F18.dep_00739BD8.F104);
           F10.dep_00857864(F18.dep_00739BD8.FF8);
           F10.dep_00857864(F18.dep_00739BD8.F108);
           F10.dep_00857864(F18.dep_00739BD8.F10C);
           F10.dep_00857864(F18.dep_00739BD8.FF4);
           F10.dep_00857864(F18.dep_00739BD8.F110);
           F10.dep_00857864(F18.dep_00739BD8.F114);
         end;
    end;
  end;
end;
end.
