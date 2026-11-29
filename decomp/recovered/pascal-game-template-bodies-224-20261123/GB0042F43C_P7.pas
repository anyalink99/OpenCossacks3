unit GB0042F43C_P7;
interface
uses Windows;
function StdWndProc(Window: HWND; Message, WParam: Longint;
  LParam: Longint): Longint; stdcall; assembler;
implementation
{ Window procedure behind MakeObjectInstance: ECX points to the instance's
  TMethod (Code, Data); build a TMessage on the stack and call the method. }
function StdWndProc(Window: HWND; Message, WParam: Longint;
  LParam: Longint): Longint; stdcall; assembler;
asm
        { TMessage: Msg, WParam, LParam, Result (= 0) }
        XOR     EAX,EAX
        PUSH    EAX
        PUSH    LParam
        PUSH    WParam
        PUSH    Message
        { Method(Message) with Self = TMethod.Data }
        MOV     EDX,ESP
        MOV     EAX,[ECX].Longint[4]
        CALL    [ECX].Pointer
        { drop Msg/WParam/LParam, return TMessage.Result }
        ADD     ESP,12
        POP     EAX
end;
end.
