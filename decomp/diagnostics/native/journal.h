#pragma once
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdint.h>
#include <stddef.h>

// Native journal is an internal transport, NOT the G0 public JSON ABI.
#pragma pack(push, 1)
struct Saved { uint32_t edi, esi, ebp, esp_before_pushad, ebx, edx, ecx, eax, flags; };
struct Record { uint32_t magic, bytes, kind, thread; uint64_t sequence; uint32_t site, partial; Saved regs; };
struct Blob { uint32_t tag, bytes; }; // payload: tagged byte strings, including DWORD arrays
struct Fault {
    volatile LONG committed;
    uint32_t thread;
    uint64_t sequence;
    uint32_t code, flags, address, parameter_count, parameters[15];
    uint32_t context_size, stack_address, stack_size, partial;
    CONTEXT context;
    unsigned char stack[16384];
};
struct FaultFile {
    uint32_t magic, version, slot_size, slots;
    volatile LONG next, dropped, journal_failed;
    uint32_t image_base, image_size, code_page;
    unsigned char build_sha256[32];
    Fault faults[16];
};
#pragma pack(pop)
static_assert(sizeof(Saved) == 36, "pushad layout");
static_assert(sizeof(Record) == 68, "journal header");
static_assert(offsetof(CONTEXT, Eip) == 184, "x86 CONTEXT");
static_assert(sizeof(CONTEXT) == 716 && sizeof(Fault) == 17208, "fault transport layout");
static_assert(offsetof(Fault, context) == 108 && offsetof(FaultFile, faults) == 72, "fault transport offsets");

enum Kind { Compile=1, Location=2, Copy=3, Flatten=4, EncodeBegin=5,
            EncodeEnd=6, Relocated=7, InstallBegin=8, InstallEnd=9,
            Concat=10, CompileEnd=11, StreamReset=12, TokenizerSource=13 };
extern "C" void __cdecl Observe(uint32_t id, const Saved* regs);
