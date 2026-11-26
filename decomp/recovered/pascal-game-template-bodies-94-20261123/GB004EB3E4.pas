unit GB004EB3E4;
//va=4EB3E4
//size=162
//sym=TX.sub_004EB3E4
//keep=@TX.sub_004EB3E4
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function Write(const Buf; Count: Integer): Integer; virtual;
end;
TD0043087C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(I: Integer); virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22(S: TS); virtual;
  constructor dep_00437030;
end;
TD0043087CC = class of TD0043087C;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: array[0..5] of TE;
  procedure sub_004EB3E4(const P: string);
end;
var dep_0043087C: TD0043087CC;
function dep_004C32FC(const P: string; M: Word; X: Integer): TS;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
function TS.Write(const Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TD0043087C.V0; begin end;
procedure TD0043087C.V1; begin end;
procedure TD0043087C.V2(I: Integer); begin end;
procedure TD0043087C.V3; begin end;
procedure TD0043087C.V4; begin end;
procedure TD0043087C.V5; begin end;
procedure TD0043087C.V6; begin end;
procedure TD0043087C.V7; begin end;
procedure TD0043087C.V8; begin end;
procedure TD0043087C.V9; begin end;
procedure TD0043087C.V10; begin end;
procedure TD0043087C.V11; begin end;
procedure TD0043087C.V12; begin end;
procedure TD0043087C.V13; begin end;
procedure TD0043087C.V14; begin end;
procedure TD0043087C.V15; begin end;
procedure TD0043087C.V16; begin end;
procedure TD0043087C.V17; begin end;
procedure TD0043087C.V18; begin end;
procedure TD0043087C.V19; begin end;
procedure TD0043087C.V20; begin end;
procedure TD0043087C.V21; begin end;
procedure TD0043087C.V22(S: TS); begin end;
constructor TD0043087C.dep_00437030; begin end;
function dep_004C32FC(const P: string; M: Word; X: Integer): TS; begin Result := nil; end;
procedure TX.sub_004EB3E4(const P: string);
var S: TS; C: TD0043087C; W: Word; I: Byte; PA: Pointer absolute P;
begin
  S := dep_004C32FC(P, $FFFF, 0);
  C := dep_0043087C.dep_00437030;
  try
    W := $100;
    S.Write(W, 2);
    for I := 0 to 5 do
    begin
      C.V2(F30[I].FC);
      C.V22(S);
    end;
  finally
    C.Free;
    S.Free;
  end;
end;
end.
