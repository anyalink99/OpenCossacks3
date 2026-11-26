unit GB00530E4C;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15, e16, e17, e18, e19, e20, e21, e22, e23, e24, e25, e26, e27, e28, e29, e30, e31);
TS = set of TE;
TX = class;
TD00520B24 = class(TObject)
  constructor dep_00520B24(A: TObject; S: TS; B: TX);
end;
TD00520B24C = class of TD00520B24;
TL = class(TObject)
  function dep_0089DD90(P: TObject): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TL;
  function dep_0052F560: TObject;
  function sub_00530E4C: TD00520B24;
end;
var
  dep_0051EEF4: TD00520B24C;
implementation
constructor TD00520B24.dep_00520B24(A: TObject; S: TS; B: TX); begin end;
function TL.dep_0089DD90(P: TObject): Integer; begin Result := 0; end;
function TX.dep_0052F560: TObject; begin Result := nil; end;
function TX.sub_00530E4C: TD00520B24;
begin
  Result := nil;
  if dep_0052F560 <> nil then begin
    Result := dep_0051EEF4.dep_00520B24(nil, [e3, e7, e9], Self);
    if Result <> nil then F24.dep_0089DD90(Result);
  end;
end;
end.
