unit GB006849F8;
interface
type TN = class(TObject)
  procedure dep_00895878;
end;
TR = class(TObject)
  F4, F8, FC, F10: Integer;
  F14: ShortInt;
  Pad: array[0..$38-$15-1] of Byte;
  F38: Double;
  procedure dep_005B3704(Q: TN);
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
  function dep_0070643C(B: Integer): TN;
end;
function dep_00705944: TG;
function sub_006849F8(A, B: Integer): Boolean; stdcall;
implementation
function TL.dep_005B35F4(A: Integer): TR; begin Result := nil; end;
function TF6C.dep_005B72C0: Boolean; begin Result := False; end;
function TF6C.dep_005BAB04(A: Integer): TR; begin Result := nil; end;
procedure TN.dep_00895878; begin end;
procedure TR.dep_005B3704(Q: TN); begin end;
function TG.dep_0070643C(B: Integer): TN; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006849F8(A, B: Integer): Boolean; stdcall;
var Q: TN; O: TR;
begin
  Result := False;
  Q := dep_00705944.dep_0070643C(B);
  try
    if Q = nil then Exit;
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    O := dep_00705944.F4C.F6C.F7C.dep_005B35F4(A);
    if O <> nil then begin
      Result := True;
      Q.dep_00895878;
      O.dep_005B3704(Q);
    end;
  except
  end;
end;
end.
