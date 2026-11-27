unit GB00801680;
interface
type
TMatrix = array[0..15] of Single;
TPMat = ^TMatrix;
TVA = array[0..99] of Pointer;
PVA = ^TVA;
TP = class(TObject)
  Pad0: array[4..$37] of Byte;
  F38: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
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
end;
T14 = class(TObject) end;
T4CC = class(TObject)
  procedure dep_004CA08C(A, B, C: Byte; var M: TMatrix);
  procedure dep_004CA1E0(var M: TMatrix);
  function dep_004CA154: TPMat;
end;
TOb = class(TObject)
  Pad0: array[4..$13] of Byte;
  F14: T14;
  F18, F19, F1A: Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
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
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34(Code: Pointer; Data: TP); virtual;
  function dep_004CC5C8: T4CC;
end;
TList = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Integer;
  function dep_00424D50(I: Integer): TOb;
end;
TE = class(TObject)
  Pad0: array[4..$2F] of Byte;
  F30: TList;
end;
TEA = array[0..1000] of TE;
TL = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: ^TEA;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[4..$9F] of Byte;
  FA0: TL;
  procedure sub_00801680(P: TP);
end;
procedure dep_004AFD74(M: Integer); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD54(T: Integer); stdcall;
procedure dep_004AFD7C(M: TPMat); stdcall;
function dep_004CC288(O: T14): TPMat;
implementation
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.V2; begin end;
procedure TP.V3; begin end;
procedure TP.V4; begin end;
procedure TP.V5; begin end;
procedure TP.V6; begin end;
procedure TP.V7; begin end;
procedure TP.V8; begin end;
procedure TP.V9; begin end;
procedure TP.V10; begin end;
procedure TP.V11; begin end;
procedure TP.V12; begin end;
procedure TP.V13; begin end;
procedure TP.V14; begin end;
procedure TP.V15; begin end;
procedure TP.V16; begin end;
procedure TP.V17; begin end;
procedure TP.V18; begin end;
procedure TP.V19; begin end;
procedure TOb.V0; begin end;
procedure TOb.V1; begin end;
procedure TOb.V2; begin end;
procedure TOb.V3; begin end;
procedure TOb.V4; begin end;
procedure TOb.V5; begin end;
procedure TOb.V6; begin end;
procedure TOb.V7; begin end;
procedure TOb.V8; begin end;
procedure TOb.V9; begin end;
procedure TOb.V10; begin end;
procedure TOb.V11; begin end;
procedure TOb.V12; begin end;
procedure TOb.V13; begin end;
procedure TOb.V14; begin end;
procedure TOb.V15; begin end;
procedure TOb.V16; begin end;
procedure TOb.V17; begin end;
procedure TOb.V18; begin end;
procedure TOb.V19; begin end;
procedure TOb.V20; begin end;
procedure TOb.V21; begin end;
procedure TOb.V22; begin end;
procedure TOb.V23; begin end;
procedure TOb.V24; begin end;
procedure TOb.V25; begin end;
procedure TOb.V26; begin end;
procedure TOb.V27; begin end;
procedure TOb.V28; begin end;
procedure TOb.V29; begin end;
procedure TOb.V30; begin end;
procedure TOb.V31; begin end;
procedure TOb.V32; begin end;
procedure TOb.V33; begin end;
procedure TP.V20; begin end;
procedure TOb.V34(Code: Pointer; Data: TP); begin end;
procedure T4CC.dep_004CA08C(A, B, C: Byte; var M: TMatrix); begin end;
procedure T4CC.dep_004CA1E0(var M: TMatrix); begin end;
function T4CC.dep_004CA154: TPMat; begin Result := nil; end;
function TOb.dep_004CC5C8: T4CC; begin Result := nil; end;
function TList.dep_00424D50(I: Integer): TOb; begin Result := nil; end;
procedure dep_004AFD74(M: Integer); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD54(T: Integer); stdcall; begin end;
procedure dep_004AFD7C(M: TPMat); stdcall; begin end;
function dep_004CC288(O: T14): TPMat; begin Result := nil; end;
procedure TX.sub_00801680(P: TP);
var I, J: Integer; E: TE; M: TMatrix; O: TOb;
begin
  dep_004AFD74($1700);
  dep_004AFDCC;
  for I := FA0.FC - 1 downto 0 do begin
    E := FA0.F8^[I];
    for J := E.F30.F8 - 1 downto 0 do begin
      O := E.F30.dep_00424D50(J);
      dep_004AFD54(P.F38);
      if (O.F18 <> 0) or (O.F19 <> 0) or (O.F1A <> 0) then begin
        if (O.F19 <> 0) or (O.F1A <> 0) then
          O.dep_004CC5C8.dep_004CA08C(O.F18, O.F19, O.F1A, M)
        else
          O.dep_004CC5C8.dep_004CA1E0(M);
        dep_004AFD7C(@M);
      end else
        dep_004AFD7C(O.dep_004CC5C8.dep_004CA154);
      dep_004AFD7C(dep_004CC288(O.F14));
      O.V34(PVA(PPointer(P)^)^[20], TP(Integer(P) * 1));
    end;
  end;
  dep_004AFDBC;
end;
end.
