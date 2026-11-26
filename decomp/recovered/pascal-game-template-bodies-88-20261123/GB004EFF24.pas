unit GB004EFF24;
//keep ["TC004E8A78", "TC004E8D80"]
interface
type
TC004E8A78 = class(TObject)
  procedure dep_004EF3FC;
end;
TC004E8D80 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: AnsiString;
  Pad1: array[0..$74-$6C-1] of Byte;
  F74: Pointer;
end;
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  function dep_00424D50(I: Integer): TObject;
end;
TP004EFF24 = class(TObject)
  destructor Destroy; override;
end;
TOSWLibMaterial = class(TP004EFF24)
  Pad0: array[0..7] of Byte;
  FC: TL;
  Pad1: array[0..7] of Byte;
  F18: TObject;
  F1C: TObject;
  F20: TObject;
  Pad2: array[0..$80-$24-1] of Byte;
  F80: TObject;
  procedure dep_004F08C4(A: Integer);
  procedure dep_004F0888(A: Integer);
  destructor Destroy; override;
end;
implementation
procedure TC004E8A78.dep_004EF3FC; begin end;
function TL.dep_00424D50(I: Integer): TObject; begin Result := nil; end;
destructor TP004EFF24.Destroy; begin end;
procedure TOSWLibMaterial.dep_004F08C4(A: Integer); begin end;
procedure TOSWLibMaterial.dep_004F0888(A: Integer); begin end;
destructor TOSWLibMaterial.Destroy;
var I: Integer; O: TObject;
begin
  dep_004F08C4(0);
  dep_004F0888(0);
  for I := 0 to FC.F8 - 1 do begin
    O := FC.dep_00424D50(I);
    if O is TC004E8A78 then TC004E8A78(O).dep_004EF3FC
    else if O is TC004E8D80 then begin
      TC004E8D80(O).F74 := nil;
      TC004E8D80(O).F68 := '';
    end;
  end;
  FC.Free;
  F18.Free;
  F1C.Free;
  F20.Free;
  F80.Free;
  inherited Destroy;
end;
end.
