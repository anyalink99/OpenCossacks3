unit GB0040937C_S;
interface
procedure Move20(const ASource; var ADest; ACount: Integer);
implementation
{Fixed size move operation (FastMM4 small-block upsize move, hand-written assembler)}
procedure Move20(const ASource; var ADest; ACount: Integer);
asm
  mov ecx, [eax]
  mov [edx], ecx
  mov ecx, [eax + 4]
  mov [edx + 4], ecx
  mov ecx, [eax + 8]
  mov [edx + 8], ecx
  mov ecx, [eax + 12]
  mov eax, [eax + 16]
  mov [edx + 12], ecx
  mov [edx + 16], eax
end;
end.
