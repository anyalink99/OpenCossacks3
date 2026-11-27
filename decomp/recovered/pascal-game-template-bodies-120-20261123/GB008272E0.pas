unit GB008272E0;
interface
type
TX = class;
TRci = class;
T89E = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_0089E0F0(X: Integer);
end;
TItem = class;
TItemProc = procedure(const P; It: TItem) of object;
TItem = class(TObject)
  F4: T89E;
  Pad0: array[0..$28-9] of Byte;
  F28: TItemProc;
  F30: Pointer;
end;
PItems = ^TItems;
TItems = array[0..100000] of TItem;
TL3 = class(TObject)
  F4: Integer;
  F8: PItems;
  FC: Integer;
end;
TEF4 = class(TObject)
  F4: TL3;
end;
TE14 = class(TObject)
  F4: TEF4;
  F8: Integer;
end;
PEs = ^TEs;
TEs = array[0..100000] of TE14;
TL2 = class(TObject)
  F4: Integer;
  F8: PEs;
  FC: Integer;
end;
TG = class(TObject)
  F4: TL2;
end;
TB0 = class(TObject)
  F4: TG;
  F8: TG;
end;
T190 = class(TObject)
  Pad0: array[0..$81-5] of Byte;
  F81: Byte;
  Pad1: array[0..1] of Byte;
  F84: Integer;
  function dep_0085ABF8: Integer;
  function dep_0085AF74(X: Integer): Integer;
  procedure dep_0085B184(X: Integer);
  procedure dep_0085AB7C(B: Byte);
end;
T58 = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: T190;
end;
T64 = class(TObject)
  procedure dep_0088F244(O: T190; const P);
  procedure dep_0088F1B8(O: T190; const P; X: TX);
end;
TRci = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: T64;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TB4 = class(TObject)
  procedure dep_0089DD90(It: TItem);
end;
TB8 = class(TObject)
  procedure dep_004AA56C(P: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: T58;
  Pad1: array[0..$1B0-$5C-1] of Byte;
  F1B0: TB0;
  F1B4: TB4;
  F1B8: TB8;
  procedure sub_008272E0(P: TRci; Mode: Byte);
end;
var dep_008FA70C, dep_008FA708: Integer;
implementation
procedure T89E.dep_0089E0F0(X: Integer); begin end;
function T190.dep_0085ABF8: Integer; begin Result := 0; end;
function T190.dep_0085AF74(X: Integer): Integer; begin Result := 0; end;
procedure T190.dep_0085B184(X: Integer); begin end;
procedure T190.dep_0085AB7C(B: Byte); begin end;
procedure T64.dep_0088F244(O: T190; const P); begin end;
procedure T64.dep_0088F1B8(O: T190; const P; X: TX); begin end;
procedure TB4.dep_0089DD90(It: TItem); begin end;
procedure TB8.dep_004AA56C(P: Pointer); begin end;
procedure TX.sub_008272E0(P: TRci; Mode: Byte);
var I: Integer; G: TG; E: TE14; Flag: Boolean; R1C, R20, R24: Integer; Save84: Integer; Save81: Byte;
  J: Integer; L: TEF4; It: TItem;
begin
  if P.F102 then G := F1B0.F8 else G := F1B0.F4;
  if Mode <> 0 then begin
    R20 := F58.F190.dep_0085ABF8;
    Save84 := F58.F190.F84;
    Save81 := F58.F190.F81;
    if R20 <> 0 then P.F64.dep_0088F244(F58.F190, Pointer(P)^);
    if P.F102 then R24 := F58.F190.dep_0085AF74(-7) else R24 := 0;
    if R24 <> 0 then begin
      F58.F190.dep_0085B184(-7);
      P.F64.dep_0088F1B8(F58.F190, Pointer(P)^, Self);
    end;
  end else begin
    R20 := 0;
    R24 := 0;
  end;
  for I := 0 to G.F4.FC - 1 do begin
    E := G.F4.F8^[I];
    Flag := False;
    R1C := 0;
    L := E.F4;
    Inc(dep_008FA70C, L.F4.FC);
    for J := L.F4.FC - 1 downto 0 do
      if L.F4.F8^[J].F4.FC > 0 then begin
        if not Flag then begin
          R1C := 0;
          Flag := True;
          if Mode = 1 then begin
            R1C := F58.F190.dep_0085AF74(E.F8);
            if R1C <> 0 then begin
              F58.F190.dep_0085B184(E.F8);
              P.F64.dep_0088F1B8(F58.F190, Pointer(P)^, Self);
            end;
          end;
        end;
        Inc(dep_008FA708);
        It := L.F4.F8^[J];
        if It.F30 = nil then begin
          It.F28(Pointer(P)^, It);
          It.F4.dep_0089E0F0(0);
        end else begin
          F1B4.dep_0089DD90(It);
          F1B8.dep_004AA56C(It.F30);
        end;
      end;
    if R1C <> 0 then P.F64.dep_0088F244(F58.F190, Pointer(P)^);
  end;
  if R24 <> 0 then P.F64.dep_0088F244(F58.F190, Pointer(P)^);
  if R20 <> 0 then begin
    F58.F190.F84 := Save84;
    F58.F190.dep_0085AB7C(Save81);
    P.F64.dep_0088F1B8(F58.F190, Pointer(P)^, Self);
  end;
end;
end.
