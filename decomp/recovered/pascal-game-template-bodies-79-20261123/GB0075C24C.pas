unit GB0075C24C;
interface
type
TQ = class(TObject)
  function dep_00425DDC: Integer;
end;
TR = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  procedure dep_007B1D74(X: TObject);
end;
TP = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TQ;
  function dep_0078EDEC: Integer;
  function dep_0078EE04: TR;
  function dep_0078E3E8(I: Integer): TObject;
end;
TV = class(TObject)
  procedure dep_00755F30(P: TP; B: Boolean; A1, A2, A3, A4, A5: Single);
  procedure sub_0075C24C(P: TP; B: Boolean; A1, A2, A3, A4, A5: Single);
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
function TQ.dep_00425DDC: Integer; begin Result := 0; end;
procedure TR.dep_007B1D74(X: TObject); begin end;
function TP.dep_0078EDEC: Integer; begin Result := 0; end;
function TP.dep_0078EE04: TR; begin Result := nil; end;
function TP.dep_0078E3E8(I: Integer): TObject; begin Result := nil; end;
procedure TV.dep_00755F30(P: TP; B: Boolean; A1, A2, A3, A4, A5: Single); begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TV.sub_0075C24C(P: TP; B: Boolean; A1, A2, A3, A4, A5: Single);
var N, I: Integer; R: TR;
begin
  N := P.dep_0078EDEC;
  dep_00755F30(P, B, A1, A2, A3, A4, A5);
  R := P.dep_0078EE04;
  R.FC := 'group.' + dep_0040C758(P.F30.dep_00425DDC);
  for I := P.dep_0078EDEC - 1 downto N do R.dep_007B1D74(P.dep_0078E3E8(I));
end;
end.
