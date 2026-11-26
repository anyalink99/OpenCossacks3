unit GB00881260;
interface
type
TEv = procedure of object;
PPtrs = ^TPtrs;
TPtrs = array[0..100] of Pointer;
TQR = record VMT: PPtrs; Pad: array[0..$38-5] of Byte; F38: Pointer; end;
PQR = ^TQR;
TQ = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Pointer;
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
  procedure V20; virtual; abstract;
end;
TE = class(TObject)
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure w4; virtual; abstract;
  procedure w5; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  procedure w10; virtual; abstract;
  procedure w11; virtual; abstract;
  procedure w12; virtual; abstract;
  procedure w13; virtual; abstract;
  procedure w14; virtual; abstract;
  procedure w15; virtual; abstract;
  procedure w16; virtual; abstract;
  procedure w17; virtual; abstract;
  procedure w18; virtual; abstract;
  procedure w19; virtual; abstract;
  procedure w20; virtual; abstract;
  procedure w21; virtual; abstract;
  procedure w22; virtual; abstract;
  procedure w23; virtual; abstract;
  procedure w24; virtual; abstract;
  procedure w25; virtual; abstract;
  procedure w26; virtual; abstract;
  procedure w27; virtual; abstract;
  procedure w28; virtual; abstract;
  procedure w29; virtual; abstract;
  procedure w30; virtual; abstract;
  procedure w31; virtual; abstract;
  procedure w32; virtual; abstract;
  procedure w33; virtual; abstract;
  procedure V34(C: Pointer; const D: TQR); virtual; abstract;
  function dep_004CC5C8: Pointer;
end;
TL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  function dep_00424D50(I: Integer): TE;
end;
TOb = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL;
end;
PArr = ^TArr;
TArr = array[0..1000] of TOb;
TA0 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: PArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  procedure sub_00881260(P: PQR);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD54(M: Pointer); stdcall;
procedure dep_004AFD7C(M: Pointer); stdcall;
procedure dep_004AFDBC; stdcall;
function dep_004CA154(P: Pointer): Pointer;
implementation
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD54(M: Pointer); stdcall; begin end;
procedure dep_004AFD7C(M: Pointer); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
function dep_004CA154(P: Pointer): Pointer; begin Result := nil; end;
function TE.dep_004CC5C8: Pointer; begin Result := nil; end;
function TL.dep_00424D50(I: Integer): TE; begin Result := nil; end;
procedure TX.sub_00881260(P: PQR);
var I: Integer; J: Integer; E: TE;
begin
  dep_004AFD74($1700);
  dep_004AFDCC;
  for I := FA0.FC - 1 downto 0 do begin
    with FA0.F8^[I] do
    for J := F30.F8 - 1 downto 0 do begin
      E := F30.dep_00424D50(J);
      dep_004AFD54(P^.F38);
      dep_004AFD7C(dep_004CA154(E.dep_004CC5C8));
      E.V34(P^.VMT^[20], P^);
    end;
  end;
  dep_004AFDBC;
end;
end.
