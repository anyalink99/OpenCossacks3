unit GB005D19D4;
interface
type
TR = class(TObject)
  procedure dep_004B03B8;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004C0710;
end;
TQ = class(TObject)
  function dep_004C14D8: TR;
  procedure dep_004C1B84;
end;
TX = class(TObject)
  F4, F8, FC: TObject;
  F10: TL;
  F14: TObject;
  F18, F1C, F20: TL;
  F24: TQ;
  F28, F2C: TObject;
  F30, F34, F38, F3C: TQ;
  Pad: array[0..$6C-$40-1] of Byte;
  F6C: TObject;
  procedure dep_005D2EB0;
  procedure dep_005D2EF4;
  destructor Destroy; override;
end;
function dep_004B004C: Byte;
implementation
procedure TR.dep_004B03B8; begin end;
procedure TL.dep_004C0710; begin end;
function TQ.dep_004C14D8: TR; begin Result := nil; end;
procedure TQ.dep_004C1B84; begin end;
procedure TX.dep_005D2EB0; begin end;
procedure TX.dep_005D2EF4; begin end;
function dep_004B004C: Byte; begin Result := 0; end;
destructor TX.Destroy;
begin
  F4.Free;
  F8.Free;
  FC.Free;
  if dep_004B004C <> 1 then
  begin
    dep_005D2EB0;
    dep_005D2EF4;
  end
  else
  begin
    if F10.F8 > 0 then begin F10.dep_004C0710; F30.dep_004C14D8.dep_004B03B8; end;
    if F18.F8 > 0 then begin F18.dep_004C0710; F34.dep_004C14D8.dep_004B03B8; end;
    if F1C.F8 > 0 then begin F1C.dep_004C0710; F38.dep_004C14D8.dep_004B03B8; end;
    if F20.F8 > 0 then begin F20.dep_004C0710; F3C.dep_004C14D8.dep_004B03B8; end;
  end;
  F10.Free;
  F14.Free;
  F18.Free;
  F1C.Free;
  F20.Free;
  F24.dep_004C1B84;
  F28.Destroy;
  F2C.Destroy;
  F30.dep_004C1B84;
  F34.dep_004C1B84;
  F38.dep_004C1B84;
  F3C.dep_004C1B84;
  F30.Free;
  F34.Free;
  F38.Free;
  F3C.Free;
  F24.Free;
  F6C.Destroy;
  inherited Destroy;
end;
end.
