unit GB004F00DC;
{$G+}
interface
uses GC004F00DC;
type
TR28 = record A, B, C, D: Integer; end;
TW64 = class(TObject)
  procedure dep_0088F8F0(const R: TR28);
end;
TPr = record
  Pad0: array[0..$64-1] of Byte;
  F64: TW64;
end;
PPr = ^TPr;
TInfo = class(TObject)
  Pad0: array[0..$23-5] of Byte;
  F23: Boolean;
  Pad1: array[0..$34-$24-1] of Byte;
  F34: Boolean;
  procedure dep_004ECBB8(const P: TPr; O: TObject);
end;
TW18 = class(TObject)
  function dep_004EF158: TInfo;
  procedure dep_004EF810(const P: TPr);
end;
TW74 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TW18;
  procedure dep_004F0534(O: TObject);
end;
TW4 = class(TObject)
  function dep_004F0D48(const S: AnsiString): TW74;
end;
TW6C = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Byte;
  procedure dep_004EB760(const P: TPr; O: TObject);
end;
TV004F00DC = class(TObject)
  F4: TW4;
  Pad0: array[0..$18-9] of Byte;
  F18: TW18;
  Pad1: array[0..$24-$1C-1] of Byte;
  F24: Boolean;
  F28: TR28;
  Pad2: array[0..$68-$38-1] of Byte;
  F68: AnsiString;
  F6C: TW6C;
  Pad3: array[0..3] of Byte;
  F74: TW74;
  procedure Render(P: PPr);
end;
procedure dep_004BE880;
procedure dep_004BE8A8;
procedure dep_004BEC98;
procedure dep_004BEB0C;
procedure dep_004BEBC8;
implementation
procedure TW64.dep_0088F8F0(const R: TR28); begin end;
procedure TInfo.dep_004ECBB8(const P: TPr; O: TObject); begin end;
function TW18.dep_004EF158: TInfo; begin Result := nil; end;
procedure TW18.dep_004EF810(const P: TPr); begin end;
procedure TW74.dep_004F0534(O: TObject); begin end;
function TW4.dep_004F0D48(const S: AnsiString): TW74; begin Result := nil; end;
procedure TW6C.dep_004EB760(const P: TPr; O: TObject); begin end;
procedure dep_004BE880; begin end;
procedure dep_004BE8A8; begin end;
procedure dep_004BEC98; begin end;
procedure dep_004BEB0C; begin end;
procedure dep_004BEBC8; begin end;
procedure TV004F00DC.Render(P: PPr);
var B: Boolean;
begin
  dep_004BE880;
  if F6C <> nil then
    case F6C.F3C of
      0: F6C.dep_004EB760(P^, Self);
      2: begin
           F6C.dep_004EB760(P^, Self);
           dep_004BE8A8;
           Exit;
         end;
    end;
  if (F68 <> '') and dep_00901B35 and not dep_00902E05 then begin
    if F74 = nil then begin
      F74 := F4.dep_004F0D48(F68);
      if F74 <> nil then F74.dep_004F0534(Self)
      else F68 := '';
    end;
    if (F74 = nil) or F74.F18.dep_004EF158.F23 then B := False else B := True;
  end else B := False;
  if not B then begin
    if not F18.dep_004EF158.F23 and not F24 then P.F64.dep_0088F8F0(F28);
    F18.dep_004EF810(P^);
  end else begin
    if not F24 then P.F64.dep_0088F8F0(F28);
    F18.dep_004EF810(P^);
    F74.F18.dep_004EF158.dep_004ECBB8(P^, F74);
    if not F18.dep_004EF158.F23 and not F18.dep_004EF158.F34 then begin
      if not F74.F18.dep_004EF158.F34 then dep_004BEC98 else dep_004BEB0C;
    end else begin
      if not F74.F18.dep_004EF158.F34 then dep_004BEBC8 else dep_004BEB0C;
    end;
  end;
  if F6C <> nil then
    case F6C.F3C of
      1: F6C.dep_004EB760(P^, Self);
    end;
  dep_004BE8A8;
end;
end.
