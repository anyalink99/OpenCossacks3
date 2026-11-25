unit GB007C5444;
{$G+}
interface
uses GC007C5444;
type
TL = class(TObject)
  procedure v0; virtual; procedure v1; virtual; procedure v2; virtual;
  function v3(I: Integer): AnsiString; virtual;
  procedure v4; virtual;
  function v5: Integer; virtual;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Boolean;
  Pad1: array[0..$18-$11-1] of Byte;
  F18: Boolean;
  Pad2: array[0..$1C-$19-1] of Byte;
  F1C: TL;
  F20: TL;
  F24: TL;
  F28: TL;
  function dep_0083E724: TL;
end;
TP = class(TObject)
  function dep_0083F060(I: Integer): TE;
end;
TA4 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Integer;
  procedure dep_00568CB4(I: Integer);
end;
TC8 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
  function dep_00846754(I: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA4;
  Pad1: array[0..$C8-$A8-1] of Byte;
  FC8: TC8;
  procedure dep_007C7CE4(N: Integer);
  procedure dep_007C7CBC(const S: AnsiString);
  procedure dep_007CA8D8;
  procedure sub_007C5444(P: TP);
end;
implementation
procedure TL.v0; begin end; procedure TL.v1; begin end; procedure TL.v2; begin end;
function TL.v3(I: Integer): AnsiString; begin end;
procedure TL.v4; begin end;
function TL.v5: Integer; begin Result := 0; end;
function TE.dep_0083E724: TL; begin Result := nil; end;
function TP.dep_0083F060(I: Integer): TE; begin Result := nil; end;
procedure TA4.dep_00568CB4(I: Integer); begin end;
function TC8.dep_00846754(I: Integer): Boolean; begin Result := False; end;
procedure TX.dep_007C7CE4(N: Integer); begin end;
procedure TX.dep_007C7CBC(const S: AnsiString); begin end;
procedure TX.dep_007CA8D8; begin end;
procedure TX.sub_007C5444(P: TP);
var L: TL; S: TC8; E: TE; K: Byte;
begin
  if P <> nil then begin
    S := FC8;
    if S.dep_00846754(S.F24) then begin
      dep_007C7CE4(0);
      E := P.dep_0083F060(FA4.FA4);
      if E <> nil then begin
        FA4.dep_00568CB4(E.FC);
        if E.F18 and (dep_008FA508.F5C.F18 <> nil) then begin
          if dep_008FA508.F5C.F18.F18 = 0 then L := E.F1C
          else if dep_008FA508.F5C.F18.F18 = 1 then L := E.F20
          else if dep_008FA508.F5C.F18.F18 = 2 then L := E.F24
          else if dep_008FA508.F5C.F18.F18 = 3 then L := E.F28;
        end else L := E.dep_0083E724;
        if E.F10 and (L.v5 > 0) then
          dep_007C7CBC(L.v3(Random(L.v5)))
        else if E.F18 then dep_007CA8D8;
      end;
    end;
  end;
end;
end.
