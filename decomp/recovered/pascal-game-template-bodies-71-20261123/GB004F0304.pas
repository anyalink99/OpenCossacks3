unit GB004F0304;
{$G+}
interface
uses GC004F0304;
type
TV004F0304 = class;
TA64 = class(TObject)
  procedure dep_0088F8F0(B: TObject);
end;
PA = ^TA;
TA = record
  Pad0: array[0..99] of Byte;
  F64: TA64;
end;
TP = class;
TS = class(TObject)
  Pad0: array[0..30] of Byte;
  F23: Boolean;
  Pad1: array[0..15] of Byte;
  F34: Boolean;
  procedure dep_004ECBB8(const A: TA; P: TP);
end;
TT = class(TObject)
  function dep_004EF158: TS;
  procedure dep_004EF810(A: PA);
end;
TP = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TT;
  procedure dep_004F0534(O: TV004F0304);
end;
TC = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  procedure dep_004EB760(const A: TA; O: TV004F0304);
end;
TF4 = class(TObject)
  function dep_004F0D48(const S: AnsiString): TP;
end;
TV004F0304 = class(TObject)
  F4: TF4;
  Pad0: array[0..15] of Byte;
  F18: TT;
  Pad1: array[0..75] of Byte;
  F68: AnsiString;
  F6C: TC;
  Pad2: array[0..3] of Byte;
  F74: TP;
  procedure sub_004F0304(A: PA; B: TObject);
end;
procedure dep_004BE880;
procedure dep_004BE8A8;
procedure dep_004BEC98;
procedure dep_004BEB0C;
procedure dep_004BEBC8;
implementation
function TT.dep_004EF158: TS; begin Result := nil; end;
procedure TS.dep_004ECBB8(const A: TA; P: TP); begin end;
procedure TT.dep_004EF810(A: PA); begin end;
procedure TA64.dep_0088F8F0(B: TObject); begin end;
procedure TP.dep_004F0534(O: TV004F0304); begin end;
procedure TC.dep_004EB760(const A: TA; O: TV004F0304); begin end;
function TF4.dep_004F0D48(const S: AnsiString): TP; begin Result := nil; end;
procedure dep_004BE880; begin end;
procedure dep_004BE8A8; begin end;
procedure dep_004BEC98; begin end;
procedure dep_004BEB0C; begin end;
procedure dep_004BEBC8; begin end;
procedure TV004F0304.sub_004F0304(A: PA; B: TObject);
var Ok: Boolean; P, Q: TP;
begin
  dep_004BE880;
  if F6C <> nil then
    case F6C.F3C of
      0: F6C.dep_004EB760(A^, Self);
      2: begin
        F6C.dep_004EB760(A^, Self);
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
    Ok := (F74 <> nil) and not F74.F18.dep_004EF158.F23;
  end else
    Ok := False;
  if not Ok then begin
    if not F18.dep_004EF158.F23 then A.F64.dep_0088F8F0(B);
    F18.dep_004EF810(A);
  end else begin
    A.F64.dep_0088F8F0(B);
    F18.dep_004EF810(A);
    F74.F18.dep_004EF158.dep_004ECBB8(A^, F74);
    if not F18.dep_004EF158.F23 and not F18.dep_004EF158.F34 then begin
      if not F74.F18.dep_004EF158.F34 then dep_004BEC98 else dep_004BEB0C;
    end else begin
      if not F74.F18.dep_004EF158.F34 then dep_004BEBC8 else dep_004BEB0C;
    end;
  end;
  if F6C <> nil then
    case F6C.F3C of
      1: F6C.dep_004EB760(A^, Self);
    end;
  dep_004BE8A8;
end;
end.
