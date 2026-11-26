unit GB0078FECC;
interface
type TP = class(TObject)
  procedure dep_0078EB64(P: TObject);
  procedure dep_0078EBC4(P: TObject);
end;
TH = class(TObject)
  Pad: array[0..$108-5] of Byte;
  F108: TObject;
  procedure dep_00740878(P: Pointer);
end;
TF34 = class(TObject)
  Pad: array[0..$68-5] of Byte;
  F68: TH;
end;
TF30 = class(TObject)
  procedure dep_0089DE54(I: Integer);
end;
TX = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: TF30;
  F34: TF34;
  function dep_0078FFF4: Integer;
  function dep_0078F8E4(I: Integer): TP;
  procedure sub_0078FECC(I: Integer);
end;
implementation
procedure TP.dep_0078EB64(P: TObject); begin end;
procedure TP.dep_0078EBC4(P: TObject); begin end;
procedure TH.dep_00740878(P: Pointer); begin end;
procedure TF30.dep_0089DE54(I: Integer); begin end;
function TX.dep_0078FFF4: Integer; begin Result := 0; end;
function TX.dep_0078F8E4(I: Integer): TP; begin Result := nil; end;
procedure TX.sub_0078FECC(I: Integer);
var SA: Pointer absolute Self; IA: Pointer absolute I; P: TObject; J: Integer;
begin
  if (I >= 0) and (dep_0078FFF4 > I) then begin
    P := dep_0078F8E4(I);
    try
      if (F34.F68 <> nil) and (P = F34.F68.F108) then F34.F68.dep_00740878(nil);
      for J := dep_0078FFF4 - 1 downto 0 do begin
        dep_0078F8E4(J).dep_0078EB64(P);
        dep_0078F8E4(J).dep_0078EBC4(P);
      end;
      P.Destroy;
    except
    end;
    F30.dep_0089DE54(I);
  end;
end;
end.
