unit GB006EA334;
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
function sub_006EA334(A: Integer): Boolean; stdcall;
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
function sub_006EA334(A: Integer): Boolean; stdcall;
var O: TL;
begin
  Result := False;
  if dep_00705944.F74 <> nil then begin
    O := dep_00894E68.dep_008986C0;
    try
      O.dep_00899DBC(0, 0, 0, 0).dep_00898270(dep_00705944.F74, True);
      O.dep_0089940C(A);
      Result := True;
    finally
      O.Free;
    end;
  end;
end;
end.
