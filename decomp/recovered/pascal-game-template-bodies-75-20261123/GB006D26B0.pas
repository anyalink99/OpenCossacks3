unit GB006D26B0;
interface
{$G+}
uses GC006D26B0;
type
TS8 = set of 0..7;
TG = record
  Pad0: array[0..$8B] of Byte;
  F8C: TS8;
  F8D: TS8;
end;
PG = ^TG;
TE = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad1: array[0..$84-$31-1] of Byte;
  F84: Integer;
  function dep_0085AAE4: Boolean;
  procedure dep_0085AB7C(B: Byte);
end;
TPR = record
  Pad0: array[0..$53] of Byte;
  F54: Integer;
  Pad1: array[0..$64-$58-1] of Byte;
  F64: PG;
  Pad2: array[0..$103-$68-1] of Byte;
  F103: Boolean;
end;
PPR = ^TPR;
{$A1}
TS = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  F31: Boolean;
  Pad1: array[0..$40-$32-1] of Byte;
  F40: TVec3;
  Pad2: array[0..$68-$4C-1] of Byte;
  F68: ByteBool;
  F69: ByteBool;
  F6A: Boolean;
  F6B: Boolean;
  F6C: Boolean;
  F6D: Boolean;
  F6E: Boolean;
  F6F: Byte;
  F70: Byte;
  F71: Byte;
  Pad3: array[0..1] of Byte;
  F74: Single;
  F78: Byte;
  F79: Byte;
  F7A: Byte;
  Pad4: Byte;
  F7C: Integer;
  F80: Integer;
  F84: TVec4;
  F94: Single;
  F98: Single;
  F9C: Single;
  FA0: Boolean;
  Pad5: array[0..2] of Byte;
  FA4: TVec4;
  FB4: TVec4;
  FC4: TVec4;
  FD4: TVec4;
  FE4: TVec4;
  FF4: TVec4;
  F104: TVec4;
  F114: TVec4;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
  F130: Byte;
  Pad6: array[0..2] of Byte;
  F134: Integer;
  function dep_006D2B5C: Integer;
  function dep_006CD408: Boolean;
  function dep_006CD428: Boolean;
  function dep_006CD4A8: Boolean;
  function dep_006CD520: Boolean;
  function dep_006CD348: Boolean;
  function dep_006CD368: Boolean;
  function dep_006CD388: Boolean;
  function dep_006CD3A8: Boolean;
  function dep_006CD3C8: Boolean;
  function dep_006CD3E8: Boolean;
  function dep_006CD488: Boolean;
  function dep_006CD4C8: Boolean;
  function dep_006CD4E4: Boolean;
  function dep_006CD500: Boolean;
  function dep_006CD468: Boolean;
  function dep_006CD540: Boolean;
  function dep_006CD448: Boolean;
  function dep_006D17F0: TE;
  procedure sub_006D26B0(P: PPR);
