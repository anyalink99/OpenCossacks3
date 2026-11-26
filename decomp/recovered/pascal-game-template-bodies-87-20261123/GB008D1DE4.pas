unit GB008D1DE4;
interface
type
IV = interface(IUnknown)
  procedure M3; stdcall;
  procedure M4; stdcall;
  procedure M5; stdcall;
  procedure M6; stdcall;
  procedure M7; stdcall;
  procedure M8; stdcall;
  function put_WindowStyle(S: Integer): HResult; stdcall;
  procedure M10; stdcall;
  procedure M11; stdcall;
  procedure M12; stdcall;
  procedure M13; stdcall;
  procedure M14; stdcall;
  procedure M15; stdcall;
  procedure M16; stdcall;
  procedure M17; stdcall;
  procedure M18; stdcall;
  procedure M19; stdcall;
  procedure M20; stdcall;
  procedure M21; stdcall;
  procedure M22; stdcall;
  procedure M23; stdcall;
  procedure M24; stdcall;
  procedure M25; stdcall;
  procedure M26; stdcall;
  procedure M27; stdcall;
  procedure M28; stdcall;
  function put_Owner(H: Integer): HResult; stdcall;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  F48: WideString;
  Pad1: array[0..$5C-$4C-1] of Byte;
  F5C: IV;
  procedure dep_008D20D0;
  procedure SetV(V: Integer);
end;
implementation
procedure TX.dep_008D20D0; begin end;
procedure TX.SetV(V: Integer);
begin
  F44 := V;
  if (F48 <> '') and (F5C <> nil) then begin
    F5C.put_Owner(F44);
    F5C.put_WindowStyle($44000000);
    dep_008D20D0;
  end;
end;
end.
