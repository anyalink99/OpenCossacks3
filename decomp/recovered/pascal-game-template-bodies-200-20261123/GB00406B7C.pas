unit GB00406B7C;
interface
procedure _DynArrayHigh;
implementation
procedure _DynArrayHigh;
asm
{       FUNCTION _DynArrayHigh(const a: array of ...): Longint; }
{     ->EAX     Pointer to array or nil                         }
{     <-EAX     High bound of array or -1                       }
        CALL System.@DynArrayLength
        DEC     EAX
end;
end.
