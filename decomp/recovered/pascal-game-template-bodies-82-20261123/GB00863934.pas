unit GB00863934;
interface
type
TX = class;
TF = class(TObject)
  function dep_00732414(X: TX; N: Integer): Boolean;
end;
TR = class(TObject)
  Pad: array[0..$6C-5] of Byte;
  F6C: TF;
end;
TS = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TR;
  F50: TObject;
end;
TV = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
end;
TX = class(TObject)
  function dep_00863AA0(N: Integer): TV;
  procedure sub_00863934(N: Integer);
end;
function dep_00705944: TS;
implementation
function TF.dep_00732414(X: TX; N: Integer): Boolean; begin Result := False; end;
procedure TV.V0; begin end;
procedure TV.V4; begin end;
procedure TV.V8; begin end;
function TX.dep_00863AA0(N: Integer): TV; begin Result := nil; end;
function dep_00705944: TS; begin Result := nil; end;
procedure TX.sub_00863934(N: Integer);
var Save: TObject;
begin
  if (N >= 0) and dep_00705944.F4C.F6C.dep_00732414(Self, N) then begin
    Save := dep_00705944.F50;
    dep_00705944.F50 := Self;
    dep_00863AA0(N).V8;
    dep_00705944.F50 := Save;
  end;
end;
end.
