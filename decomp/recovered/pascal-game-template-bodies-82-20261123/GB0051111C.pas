unit GB0051111C;
interface
type
TE = (e0, e1);
TES = set of TE;
TR = record A, B: Integer; end;
PR = ^TR;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Cardinal;
  Pad1: array[0..$D8-$3C-1] of Byte;
  FD8: Boolean;
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract; procedure v48; virtual; abstract; procedure v4C; virtual; abstract; procedure v50; virtual; abstract; procedure v54; virtual; abstract; procedure v58; virtual; abstract; procedure v5C; virtual; abstract; procedure v60; virtual; abstract; procedure v64; virtual; abstract; procedure v68; virtual; abstract; procedure v6C; virtual; abstract; procedure v70; virtual; abstract; procedure v74; virtual; abstract; procedure v78; virtual; abstract; procedure v7C; virtual; abstract; procedure v80; virtual; abstract; procedure v84; virtual; abstract; procedure v88; virtual; abstract; procedure v8C; virtual; abstract;
  procedure v90(P: PR); virtual; abstract;
  procedure v94; virtual; abstract;
  procedure v98; virtual; abstract;
  procedure v9C(A, B: Integer; P: PR); virtual; abstract;
  procedure dep_005116D8(const R: TR; B: Boolean; I: Integer);
  function dep_004C9D90: Integer;
  procedure sub_0051111C(P: PR);
end;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD7C(A: Cardinal); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
procedure TX.dep_005116D8(const R: TR; B: Boolean; I: Integer); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD7C(A: Cardinal); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TX.sub_0051111C(P: PR);
begin
  if FD8 then
    dep_005116D8(P^, True, 1)
  else begin
    v90(P);
    dep_004AFDCC;
    dep_004AFD7C(F38);
    v9C(0, dep_004C9D90 - 1, P);
    dep_004AFDBC;
  end;
end;
end.
