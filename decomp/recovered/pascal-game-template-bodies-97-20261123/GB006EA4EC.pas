unit GB006EA4EC;
interface
type TN = class(TObject)
  procedure dep_00895878;
  procedure dep_00898270(X: Pointer; B: Boolean);
end;
TL = class(TObject)
  function dep_008990CC(B: Integer): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): Pointer;
  function dep_00899DBC(A, B, C, D: Integer): TN;
  procedure dep_0089940C(A: Integer);
end;
TD008986C0 = class(TL) constructor dep_008986C0; end;
TD008986C0C = class of TD008986C0;
TG = class(TObject)
  Pad: array[0..$74-5] of Byte;
  F74: Pointer;
  function dep_0070643C(B: Integer): Pointer;
end;
var dep_00894E68: TD008986C0C;
function dep_00705944: TG;
function sub_006EA4EC(A: Pointer; B: Integer): Boolean; stdcall;
implementation
procedure TN.dep_00895878; begin end;
procedure TN.dep_00898270(X: Pointer; B: Boolean); begin end;
function TL.dep_008990CC(B: Integer): Boolean; begin Result := False; end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): Pointer; begin Result := nil; end;
function TL.dep_00899DBC(A, B, C, D: Integer): TN; begin Result := nil; end;
procedure TL.dep_0089940C(A: Integer); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TG.dep_0070643C(B: Integer): Pointer; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006EA4EC(A: Pointer; B: Integer): Boolean; stdcall;
var O: TL;
begin
  Result := False;
  if dep_00705944.dep_0070643C(Integer(A)) <> nil then begin
    O := dep_00894E68.dep_008986C0;
    try
      TN(A).dep_00895878;
      if O.dep_008990CC(B) then begin
        if O.dep_0089909C > 0 then TN(A).dep_00898270(O.dep_008990A4(0), True);
        Result := True;
      end;
    finally
      O.Free;
    end;
  end;
end;
end.
