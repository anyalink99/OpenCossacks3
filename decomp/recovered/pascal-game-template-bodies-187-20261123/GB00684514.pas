unit GB00684514;
interface
type TR = class(TObject)
  procedure dep_005B3704(P: Pointer);
end;
TO2 = class(TObject)
  procedure dep_00895878;
  function dep_00895430(const S: AnsiString): Pointer;
end;
TM = class(TObject)
  function dep_005B35F4(A: Integer): TR;
  function dep_005B362C: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$7C-5] of Byte;
  F7C: TM;
  function dep_005B72C0: Boolean;
end;
TH = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TG;
end;
TF = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TH;
  function dep_0070643C(P: TObject): TO2;
end;
function dep_00705944: TF;
procedure sub_00684514(A: TObject); stdcall;
implementation
procedure TR.dep_005B3704(P: Pointer); begin end;
procedure TO2.dep_00895878; begin end;
function TO2.dep_00895430(const S: AnsiString): Pointer; begin Result := nil; end;
function TM.dep_005B35F4(A: Integer): TR; begin Result := nil; end;
function TM.dep_005B362C: Integer; begin Result := 0; end;
function TG.dep_005B72C0: Boolean; begin Result := False; end;
function TF.dep_0070643C(P: TObject): TO2; begin Result := nil; end;
function dep_00705944: TF; begin Result := nil; end;
procedure sub_00684514(A: TObject); stdcall;
var O: TO2; I: Integer; R: TR; P: Pointer;
begin
  O := dep_00705944.dep_0070643C(A);
  try
    if O = nil then Exit;
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    O.dep_00895878;
    for I := 0 to dep_00705944.F4C.F6C.F7C.dep_005B362C - 1 do
    begin
      R := dep_00705944.F4C.F6C.F7C.dep_005B35F4(I);
      P := O.dep_00895430('*');
      R.dep_005B3704(P);
    end;
  except
  end;
end;
end.
