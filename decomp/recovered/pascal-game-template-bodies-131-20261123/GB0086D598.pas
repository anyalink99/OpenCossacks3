unit GB0086D598;
interface
type
TS = class(TObject) end;
TCv = class(TObject)
  function dep_00432BBC(X, Y: Integer): Integer;
end;
TD00437030 = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  function v8: Integer; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  function v11: Integer; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure LoadFromStream(S: TS); virtual; abstract;
  constructor dep_00437030;
  function dep_00437600: TCv;
end;
TD00437030C = class of TD00437030;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: array of array of Boolean;
  F10: AnsiString;
  procedure sub_0086D598(const S: AnsiString);
end;
var dep_0043087C: TD00437030C;
function dep_004C32FC(const P: AnsiString; M: Word; C: Integer): TS;
implementation
function TCv.dep_00432BBC(X, Y: Integer): Integer; begin Result := 0; end;
constructor TD00437030.dep_00437030; begin end;
function TD00437030.dep_00437600: TCv; begin Result := nil; end;
function dep_004C32FC(const P: AnsiString; M: Word; C: Integer): TS; begin Result := nil; end;
procedure TX.sub_0086D598(const S: AnsiString);
var B: TD00437030; T: TS; I, J: Integer;
begin
  F4 := 0;
  F8 := 0;
  F10 := S;
  B := dep_0043087C.dep_00437030;
  T := nil;
  try
    T := dep_004C32FC(S, 0, 0);
    B.LoadFromStream(T);
    SetLength(FC, B.v11, B.v8);
    for I := B.v8 - 1 downto 0 do
      for J := B.v11 - 1 downto 0 do
        FC[J][I] := (B.dep_00437600.dep_00432BBC(J, I) and $FFFFFF) <> 0;
    F4 := B.v11;
    F8 := B.v8;
  finally
    T.Free;
    B.Free;
  end;
end;
end.
