unit GB00656C80;
//SYM sub_00656C80
interface
type
TD = class(TObject) Pad0: array[0..7] of Byte; FC: Integer; end;
TY = class(TObject) Pad0: array[0..$D4-5] of Byte; FD4: TD; end;
TK = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00870094(B: Integer): Integer;
end;
TL = class(TObject) Pad0: array[0..$154-5] of Byte; F154: TK; end;
TR = class(TObject) Pad0: array[0..$50-5] of Byte; F50: TL; end;
TM = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TR;
  function dep_00706090(A: Integer): TY;
end;
function dep_00705944: TM;
procedure sub_00656C80(A, B: Integer); stdcall;
implementation
function TK.dep_00870094(B: Integer): Integer; begin Result := 0; end;
function TM.dep_00706090(A: Integer): TY; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_00656C80(A, B: Integer); stdcall;
var X: TY; V: Integer;
begin
  X := dep_00705944.dep_00706090(A);
  if (X <> nil) and (X.FD4 <> nil) then begin
    X.FD4.FC := dep_00705944.F4C.F50.F154.dep_00870094(B);
    if X.FD4.FC = 0 then
      X.FD4.FC := dep_00705944.F4C.F50.F154.FC;
  end;
end;
end.