end;
{$A8}
function dep_004A3858(const A, B: TVec3): Boolean;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_0088F940(var G: TG);
procedure dep_0088FC8C(var G: TG; A, B: Integer);
procedure dep_0088F0E0(var G: TG; A: Byte; B: Boolean);
procedure dep_0088F0F0(var G: TG; A: Byte);
procedure dep_0088FB34(var G: TG; A: Byte; S: Single);
procedure dep_0088FB78(var G: TG; A, B: Byte);
procedure dep_0088FAF8(var G: TG; A: Boolean);
procedure dep_0088F608(var G: TG; A: Integer; const V: TVec4);
procedure dep_0088F650(var G: TG; A: Integer; const V: TVec4);
procedure dep_0088F5C0(var G: TG; A: Integer; const V: TVec4);
procedure dep_0088F698(var G: TG; A: Integer; const V: TVec4);
procedure dep_0088F720(var G: TG; A: Integer; B: Integer);
procedure dep_0088F244(var G: TG; E: TE; const R: TPR);
procedure dep_0088F1B8(var G: TG; E: TE; const R: TPR; O: TObject);
implementation
function TE.dep_0085AAE4: Boolean; begin Result := False; end;
procedure TE.dep_0085AB7C(B: Byte); begin end;
function TS.dep_006D2B5C: Integer; begin Result := 0; end;
function TS.dep_006CD408: Boolean; begin Result := False; end;
function TS.dep_006CD428: Boolean; begin Result := False; end;
function TS.dep_006CD4A8: Boolean; begin Result := False; end;
function TS.dep_006CD520: Boolean; begin Result := False; end;
function TS.dep_006CD348: Boolean; begin Result := False; end;
function TS.dep_006CD368: Boolean; begin Result := False; end;
function TS.dep_006CD388: Boolean; begin Result := False; end;
function TS.dep_006CD3A8: Boolean; begin Result := False; end;
function TS.dep_006CD3C8: Boolean; begin Result := False; end;
function TS.dep_006CD3E8: Boolean; begin Result := False; end;
function TS.dep_006CD488: Boolean; begin Result := False; end;
function TS.dep_006CD4C8: Boolean; begin Result := False; end;
function TS.dep_006CD4E4: Boolean; begin Result := False; end;
function TS.dep_006CD500: Boolean; begin Result := False; end;
function TS.dep_006CD468: Boolean; begin Result := False; end;
function TS.dep_006CD540: Boolean; begin Result := False; end;
function TS.dep_006CD448: Boolean; begin Result := False; end;
function TS.dep_006D17F0: TE; begin Result := nil; end;
function dep_004A3858(const A, B: TVec3): Boolean; begin Result := False; end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_0088F940(var G: TG); begin end;
procedure dep_0088FC8C(var G: TG; A, B: Integer); begin end;
procedure dep_0088F0E0(var G: TG; A: Byte; B: Boolean); begin end;
procedure dep_0088F0F0(var G: TG; A: Byte); begin end;
procedure dep_0088FB34(var G: TG; A: Byte; S: Single); begin end;
procedure dep_0088FB78(var G: TG; A, B: Byte); begin end;
procedure dep_0088FAF8(var G: TG; A: Boolean); begin end;
procedure dep_0088F608(var G: TG; A: Integer; const V: TVec4); begin end;
procedure dep_0088F650(var G: TG; A: Integer; const V: TVec4); begin end;
procedure dep_0088F5C0(var G: TG; A: Integer; const V: TVec4); begin end;
procedure dep_0088F698(var G: TG; A: Integer; const V: TVec4); begin end;
procedure dep_0088F720(var G: TG; A: Integer; B: Integer); begin end;
procedure dep_0088F244(var G: TG; E: TE; const R: TPR); begin end;
procedure dep_0088F1B8(var G: TG; E: TE; const R: TPR; O: TObject); begin end;
procedure TS.sub_006D26B0(P: PPR);
var E: TE;
begin
  if FA0 then begin
    if not dep_004A3858(dep_008F4A98, F40) then dep_0088F940(P.F64^);
    if dep_006D2B5C > 0 then begin
      if dep_006CD408 or dep_006CD428 then dep_0088F940(P.F64^);
      if (dep_006CD4A8 and not (0 in P.F64^.F8D)) or dep_006CD520 then begin
        dep_004AFCA4(@F84);
        dep_0088FC8C(P.F64^, F80, F7C);
        dep_0088F0E0(P.F64^, 3, F6A);
        dep_0088FB34(P.F64^, F78, F94);
      end else begin
        if dep_006CD348 then begin
          if dep_006CD4C8 then dep_0088F608(P.F64^, $404, FB4);
          if dep_006CD4E4 then dep_0088F608(P.F64^, $405, FF4);
        end;
        if dep_006CD368 then begin
          if dep_006CD4C8 then dep_0088F650(P.F64^, $404, FC4);
          if dep_006CD4E4 then dep_0088F650(P.F64^, $405, F104);
          dep_0088FB34(P.F64^, F79, F98);
        end;
        if dep_006CD388 then begin
          if dep_006CD4C8 then dep_0088F5C0(P.F64^, $404, FA4);
          if dep_006CD4E4 then dep_0088F5C0(P.F64^, $405, FE4);
        end;
        if dep_006CD3A8 then begin
          if dep_006CD4C8 then dep_0088F698(P.F64^, $404, FD4);
          if dep_006CD4E4 then dep_0088F698(P.F64^, $405, F114);
        end;
        if dep_006CD3C8 then begin
          if dep_006CD4C8 then dep_0088F650(P.F64^, $404, FC4);
          if dep_006CD4E4 then dep_0088F650(P.F64^, $405, F104);
          dep_0088FB34(P.F64^, F7A, F9C);
        end;
        if dep_006CD3E8 then begin
          if dep_006CD4C8 then dep_0088F720(P.F64^, $404, F124);
          if dep_006CD4E4 then dep_0088F720(P.F64^, $405, F128);
        end;
        if dep_006CD488 then begin
          dep_004AFCA4(@F84);
          dep_0088FC8C(P.F64^, F80, F7C);
          dep_0088F0E0(P.F64^, 3, F6A);
          dep_0088FB34(P.F64^, F78, F94);
        end;
      end;
    end;
    if dep_006CD500 and F6B then begin
      if P.F54 > 0 then Dec(P.F54);
      if P.F54 = 0 then dep_0088F0F0(P.F64^, 7);
    end;
    if dep_006CD468 and not P.F103 then begin
      dep_0088F0E0(P.F64^, 2, F6C);
      dep_0088F0E0(P.F64^, 0, F6E);
      dep_0088FB78(P.F64^, F6F, F70);
      dep_0088FB34(P.F64^, F71, F74);
    end;

    if F69 <> F31 then dep_0088F0E0(P.F64^, 5, F69);

    if F68 <> F30 then dep_0088FAF8(P.F64^, F68);
    if dep_006CD540 and ((4 in P.F64^.F8C) <> F6D) then dep_0088F0E0(P.F64^, 4, F6D);
    if dep_006CD448 then begin
      E := dep_006D17F0;
      if (E <> nil) and E.F30 and E.dep_0085AAE4 then begin
        dep_0088F244(P.F64^, E, P^);
        if F12C <> 0 then begin
          E.F84 := F134;
          E.dep_0085AB7C(F130);
          dep_0088F1B8(P.F64^, E, P^, Self);
        end;
      end;
    end;
  end;
  FA0 := False;
end;
end.
