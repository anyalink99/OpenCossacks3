unit GB0054F204_P1;
{ OSWFile3DS smoothing-group helper (GLScene GLFile3DS heritage).
  Every vertex owns a TSmoothIndexArray of 32 Cardinals (128 bytes), one per smoothing group. }
interface
procedure StoreSmoothIndex(ThisIndex, SmoothingGroup, NewIndex: Cardinal; P: Pointer);
implementation
procedure StoreSmoothIndex(ThisIndex, SmoothingGroup, NewIndex: Cardinal; P: Pointer);
// stores NewIndex into the smooth index array of vertex ThisIndex for the lowest group set in SmoothingGroup
asm
        PUSH    EBX
        BSF     EBX, EDX                // smoothing group flag -> group index
        MOV     EDX, [P]                // address of the index arrays
        SHL     EAX, 7                  // ThisIndex * SizeOf(TSmoothIndexArray)
        ADD     EAX, EDX
        LEA     EDX, [EAX + EBX * 4]    // array of this vertex + group index
        MOV     [EDX], ECX              // := NewIndex
        POP     EBX
end;
end.
