// Isolated x86 CPU worker for prevalidated, call-free primitive bodies only.
// Never loads the game, injects a process, or runs arbitrary whole PE images.
#include <windows.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <vector>

struct Registers { uint32_t eax, edx, ecx, flags; };
__declspec(naked) static void __cdecl execute(void *, const Registers *, Registers *) {
    __asm {
        push ebp
        mov ebp, esp
        push ebx
        push esi
        push edi
        mov esi, [ebp+12]
        mov edi, [ebp+16]
        push [esi+12]
        popfd
        mov eax, [esi]
        mov edx, [esi+4]
        mov ecx, [esi+8]
        call dword ptr [ebp+8]
        mov [edi], eax
        mov [edi+4], edx
        mov [edi+8], ecx
        pushfd
        pop eax
        mov [edi+12], eax
        pop edi
        pop esi
        pop ebx
        mov esp, ebp
        pop ebp
        ret
    }
}

static uint32_t rng(uint32_t &state) {
    state ^= state << 13; state ^= state >> 17; state ^= state << 5;
    return state;
}
static bool read32(FILE *file, uint32_t &value) { return fread(&value, 4, 1, file) == 1; }
static uint32_t run_guarded(void *code, Registers *input, Registers *output) {
    __try { execute(code, input, output); return 0; }
    __except(EXCEPTION_EXECUTE_HANDLER) { return GetExceptionCode(); }
}
static void *executable_code(const std::vector<unsigned char> &bytes) {
    void *memory = VirtualAlloc(NULL, bytes.size(), MEM_RESERVE | MEM_COMMIT, PAGE_READWRITE);
    if (!memory) return NULL;
    memcpy(memory, bytes.data(), bytes.size());
    DWORD old = 0;
    if (!VirtualProtect(memory, bytes.size(), PAGE_EXECUTE_READ, &old)) {
        VirtualFree(memory, 0, MEM_RELEASE); return NULL;
    }
    FlushInstructionCache(GetCurrentProcess(), memory, bytes.size());
    return memory;
}

int main(int argc, char **argv) {
    if (argc != 2) { fprintf(stderr, "Expected one validated primitive plan\n"); return 2; }
    FILE *file = NULL;
    if (fopen_s(&file, argv[1], "rb") || !file) return 2;
    uint32_t magic=0, count=0, cases=0;
    if (!read32(file, magic) || !read32(file, count) || !read32(file, cases) ||
        magic != 0x50423344 || count > 5000 || cases < 8 || cases > 4096) {
        fclose(file); return 2;
    }
    printf("{\"schema\":1,\"worker\":\"native-x86-primitives\",\"cases_per_body\":%u,\"rows\":[", cases);
    for (uint32_t number=0; number<count; ++number) {
        uint32_t va=0, left_size=0, right_size=0, memory_size=0, pointer_input=0, fixup_count=0;
        if (!read32(file,va) || !read32(file,left_size) || !read32(file,right_size) ||
            !read32(file,memory_size) || !read32(file,pointer_input) || !read32(file,fixup_count) ||
            !left_size || left_size>64 || !right_size || right_size>64 ||
            !memory_size || memory_size>131072 || pointer_input>1 || fixup_count>8) { fclose(file); return 2; }
        std::vector<uint32_t> fixup_offsets(fixup_count), fixup_targets(fixup_count);
        for (uint32_t i=0; i<fixup_count; ++i) {
            if (!read32(file,fixup_offsets[i]) || !read32(file,fixup_targets[i]) ||
                fixup_offsets[i]>memory_size || memory_size-fixup_offsets[i]<4 || fixup_targets[i]>=memory_size) {
                fclose(file); return 2;
            }
        }
        std::vector<unsigned char> left(left_size), right(right_size), initial(memory_size), original(memory_size);
        if (fread(left.data(),1,left_size,file)!=left_size || fread(right.data(),1,right_size,file)!=right_size) {
            fclose(file); return 2;
        }
        void *a=executable_code(left), *b=executable_code(right);
        unsigned char *buffer=(unsigned char*)VirtualAlloc(NULL,memory_size,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
        if (!a || !b || !buffer) { fclose(file); return 2; }
        bool equal=true; uint32_t reason=0, failed_case=0, completed=0;
        Registers first={}, second={};
        uint32_t random=va ^ 0x753cd3ad;
        const uint32_t values[]={0,1,0xffffffff,0x80000000,0x7fffffff,0x11223344,0x55555555,0xaaaaaaaa};
        for (uint32_t test=0; test<cases; ++test) {
            for (uint32_t i=0;i<memory_size;++i) initial[i]=(unsigned char)rng(random);
            for (uint32_t i=0;i<fixup_count;++i) {
                uint32_t pointer=(uint32_t)(uintptr_t)(buffer+fixup_targets[i]);
                memcpy(initial.data()+fixup_offsets[i],&pointer,4);
            }
            Registers input={pointer_input ? (uint32_t)(uintptr_t)buffer : values[test%8],
                             test<8 ? values[(test+3)%8] : rng(random), rng(random),
                             0x202 | (rng(random)&0x8d5)};
            memcpy(buffer,initial.data(),memory_size);
            uint32_t fault_a=run_guarded(a,&input,&first);
            memcpy(original.data(),buffer,memory_size);
            memcpy(buffer,initial.data(),memory_size);
            uint32_t fault_b=run_guarded(b,&input,&second);
            ++completed;
            if (fault_a || fault_b) { reason=1; equal=false; }
            else if (memcmp(original.data(),buffer,memory_size)) { reason=2; equal=false; }
            else if (first.eax!=second.eax || first.edx!=second.edx || first.ecx!=second.ecx) { reason=3; equal=false; }
            else if ((first.flags^second.flags)&0x8d5) { reason=4; equal=false; }
            if (!equal) { failed_case=test; break; }
        }
        if (number) printf(",");
        printf("{\"va\":%u,\"equal\":%s,\"completed_cases\":%u,\"reason_code\":%u,\"failed_case\":%u,"
               "\"native_regs\":[%u,%u,%u,%u],\"candidate_regs\":[%u,%u,%u,%u]}",
               va,equal?"true":"false",completed,reason,failed_case,
               first.eax,first.edx,first.ecx,first.flags,second.eax,second.edx,second.ecx,second.flags);
        VirtualFree(a,0,MEM_RELEASE); VirtualFree(b,0,MEM_RELEASE); VirtualFree(buffer,0,MEM_RELEASE);
    }
    bool trailing=fgetc(file)!=EOF;
    fclose(file);
    printf("],\"input_complete\":%s}\n",trailing?"false":"true");
    return trailing ? 2 : 0;
}
