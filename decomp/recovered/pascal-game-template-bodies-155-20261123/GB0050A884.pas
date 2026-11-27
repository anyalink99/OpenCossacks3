unit GB0050A884;
interface
type
TApp = class(TObject)
  Pad0: array[0..$9C-5] of Byte; F9C: Boolean;
  procedure dep_0047C984(Sender: TObject);
end;
PApp = ^TApp;
TMessage = record Msg: Cardinal; WParam, LParam, Result: Longint; end;
TList = class(TObject)
  Pad0: array[0..3] of Byte; F8: Integer;
  function dep_00424D50(I: Integer): Pointer;
  procedure dep_00424F0C;
end;
T34 = class(TObject)
  procedure dep_004CFF0C;
end;
TItem = class(TObject)
  Pad0: array[0..$34-5] of Byte; F34: T34; Pad1: array[0..$40-$38-1] of Byte; F40: Boolean; Pad2: array[0..$48-$41-1] of Byte;
  F48: Byte; Pad3: array[0..$90-$49-1] of Byte; F90, F94: Integer;
  procedure dep_0050ACA8(B: Boolean);
  procedure dep_0050B090;
end;
TX = class(TObject)
  F4: Integer; F8: Integer; FC: Integer;
  procedure sub_0050A884(var Msg: TMessage);
end;
var dep_008FC6AC: PApp; dep_00902F08: Boolean; dep_00902EF4: Cardinal; dep_00902EF8: TList; dep_00902EFC: TObject;
procedure dep_00408C0C(H, ID: Integer); stdcall;
function dep_00408DDC(H, ID, T: Integer; F: Pointer): Integer; stdcall;
function dep_00408CA4(H: Integer; M: Cardinal; W, L: Integer): Integer; stdcall;
function dep_00408AAC: Cardinal; stdcall;
function dep_004082F4: Cardinal; stdcall;
implementation
procedure TApp.dep_0047C984(Sender: TObject); begin end;
function TList.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
procedure TList.dep_00424F0C; begin end;
procedure T34.dep_004CFF0C; begin end;
procedure TItem.dep_0050ACA8(B: Boolean); begin end;
procedure TItem.dep_0050B090; begin end;
procedure dep_00408C0C(H, ID: Integer); stdcall; begin end;
function dep_00408DDC(H, ID, T: Integer; F: Pointer): Integer; stdcall; begin Result := 0; end;
function dep_00408CA4(H: Integer; M: Cardinal; W, L: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408AAC: Cardinal; stdcall; begin Result := 0; end;
function dep_004082F4: Cardinal; stdcall; begin Result := 0; end;
procedure TX.sub_0050A884(var Msg: TMessage);
var I: Integer; It: TItem;
begin
  if Msg.Msg = $113 then begin
    dep_00408C0C(F4, FC);
    FC := 0;
  end;
  if (Msg.Msg <> $113) and (dep_00408AAC = dep_004082F4) then begin
    Inc(F8);
    if F8 > 5000 then begin
      if FC = 0 then FC := dep_00408DDC(F4, 1, 1, nil);
      F8 := 0;
    end;
  end else
    F8 := 0;
  if FC <> 0 then begin
    Msg.Result := 0;
    Exit;
  end;
  if not dep_00902F08 then begin
    dep_00902F08 := True;
    try
      if (Msg.Msg = dep_00902EF4) or (Msg.Msg = $113) then begin
        for I := dep_00902EF8.F8 - 1 downto 0 do begin
          It := dep_00902EF8.dep_00424D50(I);
          if (It <> nil) and (It.F48 = 1) and It.F40 and (It.F90 = 0) then
            if dep_008FC6AC^.F9C then
              It.dep_0050ACA8(False)
            else
              try
                It.dep_0050B090;
                It.F94 := 0;
              except
                if It.F94 > 500 then begin
                  dep_008FC6AC^.dep_0047C984(Self);
                  It.dep_0050ACA8(False);
                end else if It.F34 <> nil then
                  It.F34.dep_004CFF0C;
                Inc(It.F94);
              end;
        end;
        dep_00902EF8.dep_00424F0C;
        if dep_00902EF8.F8 = 0 then begin
          dep_00902EF8.Free;
          dep_00902EF8 := nil;
          dep_00902EFC.Free;
          dep_00902EFC := nil;
        end else
          dep_00408CA4(F4, dep_00902EF4, 0, 0);
      end;
    finally
      dep_00902F08 := False;
    end;
  end;
  Msg.Result := 0;
end;
end.
