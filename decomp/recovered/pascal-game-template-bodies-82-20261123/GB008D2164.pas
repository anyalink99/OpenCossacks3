unit GB008D2164;
interface
type
IA = interface(IUnknown)
  procedure m3; stdcall;
  procedure m4; stdcall;
  procedure m5; stdcall;
  procedure m6; stdcall;
  procedure M7; stdcall;
end;
IB = interface(IUnknown)
  procedure m3; stdcall;
  procedure m4; stdcall;
  procedure m5; stdcall;
  procedure m6; stdcall;
  procedure m7; stdcall;
  procedure m8; stdcall;
  procedure m9; stdcall;
  procedure m10; stdcall;
  procedure m11; stdcall;
  procedure m12; stdcall;
  procedure m13; stdcall;
  procedure m14; stdcall;
  procedure m15; stdcall;
  procedure m16; stdcall;
  procedure m17; stdcall;
  procedure m18; stdcall;
  procedure m19; stdcall;
  procedure m20; stdcall;
  procedure m21; stdcall;
  procedure m22; stdcall;
  procedure m23; stdcall;
  procedure m24; stdcall;
  procedure m25; stdcall;
  procedure m26; stdcall;
  procedure m27; stdcall;
  procedure m28; stdcall;
  procedure m29; stdcall;
  procedure m30; stdcall;
  procedure m31; stdcall;
  procedure m32; stdcall;
  procedure m33; stdcall;
  procedure m34; stdcall;
  procedure m35; stdcall;
  procedure m36; stdcall;
  procedure m37; stdcall;
  procedure m38; stdcall;
  procedure m39; stdcall;
  procedure m40; stdcall;
  procedure m41; stdcall;
  procedure m42; stdcall;
  procedure m43; stdcall;
  procedure M44(A: Integer); stdcall;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Byte;
  Pad1: array[0..$48-$41-1] of Byte;
  F48: WideString;
  F4C: Integer;
  F50: IA;
  Pad2: array[0..$5C-$54-1] of Byte;
  F5C: IB;
  procedure dep_008D1D08;
  procedure sub_008D2164;
end;
implementation
procedure TX.dep_008D1D08; begin end;
procedure TX.sub_008D2164;
begin
  if (F40 <> 2) and (F48 <> '') and (F5C <> nil) and (F50 <> nil) then begin
    dep_008D1D08;
    F50.M7;
    F5C.M44(-1);
  end;
end;
end.
