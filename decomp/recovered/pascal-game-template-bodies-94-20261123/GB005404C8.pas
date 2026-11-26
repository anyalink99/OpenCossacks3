unit GB005404C8;
interface
type
TL = class(TObject)
  F4: Integer; F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
  procedure dep_0089E030(I: Integer; P: Pointer);
end;
TItem = class(TObject)
  F4: TObject;
  Pad: array[0..$24-8-1] of Byte;
  F24: Pointer;
  F28: TL;
  F2C: Pointer;
end;
TP = class(TObject)
  F4: Integer;
  F8: Integer;
  destructor Destroy; override;
end;
TX = class(TP)
  function dep_00424D50(I: Integer): TItem;
  procedure dep_005411A4(P: Pointer);
  destructor Destroy; override;
end;
var dep_0053E8D0: Pointer;
procedure dep_004C0710(P: TObject);
procedure dep_00406E7C(var A; T: Pointer);
procedure dep_00402EAC(P: Pointer);
implementation
procedure TL.dep_0089E030(I: Integer; P: Pointer); begin end;
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
destructor TP.Destroy; begin end;
function TX.dep_00424D50(I: Integer): TItem; begin Result := nil; end;
procedure TX.dep_005411A4(P: Pointer); begin end;
procedure dep_004C0710(P: TObject); begin end;
procedure dep_00406E7C(var A; T: Pointer); begin end;
procedure dep_00402EAC(P: Pointer); begin end;
destructor TX.Destroy;
var I, J: Integer;
begin
  for I := 0 to F8 - 1 do begin
    dep_00424D50(I).F4.Free;
    for J := 0 to dep_00424D50(I).F28.FC - 1 do
      if dep_00424D50(I).F28.dep_0089DF30(J) <> nil then begin
        dep_004C0710(dep_00424D50(I).F28.dep_0089DF30(J));
        dep_00424D50(I).F28.dep_0089DF30(J).Free;
        dep_00424D50(I).F28.dep_0089E030(J, nil);
      end;
    dep_00406E7C(dep_00424D50(I).F24, dep_0053E8D0);
    dep_005411A4(dep_00424D50(I).F2C);
    dep_00402EAC(dep_00424D50(I));
  end;
  inherited Destroy;
end;
end.
