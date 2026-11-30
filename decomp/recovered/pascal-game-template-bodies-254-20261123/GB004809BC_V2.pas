unit GB004809BC_V2;
interface
uses SysUtils;
type
  { Menus.EMenuError (native VMT self-pointer cell 0047FA5C) }
  TC0047FA5C = class(Exception);
procedure Error(ResStr: PResStringRec);
implementation
procedure Error(ResStr: PResStringRec);

  function ReturnAddr: Pointer;
  asm
          MOV     EAX,[ESP+8]
  end;

begin
  raise TC0047FA5C.CreateRes(ResStr) at ReturnAddr;
end;
end.
