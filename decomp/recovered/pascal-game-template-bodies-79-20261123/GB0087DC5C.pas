unit GB0087DC5C;
interface
type
T0 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Integer;
end;
TCtx = record
  F0: T0;
  Pad0: array[0..51] of Byte;
  F38: Pointer;
end;
PCtx = ^TCtx;
TM = class(TObject)
  function dep_004CA154: Pointer;
end;
TObj = class(TObject)
  Pad0: array[0..188] of Byte;
  FC1: Boolean;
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
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  procedure v27; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v29; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v31; virtual; abstract;
  procedure v32; virtual; abstract;
  procedure v33; virtual; abstract;
  procedure V88(A: Integer; const P: TCtx); virtual; abstract;
  function dep_004CC5C8: TM;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TObj;
end;
TIt = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TL;
end;
PArr = ^TArr;
TArr = array[0..1000] of TIt;
TA0 = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TV0087DC5C = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TA0;
  procedure M(const P: TCtx);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD54(P: Pointer); stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
function TM.dep_004CA154: Pointer; begin Result := nil; end;
function TObj.dep_004CC5C8: TM; begin Result := nil; end;
function TL.dep_00424D50(I: Integer): TObj; begin Result := nil; end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD54(P: Pointer); stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TV0087DC5C.M(const P: TCtx);
var I: Integer; It: TIt; J: Integer; O: TObj;
begin
  dep_004AFD74($1700);
  dep_004AFDCC;
  for I := FA0.FC - 1 downto 0 do
  begin
    It := FA0.F8^[I];
    for J := It.F30.F8 - 1 downto 0 do
    begin
      O := It.F30.dep_00424D50(J);
      dep_004AFD54(P.F38);
      if O.FC1 then
        dep_004AFD7C(O.dep_004CC5C8.dep_004CA154);
      O.V88(P.F0.F50, P);
    end;
  end;
  dep_004AFDBC;
end;
end.
