unit GB00811F68;
{$G+}
interface
uses GC00811F68;
type
TC0073A8F8 = class(TE)
end;
TC8 = class(TObject)
  function dep_0082F214(X, Z: Integer): TE;
end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TE;
end;
TItemArr = array[0..1000] of TItem;
PItemArr = ^TItemArr;
TLst = class(TObject)
  F4: Integer;
  F8: PItemArr;
  FC: Integer;
end;
TDC = class(TObject)
  function dep_0082229C(X, Z: Single): TLst;
end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
  FDC: TDC;
  function sub_00811F68(X, D, Z, Off: Single): Single;
end;
function dep_004A6AA0(V: Single): Integer;
implementation
function TC8.dep_0082F214(X, Z: Integer): TE; begin Result := nil; end;
function TDC.dep_0082229C(X, Z: Single): TLst; begin Result := nil; end;
function dep_004A6AA0(V: Single): Integer; begin Result := 0; end;
function TX.sub_00811F68(X, D, Z, Off: Single): Single;
var Best: Single; Found: Boolean; L: TLst; I: Integer; E: TE;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; 
  Found := False;
  Best := -3.4E38;
  E := FC8.dep_0082F214(dep_004A6AA0(X) + FD4 div 2, dep_004A6AA0(Z) + FD8 div 2);
  if E <> nil then begin
    Found := True;
    Best := E.dep_0085135C + E.F44.F20;
  end;
  L := FDC.dep_0082229C(X, Z);
  if (L <> nil) and (dep_008FA508.F5C.F24.dep_0073B8DC > L.FC) then begin
    for I := 0 to L.FC - 1 do begin
      E := L.F8^[I].FC;
      if (E is TC0073A8F8) and (E.dep_0073B660 > Best) then begin
        Found := True;
        Best := E.dep_0073B660;
      end;
    end;
  end else
    for I := 0 to dep_008FA508.F5C.F24.dep_0073B8DC - 1 do begin
      E := dep_008FA508.F5C.F24.dep_0073B9F8(I);
      if E.dep_0073B5E8(X, Z) and (E.dep_0073B660 > Best) then begin
        Found := True;
        Best := E.dep_0073B660;
      end;
    end;
  if Found then
    Result := Best + Off
  else
    Result := D;
end;
end.
