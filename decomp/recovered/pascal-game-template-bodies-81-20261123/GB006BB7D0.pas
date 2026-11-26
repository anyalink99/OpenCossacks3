unit GB006BB7D0;
//keep ["TC004C6550"]
interface
type
TF = class(TObject)
  procedure V0; virtual; procedure V1; virtual;
  procedure V2(O: TObject); virtual;
  procedure dep_0051535C(I: Integer);
  function dep_005151E8: TObject;
end;
TY = class(TObject) public
  FPad: array[0..$13] of Byte; F18: TF;
end;
TC004C6550 = class(TY) end;
TE = class(TObject) public
  F4, F8, FC: Integer;
end;
TL = class(TObject)
  function dep_00862030(B: Integer): TE;
end;
TB = class(TObject) public
  FPad: array[0..$73] of Byte; F78: TL;
end;
TC = class(TObject) public
  FPad: array[0..$4B] of Byte; F50: TB;
end;
TM = class(TObject) public
  FPad: array[0..$47] of Byte; F4C: TC;
end;
TX = class(TObject)
  function dep_005149B0(C: TY): TY;
end;
function dep_00705944: TM;
function sub_006BB7D0(A: TX; B: Integer; C: TY): TY; stdcall;
implementation
procedure TF.V0; begin end;
procedure TF.V1; begin end;
procedure TF.V2(O: TObject); begin end;
procedure TF.dep_0051535C(I: Integer); begin end;
function TF.dep_005151E8: TObject; begin Result := nil; end;
function TL.dep_00862030(B: Integer): TE; begin Result := nil; end;
function TX.dep_005149B0(C: TY): TY; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_006BB7D0(A: TX; B: Integer; C: TY): TY; stdcall;
var E: TE; Y: TY;
begin
  Result := nil;
  if dep_00705944.F4C <> nil then begin
    Y := C;
    if Y is TC004C6550 then begin
      E := dep_00705944.F4C.F50.F78.dep_00862030(B);
      if E <> nil then begin
        Y := A.dep_005149B0(Y);
        if Y <> nil then Y.F18.dep_0051535C(E.FC);
        Result := TY(Y.F18.dep_005151E8);
        if Result <> nil then Y.F18.V2(Result);
        Result := Y;
      end;
    end;
  end;
end;
end.
