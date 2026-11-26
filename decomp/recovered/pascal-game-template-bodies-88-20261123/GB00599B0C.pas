unit GB00599B0C;
interface
type
TR8 = record A, B: Integer; end;
TP = class(TObject)
  procedure M12(const P: TR8);
end;
TXCameraTrackList = class(TP)
  Pad0: array[0..$34-5] of Byte;
  F34: Integer;
  F38: Boolean;
  function dep_00599988(A: Integer): Integer;
  procedure M12(const P: TR8);
end;
procedure dep_0059911C(R: TR8); stdcall;
implementation
procedure TP.M12(const P: TR8); begin end;
function TXCameraTrackList.dep_00599988(A: Integer): Integer; begin Result := 0; end;
procedure dep_0059911C(R: TR8); stdcall; begin end;
procedure TXCameraTrackList.M12(const P: TR8);
begin
  if F38 then begin
    if dep_00599988(F34) <> 0 then
      dep_0059911C(P);
    inherited M12(P);
  end;
end;
end.
