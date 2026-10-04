// Execute one prevalidated leaf through the edited PE's actual entry thunk.
// SEC_IMAGE maps sections but runs no EXE entry point/import/DLL initialization.
#include <windows.h>
#include <stdint.h>
#include <stdio.h>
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
static uint32_t guarded(void *code, Registers *input, Registers *output) {
    __try { execute(code,input,output); return 0; }
    __except(EXCEPTION_EXECUTE_HANDLER) { return GetExceptionCode(); }
}
static uint32_t random_value(uint32_t &state) {
    state^=state<<13; state^=state>>17; state^=state<<5; return state;
}
int main(int argc,char **argv) {
    if (argc!=3) return 2;
    FILE *plan=NULL;
    if (fopen_s(&plan,argv[2],"rb") || !plan) return 2;
    uint32_t header[6]={}; // magic, entry RVA, code size, memory size, cases, pointer input
    if (fread(header,4,6,plan)!=6 || (header[0]!=0xc3450001 && header[0]!=0xc3450002) ||
        !header[2] || header[2]>(header[0]==0xc3450001 ? 64u : 1024u*1024u) ||
        !header[3] || header[3]>131072 || header[4]<8 || header[4]>4096 || header[5]>1) {
        fclose(plan); return 2;
    }
    uint32_t expected_offset=0;
    if (header[0]==0xc3450002 && (fread(&expected_offset,4,1,plan)!=1 || expected_offset>=header[2])) {
        fclose(plan); return 2;
    }
    std::vector<unsigned char> code(header[2]),initial(header[3]),first_memory(header[3]);
    if (fread(code.data(),1,code.size(),plan)!=code.size() || fgetc(plan)!=EOF) { fclose(plan); return 2; }
    fclose(plan);
    HANDLE file=CreateFileA(argv[1],GENERIC_READ,FILE_SHARE_READ,NULL,OPEN_EXISTING,0,NULL);
    if (file==INVALID_HANDLE_VALUE) return 2;
    HANDLE mapping=CreateFileMappingW(file,NULL,PAGE_READONLY|SEC_IMAGE,0,0,NULL);
    CloseHandle(file);
    if (!mapping) { fprintf(stderr,"SEC_IMAGE mapping failed: %lu\n",GetLastError()); return 2; }
    unsigned char *image=(unsigned char*)MapViewOfFile(mapping,FILE_MAP_READ,0,0,0);
    CloseHandle(mapping);
    if (!image) return 2;
    IMAGE_DOS_HEADER *dos=(IMAGE_DOS_HEADER*)image;
    if (dos->e_magic!=IMAGE_DOS_SIGNATURE || dos->e_lfanew<=0 || dos->e_lfanew>1024*1024) return 2;
    IMAGE_NT_HEADERS32 *nt=(IMAGE_NT_HEADERS32*)(image+dos->e_lfanew);
    if (nt->Signature!=IMAGE_NT_SIGNATURE || nt->FileHeader.Machine!=IMAGE_FILE_MACHINE_I386 ||
        header[1]>=nt->OptionalHeader.SizeOfImage) return 2;
    unsigned char *expected=(unsigned char*)VirtualAlloc(NULL,code.size(),MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    unsigned char *buffer=(unsigned char*)VirtualAlloc(NULL,header[3],MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if (!expected || !buffer) return 2;
    memcpy(expected,code.data(),code.size());
    DWORD old=0;
    if (!VirtualProtect(expected,code.size(),PAGE_EXECUTE_READ,&old)) return 2;
    FlushInstructionCache(GetCurrentProcess(),expected,code.size());
    bool equal=true; uint32_t reason=0,completed=0,state=0x75dcaf02;
    const uint32_t edges[]={0,1,0xffffffff,0x80000000,0x7fffffff,0x11223344,0x55555555,0xaaaaaaaa};
    for (uint32_t test=0;test<header[4];++test) {
        for (uint32_t i=0;i<header[3];++i) initial[i]=(unsigned char)random_value(state);
        Registers input={header[5] ? (uint32_t)(uintptr_t)buffer : edges[test%8],
            test<8 ? edges[(test+3)%8] : random_value(state),random_value(state),0x202|(random_value(state)&0x8d5)};
        Registers left={},right={};
        memcpy(buffer,initial.data(),header[3]);
        uint32_t a=guarded(expected+expected_offset,&input,&left);
        memcpy(first_memory.data(),buffer,header[3]);
        memcpy(buffer,initial.data(),header[3]);
        uint32_t b=guarded(image+header[1],&input,&right);
        ++completed;
        if (a || b) { equal=false; reason=1; }
        else if (memcmp(first_memory.data(),buffer,header[3])) { equal=false; reason=2; }
        else if (left.eax!=right.eax || left.edx!=right.edx || left.ecx!=right.ecx) { equal=false; reason=3; }
        else if ((left.flags^right.flags)&0x8d5) { equal=false; reason=4; }
        if (!equal) break;
    }
    printf("{\"windows_sec_image_mapped\":true,\"entry_thunk_equal_to_compiled_body\":%s,"
        "\"placed_graph_equal_to_relocated_compiler_graph\":%s,"
        "\"completed_cases\":%u,\"reason_code\":%u,\"game_initializers_executed\":false}\n",
        equal?"true":"false",header[0]==0xc3450002 && equal?"true":"false",completed,reason);
    VirtualFree(expected,0,MEM_RELEASE); VirtualFree(buffer,0,MEM_RELEASE); UnmapViewOfFile(image);
    return equal ? 0 : 1;
}
