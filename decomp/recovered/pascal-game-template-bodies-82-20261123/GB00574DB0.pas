unit GB00574DB0;
//sym TX.sub_00574DB0
interface
type
TEn = (e0, e1, e2, e3);
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Pointer;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TEn;
  Pad1: array[0..$E0-$A9-1] of Byte;
  FE0: TE;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual;
  function V19(P: TP): Integer; virtual;
  function dep_00575B34: Integer;
  procedure sub_00574DB0(P: TP; B: Boolean; A: Integer);
end;
procedure dep_0088F970(G: Pointer);
procedure dep_004AFC7C(A: Integer); stdcall;
implementation
procedure dep_0088F970(G: Pointer); begin end;
procedure dep_004AFC7C(A: Integer); stdcall; begin end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end;
procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end;
procedure TX.V8; begin end; procedure TX.V9; begin end; procedure TX.V10; begin end; procedure TX.V11; begin end;
procedure TX.V12; begin end; procedure TX.V13; begin end; procedure TX.V14; begin end; procedure TX.V15; begin end;
procedure TX.V16; begin end; procedure TX.V17; begin end; procedure TX.V18; begin end;
function TX.V19(P: TP): Integer; begin Result := 0; end;
function TX.dep_00575B34: Integer; begin Result := 0; end;
procedure TX.sub_00574DB0(P: TP; B: Boolean; A: Integer);
begin
  if B then begin
    case FA8 of
      e2: ;
      e1: dep_0088F970(P.F64);
    end;
    dep_004AFC7C(V19(P));
    if FA8 <> e0 then dep_0088F970(P.F64);
    with FE0 do begin
      Inc(FC);
      Inc(F10, dep_00575B34);
    end;
  end;
end;
end.
