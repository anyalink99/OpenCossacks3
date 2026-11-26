unit GB004ECB24;
interface
type
{$A1}
TG = record
  Pad0: array[0..$8E-1] of Byte;
  F8E: Byte;
end;
PG = ^TG;
TP = record
  Pad0: array[0..$64-1] of Byte;
  F64: PG;
end;
TX = class(TObject)
  Pad0: array[0..$23-$4-1] of Byte;
  F23: Boolean;
  Pad1: array[0..$8A-$24-1] of Byte;
  F8A: Word;
  Pad2: array[0..$90-$8C-1] of Byte;
  F90: Boolean;
  procedure dep_004EC738(const P: TP; A: Integer);
  procedure sub_004ECB24(const P: TP);
end;
{$A8}
procedure dep_0088F148(var G: TG; B: Byte);
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFD4C; stdcall;
implementation
procedure dep_0088F148(var G: TG; B: Byte); begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure TX.dep_004EC738(const P: TP; A: Integer); begin end;
procedure TX.sub_004ECB24(const P: TP);
begin
  if not F23 then
  begin
    if (P.F64^.F8E and $20) <> 0 then
    begin
      dep_0088F148(P.F64^, $15);
      dep_004AFD74($1702);
      dep_004AFD4C;
      dep_004AFD74($1700);
    end
    else
    begin
      if (F8A <> 0) or F90 then
      begin
        dep_004AFD74($1702);
        dep_004AFD4C;
        dep_004AFD74($1700);
      end;
      if (P.F64^.F8E and $10) <> 0 then
        dep_0088F148(P.F64^, $14)
      else
        dep_0088F148(P.F64^, $16);
    end;
    dep_004EC738(P, 0);
  end;
end;
end.
