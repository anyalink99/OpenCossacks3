unit GB0055E158;
interface
type
TR = class(TObject)
  F4: Integer;
  Pad0: array[0..$14-9] of Byte;
  F14: Integer;
  procedure dep_0055CE04(A: TObject);
end;
TX = class(TObject)
  procedure v00; virtual;
  procedure v04; virtual;
  procedure v08; virtual;
  procedure v0C; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30; virtual;
  procedure v34; virtual;
  function dep_38: TR; virtual;
  function dep_0055E118(A: TObject; B: Integer): TR;
  function sub_0055E158(A: TObject; B: Integer): TR;
end;
implementation
procedure TR.dep_0055CE04(A: TObject); begin end;
procedure TX.v00; begin end;
procedure TX.v04; begin end;
procedure TX.v08; begin end;
procedure TX.v0C; begin end;
procedure TX.v10; begin end;
procedure TX.v14; begin end;
procedure TX.v18; begin end;
procedure TX.v1C; begin end;
procedure TX.v20; begin end;
procedure TX.v24; begin end;
procedure TX.v28; begin end;
procedure TX.v2C; begin end;
procedure TX.v30; begin end;
procedure TX.v34; begin end;
function TX.dep_38: TR; begin Result := nil; end;
function TX.dep_0055E118(A: TObject; B: Integer): TR; begin Result := nil; end;
function TX.sub_0055E158(A: TObject; B: Integer): TR;
begin
  if A <> nil then begin
    Result := dep_0055E118(A, B);
    if Result = nil then begin
      Result := dep_38;
      Result.dep_0055CE04(A);
      Result.F14 := B;
    end;
    Inc(Result.F4);
  end;
end;
end.
