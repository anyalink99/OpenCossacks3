unit GB008934BC;
interface
type
TArr = array[0..0] of TObject;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
  procedure dep_0089E038(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TObject;
  procedure dep_00893588;
  destructor Destroy; override;
end;
var
  dep_008FB2F4: TObject;
  dep_008FB2F8: TL;
implementation
procedure TL.dep_0089E038(O: TObject); begin end;
procedure TX.dep_00893588; begin end;
destructor TX.Destroy;
begin
  dep_00893588;
  F24.Free;
  if dep_008FB2F8 <> nil then begin
    dep_008FB2F8.dep_0089E038(Self);
    if dep_008FB2F8.FC > 0 then
      dep_008FB2F4 := dep_008FB2F8.F8^[dep_008FB2F8.FC - 1]
    else
      dep_008FB2F4 := nil;
  end else
    dep_008FB2F4 := nil;
  inherited Destroy;
end;
end.
