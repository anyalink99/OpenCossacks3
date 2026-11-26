unit GB007C4F98;
interface
type
TR = record A: array[0..5] of Integer; end;
TB = record F0: Integer; F4: Integer; F8: Integer; FC: TR; end;
TO1 = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v18; virtual;
  procedure v19; virtual;
  procedure v20; virtual;
  procedure v21; virtual;
  procedure v22; virtual;
  procedure g(var L: TR); virtual;
  function dep_004CC288: Pointer;
end;
TQ = class(TObject) procedure dep_00569BAC(const B: TB; const R: TR); end;
TX = class(TO1)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TQ;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TO1;
  procedure sub_007C4F98(const P: TB);
end;
procedure dep_004C4F4C(var L: TR; X: Pointer);
procedure dep_004C4DD8(const B: TB; const L: TR);
procedure dep_004C50E8(const B: TB; X: Pointer);
implementation
procedure TO1.v0; begin end;
procedure TO1.v1; begin end;
procedure TO1.v2; begin end;
procedure TO1.v3; begin end;
procedure TO1.v4; begin end;
procedure TO1.v5; begin end;
procedure TO1.v6; begin end;
procedure TO1.v7; begin end;
procedure TO1.v8; begin end;
procedure TO1.v9; begin end;
procedure TO1.v10; begin end;
procedure TO1.v11; begin end;
procedure TO1.v12; begin end;
procedure TO1.v13; begin end;
procedure TO1.v14; begin end;
procedure TO1.v15; begin end;
procedure TO1.v16; begin end;
procedure TO1.v17; begin end;
procedure TO1.v18; begin end;
procedure TO1.v19; begin end;
procedure TO1.v20; begin end;
procedure TO1.v21; begin end;
procedure TO1.v22; begin end;
procedure TO1.g(var L: TR); begin end;
function TO1.dep_004CC288: Pointer; begin Result := nil; end;
procedure TQ.dep_00569BAC(const B: TB; const R: TR); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TO1; begin Result := nil; end;
procedure dep_004C4F4C(var L: TR; X: Pointer); begin end;
procedure dep_004C4DD8(const B: TB; const L: TR); begin end;
procedure dep_004C50E8(const B: TB; X: Pointer); begin end;
procedure TX.sub_007C4F98(const P: TB);
var L: TR; I: Integer; O: TO1;
begin
  FA4.dep_00569BAC(P, P.FC);
  for I := 1 to dep_004C9D90 - 1 do begin
    O := dep_004C9D70(I);
    O.g(L);
    dep_004C4F4C(L, O.dep_004CC288);
    dep_004C4DD8(P, L);
  end;
  dep_004C50E8(P, dep_004CC288);
end;
end.
