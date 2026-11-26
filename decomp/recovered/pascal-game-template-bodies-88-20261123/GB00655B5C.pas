unit GB00655B5C;
interface
type
TK = class(TObject)
  function dep_00747558(const S: AnsiString): TObject;
  function dep_007481E0(O: TObject): TObject;
end;
TM = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: TK;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TM;
  function dep_00706090(A: Integer): TObject;
end;
function dep_00705944: TG;
function dep_007C7D48(O: TObject): AnsiString;
function sub_00655B5C(A1: Integer): TObject; stdcall;
implementation
function TK.dep_00747558(const S: AnsiString): TObject; begin Result := nil; end;
function TK.dep_007481E0(O: TObject): TObject; begin Result := nil; end;
function TG.dep_00706090(A: Integer): TObject; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_007C7D48(O: TObject): AnsiString; begin end;
function sub_00655B5C(A1: Integer): TObject; stdcall;
var
  O: TObject;
begin
  O := dep_00705944.dep_00706090(A1);
  if O <> nil then begin
    Result := dep_00705944.F4C.F168.dep_00747558(dep_007C7D48(O));
    Result := dep_00705944.F4C.F168.dep_007481E0(Result);
  end else
    Result := nil;
end;
end.
