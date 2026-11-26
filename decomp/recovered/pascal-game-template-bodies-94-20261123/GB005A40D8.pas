unit GB005A40D8;
interface
type
TF = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TD = class(TF) constructor dep_0053DC74(AOwner: TObject); end;
TDC = class of TD;
TX = class(TObject)
  F4: Integer; F8: Integer;
  FC: TF;
  F10: Integer;
  F14: AnsiString;
  procedure dep_005A4140(V: Integer);
  procedure Assign(Source: TObject);
end;
TXC = class of TX;
var
  dep_0053AF38: TDC;
  dep_005A3F10: TXC;
procedure dep_00412B18(var O);
implementation
procedure TF.v0; begin end;
procedure TF.v1; begin end;
procedure TF.Assign(Source: TObject); begin end;
constructor TD.dep_0053DC74(AOwner: TObject); begin end;
procedure TX.dep_005A4140(V: Integer); begin end;
procedure dep_00412B18(var O); begin end;
procedure TX.Assign(Source: TObject);
begin
  if Source is dep_005A3F10 then
    with TX(Source) do begin
      Self.dep_005A4140(F10);
      Self.F14 := F14;
      if FC <> nil then begin
        if Self.FC = nil then Self.FC := dep_0053AF38.dep_0053DC74(nil);
        Self.FC.Assign(FC);
      end else
        dep_00412B18(Self.FC);
    end;
end;
end.
