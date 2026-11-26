unit GB004EB488;
interface
type
TS = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  function Read(var Buf; Count: Integer): Integer; virtual; abstract;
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
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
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
end;
TD00437030C = class of TD00437030;
TE = class(TObject)
  procedure dep_00434E90(B: TD00437030);
end;
TX = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: array[0..5] of TE;
  procedure sub_004EB488(P: Pointer);
end;
var dep_0043087C: TD00437030C;
function dep_004C32FC(P: Pointer; M: Word; C: Integer): TS;
implementation
constructor TD00437030.dep_00437030; begin end;
procedure TE.dep_00434E90(B: TD00437030); begin end;
function dep_004C32FC(P: Pointer; M: Word; C: Integer): TS; begin Result := nil; end;
procedure TX.sub_004EB488(P: Pointer);
var S: TS; B: TD00437030; W: Word; I: Byte;
begin
  S := dep_004C32FC(P, $20, 0);
  B := dep_0043087C.dep_00437030;
  try
    S.Read(W, 2);
    for I := 0 to 5 do begin
      B.LoadFromStream(S);
      F30[I].dep_00434E90(B);
    end;
  finally
    B.Free;
    S.Free;
  end;
end;
end.
