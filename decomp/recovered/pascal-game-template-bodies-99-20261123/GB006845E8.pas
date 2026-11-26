unit GB006845E8;
interface
type TN = class(TObject)
  procedure dep_00895878;
  function dep_00895430(const S: string): Pointer;
end;
TR = class(TObject)
  F4, F8, FC, F10: Integer;
  F14: ShortInt;
  Pad: array[0..$38-$15-1] of Byte;
  F38: Double;
  procedure dep_005B39C4(X: Pointer);
end;
TL = class(TObject)
  function dep_005B3634(A: Integer): TR;
  function dep_005B36B4: Integer;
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
procedure sub_006845E8(A: Integer); stdcall;
implementation
function TL.dep_005B3634(A: Integer): TR; begin Result := nil; end;
function TL.dep_005B36B4: Integer; begin Result := 0; end;
function TF6C.dep_005B72C0: Boolean; begin Result := False; end;
function TF6C.dep_005BAB04(A: Integer): TR; begin Result := nil; end;
procedure TN.dep_00895878; begin end;
function TN.dep_00895430(const S: string): Pointer; begin Result := nil; end;
procedure TR.dep_005B39C4(X: Pointer); begin end;
function TG.dep_0070643C(B: Integer): TN; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006845E8(A: Integer); stdcall;
var Q: TN; O: TR; I: Integer;
begin
  Q := dep_00705944.dep_0070643C(A);
  try
    if Q = nil then Exit;
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    Q.dep_00895878;
    for I := 0 to dep_00705944.F4C.F6C.F7C.dep_005B36B4 - 1 do begin
      O := dep_00705944.F4C.F6C.F7C.dep_005B3634(I);
      O.dep_005B39C4(Q.dep_00895430('*'));
    end;
  except
  end;
end;
end.
