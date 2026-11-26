unit GB005A6A00;
interface
type
TN = class(TObject)
  procedure dep_00895DFC(var A; const S: AnsiString);
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: TN);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TC = class(TObject)
  procedure dep_005A65DC(N: TN);
  procedure dep_005A62F0;
end;
TV = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Boolean;
  procedure dep_00425D38;
  function dep_005A672C: TC;
  procedure sub_005A6A00(P: TN);
end;
var dep_00894E68: TD008986C0C;
implementation
procedure TN.dep_00895DFC(var A; const S: AnsiString); begin end;
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(P: TN); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TC.dep_005A65DC(N: TN); begin end;
procedure TC.dep_005A62F0; begin end;
procedure TV.dep_00425D38; begin end;
function TV.dep_005A672C: TC; begin Result := nil; end;
procedure TV.sub_005A6A00(P: TN);
var X: TD008986C0; I: Integer; C: TC;
begin
  X := X;
  dep_00425D38;
  if P <> nil then begin
    X := dep_00894E68.dep_008986C0;
    X.dep_0089917C(P);
    P := X.dep_008990A4(0);
    if P <> nil then begin
      P.dep_00895DFC(F1C, 'UseIconCursors');
      P := P.dep_008959F8('Cursors');
      if P <> nil then
        for I := 0 to P.dep_008959B0 - 1 do begin
          C := dep_005A672C;
          C.dep_005A65DC(P.dep_00895D5C(I));
          C.dep_005A62F0;
        end;
    end;
    X.Free;
  end;
end;
end.
