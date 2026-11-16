// Dedicated diagnostic host. Never modifies a fault's registers or resumes it.
#include "journal.h"
#include <wincrypt.h>
#include <vector>
#include <string>
#include <stddef.h>
#include "sites.generated.h"

static HANDLE journal = INVALID_HANDLE_VALUE, fault_handle, fault_mapping;
static FaultFile* faults;
static CRITICAL_SECTION lock;
static __declspec(align(8)) volatile LONG64 sequence;
static __declspec(thread) bool inside;
static volatile LONG initialized;
static uint64_t written;
static unsigned char* thunks;
static DWORD image_base;
static uint32_t crc_table[256];
static uint32_t crc(uint32_t value, const void* buffer, size_t size) {
    auto data=(const unsigned char*)buffer;
    for (size_t n=0;n<size;++n) value=crc_table[(value^data[n])&255]^(value>>8);
    return value;
}

static bool read(void* out, uintptr_t address, size_t n) {
    if (!n) return true;
    SIZE_T got = 0;
    return address && ReadProcessMemory(GetCurrentProcess(), (void*)address, out, n, &got) && got == n;
}
static uint32_t word(uintptr_t address, bool& ok) {
    uint32_t value = 0; if (!read(&value, address, 4)) ok = false; return value;
}
static void blob(std::vector<unsigned char>& b, uint32_t tag, const void* data, uint32_t n) {
    Blob h = {tag, n}; auto p = (const unsigned char*)&h;
    b.insert(b.end(), p, p + sizeof(h)); p = (const unsigned char*)data;
    if (n) b.insert(b.end(), p, p + n);
}
static void memory(std::vector<unsigned char>& b, uint32_t tag, uintptr_t address, uint32_t n, bool& ok) {
    if (n > 16*1024*1024) { ok = false; return; }
    std::vector<unsigned char> data(n);
    if (!read(data.data(), address, n)) { ok = false; return; }
    blob(b, tag, data.data(), n);
}
static void string(std::vector<unsigned char>& b, uint32_t tag, uintptr_t address, bool& ok) {
    uint32_t n = address ? word(address - 4, ok) : 0;
    memory(b, tag, address, n, ok);
}
static bool write_all(const void* data, DWORD n) {
    DWORD done = 0;
    return WriteFile(journal, data, n, &done, 0) && done == n;
}
static void collect(uint32_t id, const Saved& r) {
    const Site& s = sites[id];
    bool ok = true;
    std::vector<unsigned char> data;
    uint32_t w[8] = {};
    // For inline probes ESP+4 removes PUSHFD. CALL probes additionally have a return PC.
    uintptr_t sp = r.esp_before_pushad + 4 + (s.call ? 4 : 0);
    switch (s.kind) {
    case Compile:
        string(data, 1, r.edx, ok);
        w[0] = (uint32_t)sp; w[1] = r.eax; blob(data, 2, w, 8); break;
    case CompileEnd:
        w[0] = r.ebp + 4; blob(data, 2, w, 4); break;
    case TokenizerSource:
        w[0] = word(word(r.ebp-4, ok)+0x38, ok); w[1] = r.eax;
        blob(data, 2, w, 8); string(data, 1, r.edx, ok); break;
    case Location: {
        uintptr_t token = s.aux ? r.esi : r.edi;
        w[0] = r.eax; w[1] = word(r.eax + 0x20, ok);
        w[2] = word(token + 4, ok); w[3] = word(token + 0x19, ok);
        w[4] = word(token + 0x15, ok); w[5] = r.edx & 255;
        blob(data, 2, w, 24); string(data, 1, word(token + 8, ok), ok); break;
    }
    case Copy:
        w[0] = r.eax; w[1] = r.ecx; w[2] = word(r.eax + 4, ok);
        w[3] = word(r.eax + 8, ok); w[4] = r.edx;
        blob(data, 2, w, 20); memory(data, 1, r.edx, 57, ok); break;
    case Flatten:
        w[0] = r.eax; w[1] = word(r.eax + 8, ok);
        w[2] = s.aux ? r.edi : 0; w[3] = s.aux ? word(r.ebp - 0x40, ok) : 0;
        blob(data, 2, w, 16); break;
    case EncodeBegin: case EncodeEnd: case Relocated:
        // Finish keeps the stream in EBP and the instruction index in EDI.
        w[0] = r.ebp; w[1] = r.edi; w[2] = word(r.ebp + 0x18, ok);
        w[3] = word(r.ebp + 0x10, ok); w[4] = word(r.ebp + 0x14, ok);
        w[5] = r.eax & 255; blob(data, 2, w, 24);
        if (s.kind == Relocated && w[5]) memory(data, 1, w[3], w[2], ok);
        break;
    case InstallBegin:
        w[0] = r.eax; w[1] = word(r.eax + 0x4c, ok); w[2] = word(r.eax + 0x5c, ok);
        w[3] = r.edx; w[4] = r.ecx; blob(data, 2, w, 20); break;
    case InstallEnd:
        w[0] = r.ebx; w[1] = r.esi; w[2] = r.edi; blob(data, 2, w, 12); break;
    case Concat:
        w[0] = r.ebx; w[1] = r.edx; blob(data, 2, w, 8);
        if (r.edx != 7) { ok = false; break; }
        // LStrCatN receives the seven strings on the stack in reverse order.
        for (unsigned n=0; n<7; ++n) string(data, 10+n, word(sp + (6-n)*4, ok), ok);
        break;
    case StreamReset:
        w[0] = r.esi; blob(data, 2, w, 4); break;
    }
    Record h = {0x314a3343, (uint32_t)(sizeof(Record)+data.size()+4), s.kind, GetCurrentThreadId(),
                (uint64_t)InterlockedIncrement64(&sequence), s.va, ok ? 0u : 1u, r};
    uint32_t checksum=crc(crc(0xffffffff,&h,sizeof(h)),data.data(),data.size())^0xffffffff;
    EnterCriticalSection(&lock);
    if (written + h.bytes > 1024ull*1024*1024 || !write_all(&h, sizeof(h)) || !write_all(data.data(), (DWORD)data.size()) || !write_all(&checksum,4))
        InterlockedExchange(&faults->journal_failed, 1);
    written += h.bytes;
    LeaveCriticalSection(&lock);
}
extern "C" void __cdecl Observe(uint32_t id, const Saved* regs) {
    DWORD error = GetLastError();
    if (inside || !faults || id >= sizeof(sites)/sizeof(sites[0])) { SetLastError(error); return; }
    inside = true;
    try { collect(id, *regs); }
    catch (...) { InterlockedExchange(&faults->journal_failed, 1); }
    inside = false;
    SetLastError(error);
}
static LONG CALLBACK on_fault(EXCEPTION_POINTERS* ep) {
    DWORD error = GetLastError();
    const DWORD code = ep->ExceptionRecord->ExceptionCode;
    bool hardware = code == 0xc0000005 || code == 0xc0000006 || code == 0xc000001d ||
        code == 0xc0000094 || code == 0xc0000095 || code == 0xc0000096 || code == 0xc00000fd ||
        code == 0xc0000374 || code == 0xc0000409 || (code >= 0xc000008d && code <= 0xc0000093);
    if (!faults || inside || !hardware) { SetLastError(error); return EXCEPTION_CONTINUE_SEARCH; }
    inside = true;
    // No heap, locks, JSON, disk writes, unwinding, recovery or register edits here.
    unsigned ticket = (unsigned)InterlockedIncrement(&faults->next) - 1;
    Fault& f = faults->faults[ticket % 16];
    LONG previous = f.committed;
    if (previous < 0 || InterlockedCompareExchange(&f.committed,-1,previous)!=previous) {
        InterlockedIncrement(&faults->dropped);
    } else {
        if (previous == 1) InterlockedIncrement(&faults->dropped);
        f.partial = 0; f.stack_size = 0;
        f.thread = GetCurrentThreadId(); f.sequence = InterlockedIncrement64(&sequence);
        f.code = code; f.flags = ep->ExceptionRecord->ExceptionFlags;
        f.address = (uint32_t)ep->ExceptionRecord->ExceptionAddress;
        f.parameter_count = ep->ExceptionRecord->NumberParameters;
        if (f.parameter_count > 15) { f.parameter_count = 15; f.partial = 1; }
        for (unsigned n=0; n<f.parameter_count; ++n) f.parameters[n] = (uint32_t)ep->ExceptionRecord->ExceptionInformation[n];
        f.context_size = sizeof(CONTEXT); f.context = *ep->ContextRecord;
        f.stack_address = f.context.Esp;
        // Copy up to the current committed stack region, never cross an unreadable boundary.
        MEMORY_BASIC_INFORMATION mbi = {};
        if (VirtualQuery((void*)f.stack_address, &mbi, sizeof(mbi)) && mbi.State == MEM_COMMIT && !(mbi.Protect & (PAGE_GUARD|PAGE_NOACCESS))) {
            uintptr_t available = (uintptr_t)mbi.BaseAddress + mbi.RegionSize - f.stack_address;
            f.stack_size = (DWORD)(available < sizeof(f.stack) ? available : sizeof(f.stack));
            if (!read(f.stack, f.stack_address, f.stack_size)) { f.stack_size = 0; f.partial = 1; }
        } else f.partial = 1;
        InterlockedExchange(&f.committed, 1);
    }
    inside = false;
    SetLastError(error);
    return EXCEPTION_CONTINUE_SEARCH;
}
static DWORD WINAPI flush_thread(void*) {
    for (;;) { Sleep(200); FlushViewOfFile(faults, sizeof(*faults)); }
}
static bool hash_file(const wchar_t* name, unsigned char result[32]) {
    HANDLE h = CreateFileW(name, GENERIC_READ, FILE_SHARE_READ|FILE_SHARE_WRITE|FILE_SHARE_DELETE, 0, OPEN_EXISTING, 0, 0);
    if (h == INVALID_HANDLE_VALUE) return false;
    HCRYPTPROV provider=0; HCRYPTHASH hash=0;
    bool ok = CryptAcquireContextW(&provider, 0, 0, PROV_RSA_AES, CRYPT_VERIFYCONTEXT) && CryptCreateHash(provider, CALG_SHA_256, 0, 0, &hash);
    unsigned char buf[65536]; DWORD got;
    while (ok) { if (!ReadFile(h, buf, sizeof(buf), &got, 0)) { ok=false; break; } if (!got) break; ok = !!CryptHashData(hash, buf, got, 0); }
    DWORD size=32; if (ok) ok = !!CryptGetHashParam(hash, HP_HASHVAL, result, &size, 0);
    if (hash) CryptDestroyHash(hash); if (provider) CryptReleaseContext(provider, 0); CloseHandle(h); return ok;
}
static void emit32(std::vector<unsigned char>& b, uint32_t n) { for (int k=0;k<4;++k) b.push_back((unsigned char)(n>>(8*k))); }
static void relative(std::vector<unsigned char>& b, unsigned char op, uintptr_t target, uintptr_t base) {
    b.push_back(op); emit32(b, (uint32_t)(target-(base+b.size()+4)));
}
static void probe(std::vector<unsigned char>& b, uint32_t id, uintptr_t base) {
    // PUSHFD/PUSHAD, preserve x87/SSE state and align FXSAVE; restore exact ESP/flags.
    const unsigned char pre[] = {0x9c,0x60,0x8b,0xdc,0x81,0xec,0x10,0x02,0,0,0x83,0xe4,0xf0,0x0f,0xae,0x04,0x24,0xfc,0x53,0x68};
    b.insert(b.end(), pre, pre+sizeof(pre)); emit32(b,id); relative(b,0xe8,(uintptr_t)&Observe,base);
    const unsigned char post[] = {0x83,0xc4,8,0x0f,0xae,0x0c,0x24,0x8b,0xe3,0x61,0x9d};
    b.insert(b.end(),post,post+sizeof(post));
}
static bool install_hooks() {
    const size_t count=sizeof(sites)/sizeof(sites[0]);
    for (size_t n=0;n<count;++n) if (sites[n].size && memcmp((void*)sites[n].va,sites[n].bytes,sites[n].size)) return false;
    thunks=(unsigned char*)VirtualAlloc(0,count*256,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE); if (!thunks) return false;
    for (size_t n=0;n<count;++n) {
        const Site& s=sites[n]; uintptr_t at=(uintptr_t)thunks+n*256;
        if (!s.size) continue;
        std::vector<unsigned char> b; probe(b,(uint32_t)n,at);
        if (s.after) { relative(b,0xe8,s.target,at); probe(b,s.after,at); b.push_back(0xc3); }
        else if (s.call) relative(b,0xe9,s.target,at); // tail jump preserves Delphi callee cleanup and argument stack
        else { b.insert(b.end(),s.bytes,s.bytes+s.size); relative(b,0xe9,s.va+s.size,at); }
        if (b.size()>256) return false; memcpy((void*)at,b.data(),b.size());
    }
    DWORD old; if (!VirtualProtect(thunks,count*256,PAGE_EXECUTE_READ,&old)) return false;
    if (!FlushInstructionCache(GetCurrentProcess(),thunks,count*256)) return false;
    // Initialization runs on the entry thread before original game entry. No hot patching.
    for (size_t n=0;n<count;++n) {
        const Site& s=sites[n]; if (!s.size) continue;
        if (!VirtualProtect((void*)s.va,s.size,PAGE_EXECUTE_READWRITE,&old)) return false;
        unsigned char patch[16]; memset(patch,0x90,sizeof(patch)); patch[0]=s.call?0xe8:0xe9;
        *(uint32_t*)(patch+1)=(uint32_t)((uintptr_t)thunks+n*256-s.va-5); memcpy((void*)s.va,patch,s.size);
        DWORD ignored; if (!VirtualProtect((void*)s.va,s.size,old,&ignored) || !FlushInstructionCache(GetCurrentProcess(),(void*)s.va,s.size)) return false;
    }
    return true;
}
static DWORD initialize_impl() {
    if (InterlockedCompareExchange(&initialized,1,0)) return 1;
    image_base=(DWORD)GetModuleHandleW(0); if (image_base != 0x400000 || !IsProcessorFeaturePresent(PF_XMMI_INSTRUCTIONS_AVAILABLE)) return 2;
    wchar_t exe[32768]; DWORD length=GetModuleFileNameW(0,exe,32768); if (!length || length>=32768) return 3;
    std::wstring dir(exe); size_t slash=dir.find_last_of(L"\\/"); if (slash==std::wstring::npos) return 3;
    dir.resize(slash+1); FILETIME time; GetSystemTimeAsFileTime(&time);
    wchar_t suffix[100]; wsprintfW(suffix,L"diagnostics-%lu-%08lx%08lx",GetCurrentProcessId(),time.dwHighDateTime,time.dwLowDateTime); dir+=suffix;
    if (!CreateDirectoryW(dir.c_str(),0)) return 4;
    journal=CreateFileW((dir+L"\\journal.bin").c_str(),GENERIC_WRITE,FILE_SHARE_READ,0,CREATE_NEW,FILE_ATTRIBUTE_NORMAL|FILE_FLAG_WRITE_THROUGH,0);
    fault_handle=CreateFileW((dir+L"\\faults.bin").c_str(),GENERIC_READ|GENERIC_WRITE,FILE_SHARE_READ,0,CREATE_NEW,FILE_ATTRIBUTE_NORMAL,0);
    if (journal==INVALID_HANDLE_VALUE || fault_handle==INVALID_HANDLE_VALUE) return 5;
    fault_mapping=CreateFileMappingW(fault_handle,0,PAGE_READWRITE,0,sizeof(FaultFile),0); if (!fault_mapping) return 6;
    faults=(FaultFile*)MapViewOfFile(fault_mapping,FILE_MAP_WRITE|FILE_MAP_READ,0,0,sizeof(FaultFile)); if (!faults) return 6;
    faults->magic=0x31463343; faults->version=1; faults->slot_size=sizeof(Fault); faults->slots=16;
    faults->image_base=image_base;
    faults->code_page=GetACP();
    faults->image_size=((IMAGE_NT_HEADERS*)(image_base+((IMAGE_DOS_HEADER*)image_base)->e_lfanew))->OptionalHeader.SizeOfImage;
    if (!hash_file(exe,faults->build_sha256)) return 7;
    InitializeCriticalSection(&lock);
    for (unsigned n=0;n<256;++n) { unsigned c=n; for(unsigned k=0;k<8;++k) c=(c&1)?0xedb88320^(c>>1):c>>1; crc_table[n]=c; }
    if (!AddVectoredExceptionHandler(1,on_fault)) return 8;
    HANDLE worker=CreateThread(0,0,flush_thread,0,0,0); if (!worker) return 9; CloseHandle(worker);
    if (!install_hooks()) return 10;
    FlushViewOfFile(faults,sizeof(*faults)); return 0;
}
extern "C" __declspec(dllexport) DWORD __stdcall DiagnosticsInitialize() {
    try { return initialize_impl(); }
    catch (...) { return 11; }
}
BOOL WINAPI DllMain(HINSTANCE,DWORD,LPVOID) {
    return TRUE;
}
