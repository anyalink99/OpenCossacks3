unit GB00684D00;
interface
type TR = class(TObject)
  F4, F8, FC, F10: Integer;
  F14: ShortInt;
  Pad0: array[0..2] of Byte;
  F18: Byte;
  Pad: array[0..$38-$19-1] of Byte;
  F38: Double;
end;
TL = class(TObject)
  function dep_005B35F4(A: Integer): TR;
end;
TF6C = class(TObject)
  Pad: array[0..$7C-5] of Byte;
  F7C: TL;
  function dep_005B72C0: Boolean;
  function dep_005BAB04(A: Integer): TR;
end;
TF4C = class(TObject)
  Pad: array[0..$6C-5] of Byte;
  F6C: TF6C;
end;
TG = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TF4C;
end;
function dep_00705944: TG;
procedure sub_00684D00(A: Integer; B1, B2, B3, B4: PBoolean); stdcall;
implementation
function TL.dep_005B35F4(A: Integer): TR; begin Result := nil; end;
function TF6C.dep_005B72C0: Boolean; begin Result := False; end;
function TF6C.dep_005BAB04(A: Integer): TR; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00684D00(A: Integer; B1, B2, B3, B4: PBoolean); stdcall;
var O: TR;
begin
  B1 := B1;
  B1 := B1;
  B2 := B2;
  B2 := B2;
  B3 := B3;
  try
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    O := dep_00705944.F4C.F6C.F7C.dep_005B35F4(A);
    if O <> nil then begin
      B1^ := (O.F18 and 1) <> 0;
      B2^ := (O.F18 and 2) <> 0;
      B3^ := (O.F18 and 4) <> 0;
      B4^ := (O.F18 and 8) <> 0;
    end else begin
      B1^ := False;
      B2^ := False;
      B3^ := False;
      B4^ := False;
    end;
  except
  end;
end;
end.
