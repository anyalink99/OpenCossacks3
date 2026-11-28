//00805300 224 GB00805300.TX.sub_00805300 @TX.sub_00805300
unit GB00805300;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TInner = record Pad: array[0..$4F] of Byte; F50: Integer; end;
PInner = ^TInner;
TPR = record F0: PInner; Pad: array[4..$37] of Byte; F38: Integer; Pad2: array[$3C..$67] of Byte; F68: TVec4; end;
PPR = ^TPR;
TS = class(TObject)
  function dep_004CA428: TVec4;
end;
TO1 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Pointer;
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
  procedure v23; virtual;
  procedure v24; virtual;
  procedure v25; virtual;
  procedure v26; virtual;
  procedure v27; virtual;
  procedure v28; virtual;
  procedure v29; virtual;
  procedure v30; virtual;
  procedure v31; virtual;
  procedure v32; virtual;
  procedure v33; virtual;
  procedure dep_v88(A: Integer; var R: TPR); virtual;
  function dep_004CC5C8: TS;
end;
TL = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Integer;
  function dep_00424D50(I: Integer): TO1;
end;
TItem = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL;
  Pad1: array[$34..$43] of Byte;
  F44: Boolean;
end;
TArr = array[0..0] of TItem;
PArr = ^TArr;
TL2 = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL2;
  procedure sub_00805300(P: PPR);
end;
procedure dep_004AFD74(A: Integer); stdcall;
procedure dep_004AFDCC;
procedure dep_004AFDBC;
procedure dep_004AFD54(A: Integer); stdcall;
procedure dep_004AFD7C(A: Integer); stdcall;
function dep_004CC288(P: Pointer): Integer;
function dep_004A7E28(const A, B: TVec4; E: Single): Boolean;
implementation
function TS.dep_004CA428: TVec4; begin end;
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
procedure TO1.v23; begin end;
procedure TO1.v24; begin end;
procedure TO1.v25; begin end;
procedure TO1.v26; begin end;
procedure TO1.v27; begin end;
procedure TO1.v28; begin end;
procedure TO1.v29; begin end;
procedure TO1.v30; begin end;
procedure TO1.v31; begin end;
procedure TO1.v32; begin end;
procedure TO1.v33; begin end;
procedure TO1.dep_v88(A: Integer; var R: TPR); begin end;
function TO1.dep_004CC5C8: TS; begin Result := nil; end;
function TL.dep_00424D50(I: Integer): TO1; begin Result := nil; end;
procedure dep_004AFD74(A: Integer); stdcall; begin end;
procedure dep_004AFDCC; begin end;
procedure dep_004AFDBC; begin end;
procedure dep_004AFD54(A: Integer); stdcall; begin end;
procedure dep_004AFD7C(A: Integer); stdcall; begin end;
function dep_004CC288(P: Pointer): Integer; begin Result := 0; end;
function dep_004A7E28(const A, B: TVec4; E: Single): Boolean; begin Result := False; end;
procedure TX.sub_00805300(P: PPR);
var I: Integer; Item: TItem; Z: Integer; J: Integer; O: TO1;
begin
  J := J; J := J; J := J; J := J; O := O; O := O; O := O;
  Z := Z;
  dep_004AFD74($1700);
  dep_004AFDCC;
  for I := FA0.FC - 1 downto 0 do begin
    Item := FA0.F8^[I];
    for J := Item.F30.F8 - 1 downto 0 do begin
      O := Item.F30.dep_00424D50(J);
      if Item.F44 then begin
        if not dep_004A7E28(O.dep_004CC5C8.dep_004CA428, P.F68, 0) then Continue;
      end;
      dep_004AFD54(P.F38);
      dep_004AFD7C(dep_004CC288(O.F14));
      O.dep_v88(P.F0.F50, P^);
    end;
  end;
  dep_004AFDBC;
end;
end.
