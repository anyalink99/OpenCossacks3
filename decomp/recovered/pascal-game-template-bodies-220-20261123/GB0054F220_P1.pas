unit GB0054F220_P1;
{ OSWFile3DS smoothing-group helper (GLScene GLFile3DS heritage).
  Every vertex owns a TSmoothIndexArray of 32 Cardinals (128 bytes), one per smoothing group. }
interface
function GetSmoothIndex(ThisIndex, SmoothingGroup: Cardinal; P: Pointer): Integer;
implementation
function GetSmoothIndex(ThisIndex, SmoothingGroup: Cardinal; P: Pointer): Integer;
// returns the vertex index stored for vertex ThisIndex and the lowest group set in SmoothingGroup
asm
        PUSH    EBX
        BSF     EBX, EDX                // smoothing group flag -> group index
        SHL     EAX, 7                  // ThisIndex * SizeOf(TSmoothIndexArray)
        ADD     EAX, ECX                // + address of the index arrays
        LEA     ECX, [EAX + EBX * 4]    // array of this vertex + group index
        MOV     EAX, [ECX]              // Result := stored index
        POP     EBX
end;
end.
