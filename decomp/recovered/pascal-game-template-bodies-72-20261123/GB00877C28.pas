unit GB00877C28;
{$G+}
interface
uses GC00877C28;
type
TS64 = class(TObject)
  function dep_0088F3E8(I: Integer; const A1: TVec; const A2: TVec; const A3: TVec; const A4: TVec; I2: Integer): Integer;
end;
TA = record
  Pad0: array[0..$64-1] of Byte;
  F64: TS64;
end;
TB = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec;
end;
TV00877C28 = class(TObject)
  Pad0: array[0..$E4-5] of Byte;
  FE4: Byte;
  Pad1: array[0..$EC-$E5-1] of Byte;
  FEC: Single;
  procedure sub_00877C28(var A: TA; B: TB; X, Y, Z: Single);
end;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_00875304(I: Integer);
procedure dep_004C94A8(var R: TA; W: Word; S: Single);
procedure dep_00875028(var R: TA; I: Integer; const V: TVec; S: Single);
implementation
function TS64.dep_0088F3E8(I: Integer; const A1: TVec; const A2: TVec; const A3: TVec; const A4: TVec; I2: Integer): Integer; begin Result := 0; end;
procedure dep_004C94A8(var R: TA; W: Word; S: Single); begin end;
procedure dep_00875028(var R: TA; I: Integer; const V: TVec; S: Single); begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_00875304(I: Integer); begin end;
procedure TV00877C28.sub_00877C28(var A: TA; B: TB; X, Y, Z: Single);
begin
  dep_004AFDCC;
  dep_004AFE74(X, Y, Z);
  case FE4 of
    1: dep_004C94A8(A, $CCCC, FEC * 0.5);
    2: dep_00875028(A, 0, B.F18, FEC);
    3:
      if FEC <> 1 then
      begin
        dep_004AFDCC;
        dep_004AFDEC(FEC, FEC, FEC);
        dep_00875304(A.F64.dep_0088F3E8($404, dep_008F58CC, dep_008F58DC, B.F18, dep_008F58CC, 0));
        dep_004AFDBC;
      end
      else
        dep_00875304(A.F64.dep_0088F3E8($404, dep_008F58CC, dep_008F58DC, B.F18, dep_008F58CC, 0));
  end;
  dep_004AFDBC;
end;
end.
