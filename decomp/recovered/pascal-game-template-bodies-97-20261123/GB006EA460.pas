unit GB006EA460;
interface
type TQ = class(TObject)
  procedure dep_00898270(A: TObject; B: Boolean);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B, C, D: Integer): TQ;
  procedure dep_0089940C(B: Integer);
end;
TD008986C0C = class of TD008986C0;
TM = class(TObject)
  function dep_0070643C(P: TObject): TObject;
end;
var dep_00894E68: TD008986C0C;
function dep_00705944: TM;
function sub_006EA460(A: TObject; B: Integer): Boolean; stdcall;
implementation
procedure TQ.dep_00898270(A: TObject; B: Boolean); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_00899DBC(A, B, C, D: Integer): TQ; begin Result := nil; end;
procedure TD008986C0.dep_0089940C(B: Integer); begin end;
function TM.dep_0070643C(P: TObject): TObject; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_006EA460(A: TObject; B: Integer): Boolean; stdcall;
var O: TD008986C0;
begin
  Result := False;
  if dep_00705944.dep_0070643C(A) <> nil then
  begin
    O := dep_00894E68.dep_008986C0;
    try
      O.dep_00899DBC(0, 0, 0, 0).dep_00898270(A, True);
      O.dep_0089940C(B);
      Result := True;
    finally
      O.Free;
    end;
  end;
end;
end.
