unit GB00684B54;
interface
type TR = class(TObject)
  F4: Integer; F8, FC: string; F10: Integer;
  F14: ShortInt;
  Pad: array[0..$38-$15-1] of Byte;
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
procedure sub_00684B54(var S: string; A: Integer); stdcall;
implementation
function TL.dep_005B35F4(A: Integer): TR; begin Result := nil; end;
function TF6C.dep_005B72C0: Boolean; begin Result := False; end;
function TF6C.dep_005BAB04(A: Integer): TR; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00684B54(var S: string; A: Integer); stdcall;
var O: TR;
begin
  try
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    O := dep_00705944.F4C.F6C.F7C.dep_005B35F4(A);
    if O <> nil then S := O.FC else S := '';
  except
  end;
end;
end.
