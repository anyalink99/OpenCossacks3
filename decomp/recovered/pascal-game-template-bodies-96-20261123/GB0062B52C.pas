unit GB0062B52C;
interface
type
TQ = class(TObject)
  procedure dep_00828728(P: Pointer);
end;
TG = class(TObject)
  function dep_00710238: TQ;
end;
TR = class(TObject)
  F4: Single;
  F8: Pointer;
end;
TC1 = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: TC1;
  function dep_0062B754(I: Integer): TR;
  procedure dep_0062B620(I: Integer);
  procedure sub_0062B52C(P: PDouble);
end;
var dep_008FC414: ^Pointer;
function dep_00872CE4: TObject;
function dep_00872DBC(O: TObject): Double;
implementation
procedure TQ.dep_00828728(P: Pointer); begin end;
function TG.dep_00710238: TQ; begin Result := nil; end;
function TX.dep_0062B754(I: Integer): TR; begin Result := nil; end;
procedure TX.dep_0062B620(I: Integer); begin end;
function dep_00872CE4: TObject; begin Result := nil; end;
function dep_00872DBC(O: TObject): Double; begin Result := 0; end;
procedure TX.sub_0062B52C(P: PDouble);
var S: Single; I: Integer; R: TR;
begin
  S := dep_00872DBC(dep_00872CE4) * P^;
  for I := FC.FC - 1 downto 0 do begin
    R := dep_0062B754(I);
    R.F4 := R.F4 - S;
    if R.F4 <= 0 then begin
      if (dep_008FC414^ <> nil) and (R.F8 <> nil) and (R.F8 <> nil) then
        TG(dep_008FC414^).dep_00710238.dep_00828728(R.F8);
      dep_0062B620(I);
    end;
  end;
end;
end.
