unit GB008C7938;
//va=8C7938
//size=322
//sym=TAIXEditor.SynEditGutterClick
//keep=@TAIXEditor.SynEditGutterClick
interface
type
TXBreakpoints = array of Integer;
TMouseButton = (mbLeft, mbRight, mbMiddle);
TD = class(TObject)
  Pad: array[0..$28-5] of Byte;
  F28: TXBreakpoints;
end;
TG = class(TObject)
  procedure dep_008BB6F4(L: Integer);
end;
TE = class(TObject)
  F4: TD;
  F8: TG;
end;
TAIXEditor = class(TObject)
  function dep_008C70D8: TE;
  procedure SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TObject);
end;
implementation
procedure TG.dep_008BB6F4(L: Integer); begin end;
function TAIXEditor.dep_008C70D8: TE; begin Result := nil; end;
procedure TAIXEditor.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TObject);
var A: TXBreakpoints; E: TE; I: Integer;
begin
  E := dep_008C70D8;
  Dec(Line);
  if E <> nil then begin
    for I := High(E.F4.F28) downto 0 do
      if E.F4.F28[I] = Line then begin
        A := E.F4.F28;
        A[I] := A[High(A)];
        SetLength(A, High(A));
        E.F4.F28 := A;
        E.F8.dep_008BB6F4(Line + 1);
        Exit;
      end;
    A := E.F4.F28;
    SetLength(A, High(A) + 2);
    A[High(A)] := Line;
    E.F4.F28 := A;
    E.F8.dep_008BB6F4(Line + 1);
  end;
end;
end.
