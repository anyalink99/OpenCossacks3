unit GB006D549C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TG = record
  Pad0: array[0..$8C-1] of Byte;
  F8C, F8D: TES;
end;
PG = ^TG;
T48 = class;
TR = record
  Pad0: array[0..$48-1] of Byte;
  F48: T48;
  Pad1: array[0..$54-$4C-1] of Byte;
  F54: Integer;
  Pad2: array[0..$64-$58-1] of Byte;
  F64: PG;
  Pad3: array[0..$103-$68-1] of Byte;
  F103: Boolean;
end;
PR = ^TR;
T48 = class(TObject)
  procedure dep_004F00DC(const R: TR);
end;
TFA0 = class(TObject)
  procedure dep_004EF810(const R: TR);
end;
TGO = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TFA0;
end;
TC004C6DAC = class(TGO)
end;
TM = class(TObject)
  procedure dep_004ECBC8(const R: TR; O: TObject);
end;
TS = class(TObject)
  function dep_004EF158: TM;
end;
T18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TS;
  procedure dep_004F025C(const R: TR);
end;
{$A1}
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
  Pad1: array[0..$76-$1C-1] of Byte;
  F76, F77, F78, F79, F7A, F7B, F7C, F7D, F7E, F7F, F80, F81, F82, F83, F84, F85: Boolean;
  F86, F87: Boolean;
  F88, F89, F8A, F8B, F8C, F8D: Byte;
  Pad2: array[0..1] of Byte;
  F90, F94, F98, F9C: Single;
  FA0: Boolean;
  Pad3: array[0..2] of Byte;
  FA4, FB4, FC4, FD4, FE4, FF4, F104, F114: TVec4;
  F124, F128: Integer;
  F12C: Boolean;
  Pad4: array[0..2] of Byte;
  F130, F134: Integer;
  F138: TVec4;
  F148: Byte;
  function dep_006D5844: Boolean;
  function dep_006D5830: Boolean;
  function dep_004CC5C8: TGO;
  procedure sub_006D549C(R: PR);
end;
{$A8}
procedure dep_004BE960;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_0088FC8C(const G: TG; A, B: Integer);
procedure dep_0088F0E0(const G: TG; K: Byte; B: Boolean);
procedure dep_0088FB34(const G: TG; B: Byte; S: Single);
procedure dep_0088F608(const G: TG; K: Integer; const V: TVec4);
procedure dep_0088F650(const G: TG; K: Integer; const V: TVec4);
procedure dep_0088F5C0(const G: TG; K: Integer; const V: TVec4);
procedure dep_0088F698(const G: TG; K: Integer; const V: TVec4);
procedure dep_0088F720(const G: TG; K: Integer; V: Integer);
procedure dep_0088F0F0(const G: TG; K: Byte);
procedure dep_0088FB78(const G: TG; A, B: Byte);
procedure dep_0088FB14(const G: TG; B: Byte);
implementation
procedure dep_0088FC8C(const G: TG; A, B: Integer); begin end;
procedure dep_0088F0E0(const G: TG; K: Byte; B: Boolean); begin end;
procedure dep_0088FB34(const G: TG; B: Byte; S: Single); begin end;
procedure dep_0088F608(const G: TG; K: Integer; const V: TVec4); begin end;
procedure dep_0088F650(const G: TG; K: Integer; const V: TVec4); begin end;
procedure dep_0088F5C0(const G: TG; K: Integer; const V: TVec4); begin end;
procedure dep_0088F698(const G: TG; K: Integer; const V: TVec4); begin end;
procedure dep_0088F720(const G: TG; K: Integer; V: Integer); begin end;
procedure dep_0088F0F0(const G: TG; K: Byte); begin end;
procedure dep_0088FB78(const G: TG; A, B: Byte); begin end;
procedure dep_0088FB14(const G: TG; B: Byte); begin end;
procedure TFA0.dep_004EF810(const R: TR); begin end;
procedure TM.dep_004ECBC8(const R: TR; O: TObject); begin end;
function TS.dep_004EF158: TM; begin Result := nil; end;
procedure T48.dep_004F00DC(const R: TR); begin end;
procedure T18.dep_004F025C(const R: TR); begin end;
function TV.dep_006D5844: Boolean; begin Result := False; end;
function TV.dep_006D5830: Boolean; begin Result := False; end;
function TV.dep_004CC5C8: TGO; begin Result := nil; end;
procedure dep_004BE960; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure TV.sub_006D549C(R: PR);
begin
  if F84 then
  begin
    if dep_006D5844 then
    begin
      dep_004BE960;
      F18.F18.dep_004EF158.dep_004ECBC8(R^, F18);
    end;
    if (F7E and not (e0 in R.F64^.F8D)) or F82 then
    begin
      dep_004AFCA4(@F138);
    dep_0088FC8C(R.F64^, F134, F130);
    dep_0088F0E0(R.F64^, 3, F12C);
    dep_0088FB34(R.F64^, F8B, F94);
    end
    else
    begin
      if F76 then
      begin
        if F7F then dep_0088F608(R.F64^, $404, FB4);
        if F80 then dep_0088F608(R.F64^, $405, FF4);
      end;
      if F77 then
      begin
        if F7F then dep_0088F650(R.F64^, $404, FC4);
        if F80 then dep_0088F650(R.F64^, $405, F104);
        dep_0088FB34(R.F64^, F8C, F98);
      end;
      if F78 then
      begin
        if F7F then dep_0088F5C0(R.F64^, $404, FA4);
        if F80 then dep_0088F5C0(R.F64^, $405, FE4);
      end;
      if F79 then
      begin
        if F7F then dep_0088F698(R.F64^, $404, FD4);
        if F80 then dep_0088F698(R.F64^, $405, F114);
      end;
      if F7A then
      begin
        if F7F then dep_0088F650(R.F64^, $404, FC4);
        if F80 then dep_0088F650(R.F64^, $405, F104);
        dep_0088FB34(R.F64^, F8D, F9C);
      end;
      if F7B then
      begin
        if F7F then dep_0088F720(R.F64^, $404, F124);
        if F80 then dep_0088F720(R.F64^, $405, F128);
      end;
      if F7D then
      begin
        dep_004AFCA4(@F138);
    dep_0088FC8C(R.F64^, F134, F130);
    dep_0088F0E0(R.F64^, 3, F12C);
    dep_0088FB34(R.F64^, F8B, F94);
      end;
    end;
    if F81 and FA0 then
    begin
      if R.F54 > 0 then Dec(R.F54);
      if R.F54 = 0 then dep_0088F0F0(R.F64^, 7);
    end;
    if F7C and not R.F103 then
    begin
      dep_0088F0E0(R.F64^, 2, F86);
      dep_0088F0E0(R.F64^, 0, F87);
      dep_0088FB78(R.F64^, F88, F89);
      dep_0088FB34(R.F64^, F8A, F90);
    end;
    if F83 and ((e4 in R.F64^.F8C) <> F85) then dep_0088F0E0(R.F64^, 4, F85);
    if dep_006D5830 then
    begin
      F18.dep_004F025C(R^);
      dep_0088FB14(R.F64^, F148);
      if R.F48 <> nil then R.F48.dep_004F00DC(R^)
      else if (dep_004CC5C8 <> nil) and dep_004CC5C8.InheritsFrom(TC004C6DAC) then
        dep_004CC5C8.FA0.dep_004EF810(R^);
    end;
  end;
  F84 := False;
end;
end.
