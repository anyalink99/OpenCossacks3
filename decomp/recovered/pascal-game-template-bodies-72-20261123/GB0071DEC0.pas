unit GB0071DEC0;
interface
type
TY = class(TObject) end;
TX = class(TObject)
  function dep_00572DF0(I: Integer): TY;
end;
TM = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
  procedure dep_0078E320(Y: TY);
  procedure dep_0078E444(I: Integer);
  procedure dep_0078EDBC;
end;
TG = class;
TG34 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TG;
end;
TG = class(TObject)
  F4: Integer;
  Pad0: array[0..$34-9] of Byte;
  F34: TG34;
  function dep_0078F90C(const S: AnsiString): TM;
  function dep_0078FE38: TM;
  function dep_0078F8BC: TX;
end;
TW168 = class(TObject)
  Pad0: array[0..$78-5] of Byte;
  F78: Boolean;
  procedure dep_0074753C;
end;
TW10 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TG;
  Pad1: array[0..$168-$64-1] of Byte;
  F168: TW168;
end;
TD4 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: AnsiString;
  F38: Integer;
  F3C: AnsiString;
  F40: Integer;
  F44: AnsiString;
  F48: Integer;
  F4C: Boolean;
  Pad1: array[0..$54-$4D-1] of Byte;
  F54: AnsiString;
end;
TD00437030 = class(TObject)
  constructor dep_00437030;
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
  procedure SetX(V: Integer); virtual;
end; TD00437030C = class of TD00437030;
TQ = class(TObject)
  F4: Integer;
end;
TE = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TD00437030;
  Pad1: array[0..$B0-$64-1] of Byte;
  FB0: AnsiString;
  Pad2: array[0..$B8-$B4-1] of Byte;
  FB8: TG;
  procedure dep_0072B70C;
end;
TV0071DEC0 = class(TObject)
  F4: TD4;
  Pad0: array[0..$10-9] of Byte;
  F10: TW10;
  Pad1: array[0..$5C-$14-1] of Byte;
  F5C: TE;
  Pad2: array[0..$70-$60-1] of Byte;
  F70: TM;
  F74: TM;
  F78: TM;
  procedure sub_0071DEC0;
end;
var dep_0043087C: TD00437030C;
implementation
function TX.dep_00572DF0(I: Integer): TY; begin Result := nil; end;
procedure TM.dep_0078E320(Y: TY); begin end;
procedure TM.dep_0078E444(I: Integer); begin end;
procedure TM.dep_0078EDBC; begin end;
function TG.dep_0078F90C(const S: AnsiString): TM; begin Result := nil; end;
function TG.dep_0078FE38: TM; begin Result := nil; end;
function TG.dep_0078F8BC: TX; begin Result := nil; end;
procedure TW168.dep_0074753C; begin end;
constructor TD00437030.dep_00437030; begin end;
procedure TD00437030.V0; begin end;
procedure TD00437030.V1; begin end;
procedure TD00437030.V2; begin end;
procedure TD00437030.V3; begin end;
procedure TD00437030.V4; begin end;
procedure TD00437030.V5; begin end;
procedure TD00437030.V6; begin end;
procedure TD00437030.V7; begin end;
procedure TD00437030.V8; begin end;
procedure TD00437030.V9; begin end;
procedure TD00437030.V10; begin end;
procedure TD00437030.V11; begin end;
procedure TD00437030.V12; begin end;
procedure TD00437030.V13; begin end;
procedure TD00437030.V14; begin end;
procedure TD00437030.V15; begin end;
procedure TD00437030.V16; begin end;
procedure TD00437030.V17; begin end;
procedure TD00437030.V18; begin end;
procedure TD00437030.SetX(V: Integer); begin end;
procedure TE.dep_0072B70C; begin end;
procedure TV0071DEC0.sub_0071DEC0;
var D: TD4; G: TG; N: TM; E: TE; P: TE; Q: TQ;
begin
  D := F4;
  F70 := F10.F60.dep_0078F90C(D.F34);
  if F70 = nil then begin
    G := F10.F60;
    N := G.dep_0078FE38;
    F70 := N;
    N.dep_0078E320(G.F34.F60.dep_0078F8BC.dep_00572DF0(D.F38));
    F70.FC := D.F34;
    F70.dep_0078E444(0);
  end else
    F70.dep_0078EDBC;
  if D.F4C then begin
    F74 := F10.F60.dep_0078F90C(D.F3C);
    if F74 = nil then begin
      F74 := F10.F60.dep_0078FE38;
      F74.FC := D.F3C;
      F74.dep_0078E320(F10.F60.dep_0078F8BC.dep_00572DF0(D.F40));
      F74.dep_0078E444(0);
    end else
      F74.dep_0078EDBC;
    F78 := F10.F60.dep_0078F90C(D.F44);
    if F78 = nil then begin
      F78 := F10.F60.dep_0078FE38;
      F78.FC := D.F44;
      F78.dep_0078E320(F10.F60.dep_0078F8BC.dep_00572DF0(D.F48));
      F78.dep_0078E444(0);
    end else
      F78.dep_0078EDBC;
  end;
  E := F5C;
  if E.FB0 = '' then E.FB0 := F4.F54;
  F5C.dep_0072B70C;
  F10.F168.dep_0074753C;
  F10.F168.F78 := False;
  with F5C do begin
    F60 := dep_0043087C.dep_00437030;
    G := FB8;
    if G <> nil then F60.SetX(G.F4);
  end;
end;
end.
