unit GB00843F38;
interface
type
TA = class(TObject)
  procedure m(P: TObject); virtual;
end;
TP = class(TObject)
  function dep_008959F8(const S: AnsiString): TP;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  function dep_0083959C(P: TP): Boolean;
  procedure dep_0084427C;
  function dep_00844234: TA;
  function sub_00843F38(P: TP): Boolean;
end;
function dep_008967B4(O: TObject; const N: AnsiString; D: Boolean): Boolean;
implementation
procedure TA.m(P: TObject); begin end;
function TP.dep_008959F8(const S: AnsiString): TP; begin Result := nil; end;
function TP.dep_008959B0: Integer; begin Result := 0; end;
function TP.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TX.dep_0083959C(P: TP): Boolean; begin Result := False; end;
procedure TX.dep_0084427C; begin end;
function TX.dep_00844234: TA; begin Result := nil; end;
function dep_008967B4(O: TObject; const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TX.sub_00843F38(P: TP): Boolean;
var L: TP; I: Integer;
begin
  Result := False;
  if dep_0083959C(P) then begin
    dep_0084427C;
    L := P.dep_008959F8('Mesh');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
        dep_00844234.m(L.dep_00895D5C(I));
    F10 := dep_008967B4(P, 'Custom', F10);
    Result := True;
  end;
end;
end.
