unit GB007FE088;
interface
type
TMatrix = record M: array[0..15] of Single; end;
TWR0 = class(TObject)
  Pad0: array[0..$4B] of Byte;
  F50: Integer;
end;
TR = record
  F0: TWR0;
  Pad0: array[0..$33] of Byte;
  F38: Pointer;
end;
TWM = class(TObject)
  function dep_007D00F0(var A: TMatrix): Boolean;
  function dep_004CA08C(A, B, C: Boolean): TMatrix;
  function dep_004CA1E0: TMatrix;
  function dep_004CA154: Pointer;
end;
TC007C3160 = class(TWM) end;
TWO = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: Pointer;
  Pad1: array[0..$7] of Byte;
  F20: Boolean;
  F21: Boolean;
  F22: Boolean;
  F23: Boolean;
  function dep_004CC5C8: TWM;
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
  procedure V88(A: Integer; const R: TR); virtual;
end;
TWL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_00424D50(I: Integer): TWO;
end;
TWI = class(TObject)
  Pad0: array[0..$2B] of Byte;
  F30: TWL;
  Pad1: array[0..$1B] of Byte;
  F50: Byte;
end;
TWA = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: array of TWI;
  FC: Integer;
end;
TV007FE088 = class(TObject)
  Pad0: array[0..$9B] of Byte;
  FA0: TWA;
  procedure sub_007FE088(const R: TR);
end;
procedure dep_004AFD74(Mode: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD54(P: Pointer); stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
function dep_004CC288(P: Pointer): Pointer;
implementation
function dep_004CC288(P: Pointer): Pointer;
begin Result := nil; end;
procedure dep_004AFD74(Mode: Cardinal); stdcall;
begin end;
procedure dep_004AFDCC; stdcall;
begin end;
procedure dep_004AFDBC; stdcall;
begin end;
procedure dep_004AFD54(P: Pointer); stdcall;
begin end;
procedure dep_004AFD7C(P: Pointer); stdcall;
begin end;
function TWM.dep_004CA08C(A, B, C: Boolean): TMatrix;
begin end;
function TWM.dep_004CA1E0: TMatrix;
begin end;
function TWM.dep_007D00F0(var A: TMatrix): Boolean;
begin Result := False; end;
function TWM.dep_004CA154: Pointer;
begin Result := nil; end;
function TWO.dep_004CC5C8: TWM;
begin Result := nil; end;
procedure TWO.V0;
begin end;
procedure TWO.V1;
begin end;
procedure TWO.V2;
begin end;
procedure TWO.V3;
begin end;
procedure TWO.V4;
begin end;
procedure TWO.V5;
begin end;
procedure TWO.V6;
begin end;
procedure TWO.V7;
begin end;
procedure TWO.V8;
begin end;
procedure TWO.V9;
begin end;
procedure TWO.V10;
begin end;
procedure TWO.V11;
begin end;
procedure TWO.V12;
begin end;
procedure TWO.V13;
begin end;
procedure TWO.V14;
begin end;
procedure TWO.V15;
begin end;
procedure TWO.V16;
begin end;
procedure TWO.V17;
begin end;
procedure TWO.V18;
begin end;
procedure TWO.V19;
begin end;
procedure TWO.V20;
begin end;
procedure TWO.V21;
begin end;
procedure TWO.V22;
begin end;
procedure TWO.V23;
begin end;
procedure TWO.V24;
begin end;
procedure TWO.V25;
begin end;
procedure TWO.V26;
begin end;
procedure TWO.V27;
begin end;
procedure TWO.V28;
begin end;
procedure TWO.V29;
begin end;
procedure TWO.V30;
begin end;
procedure TWO.V31;
begin end;
procedure TWO.V32;
begin end;
procedure TWO.V33;
begin end;
procedure TWO.V88(A: Integer; const R: TR);
begin end;
function TWL.dep_00424D50(I: Integer): TWO;
begin Result := nil; end;
procedure TV007FE088.sub_007FE088(const R: TR);
var M: TMatrix; I: Integer; Item: TWI; J: Integer; Obj: TWO;
begin
  dep_004AFD74($1700);
  dep_004AFDCC;
  for I := FA0.FC - 1 downto 0 do begin
    Item := FA0.F8[I];
    case Item.F50 of
    0:
    for J := Item.F30.F8 - 1 downto 0 do begin
      Obj := Item.F30.dep_00424D50(J);
      dep_004AFD54(R.F38);
      if Obj.F20 or Obj.F21 or Obj.F22 then begin
        if Obj.F21 or Obj.F22 then M := Obj.dep_004CC5C8.dep_004CA08C(Obj.F20, Obj.F21, Obj.F22)
        else M := Obj.dep_004CC5C8.dep_004CA1E0;
        dep_004AFD7C(@M);
      end else
        dep_004AFD7C(Obj.dep_004CC5C8.dep_004CA154);
      if Obj.F23 then
        if Obj.dep_004CC5C8 is TC007C3160 then
          if Obj.dep_004CC5C8.dep_007D00F0(M) then dep_004AFD7C(@M);
      dep_004AFD7C(dep_004CC288(Obj.F14));
      Obj.V88(R.F0.F50, R);
    end;
    1:
    for J := 0 to Item.F30.F8 - 1 do begin
      Obj := Item.F30.dep_00424D50(J);
      dep_004AFD54(R.F38);
      if Obj.F20 or Obj.F21 or Obj.F22 then begin
        if Obj.F21 or Obj.F22 then M := Obj.dep_004CC5C8.dep_004CA08C(Obj.F20, Obj.F21, Obj.F22)
        else M := Obj.dep_004CC5C8.dep_004CA1E0;
        dep_004AFD7C(@M);
      end else
        dep_004AFD7C(Obj.dep_004CC5C8.dep_004CA154);
      if Obj.F23 then
        if Obj.dep_004CC5C8 is TC007C3160 then
          if Obj.dep_004CC5C8.dep_007D00F0(M) then dep_004AFD7C(@M);
      dep_004AFD7C(dep_004CC288(Obj.F14));
      Obj.V88(R.F0.F50, R);
    end;
    end;
  end;
  dep_004AFDBC;
end;
end.
