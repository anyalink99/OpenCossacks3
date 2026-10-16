// Owned-process probe. All engine calls run synchronously on the window thread.
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <cstdio>
#include <cstring>
#include <cmath>
#include <cstdint>

static WNDPROC previous;
static UINT message_id;
static HWND window_handle;
static volatile LONG completed;
struct Result {
    DWORD pid,worker_thread,engine_thread,error;
    int ready,count_before,count_after,modes[3],smoothing,moving,entry_jump;
    float before_x,requested_x,after_x,destination_x;
};
static Result result;
template<class T> static T& field(void* p,unsigned offset) { return *reinterpret_cast<T*>(static_cast<char*>(p)+offset); }
struct DelphiString { int refs,length; char text[21]; };
static DelphiString name_a={-1,18,"C3ProbeOriginal016"};
static DelphiString name_b={-1,18,"C3ProbeModified016"};

static void run_engine() {
    result.engine_thread=GetCurrentThreadId();
    if (reinterpret_cast<uintptr_t>(GetModuleHandleA(nullptr))!=0x400000) {result.error=1;return;}
    void* root=reinterpret_cast<void*(__cdecl*)()>(0x705944)();
    if (!root) return;
    void* sub=field<void*>(root,0x4c); if(!sub)return;
    void* bridge=field<void*>(sub,0x58); if(!bridge)return;
    void* owner=field<void*>(bridge,0x34); if(!owner)return;
    void* manager=field<void*>(owner,0xbc); if(!manager)return;
    void* camera=field<void*>(manager,0x11c); if(!camera)return;
    for(int i=0;i<3;++i)result.modes[i]=field<unsigned char>(camera,0x1c9+i);
    if(result.modes[0]||result.modes[1]||result.modes[2])return;
    void* target=field<void*>(camera,0xb4);if(!target)return;
    void* transform=field<void*>(target,0x44);if(!transform)return;
    using Named=void(__stdcall*)(const char*);
    auto add=reinterpret_cast<Named>(0x5ffe40);
    auto save=reinterpret_cast<Named>(0x5ffee0);
    auto load=reinterpret_cast<Named>(0x600390);
    auto remove=reinterpret_cast<Named>(0x600508);
    auto set_smooth=reinterpret_cast<void(__stdcall*)(unsigned char)>(0x6005b8);
    auto get_smooth=reinterpret_cast<unsigned char(__stdcall*)()>(0x6005f4);
    auto count=reinterpret_cast<int(__stdcall*)()>(0x5ffe7c);
    result.count_before=count();
    if(result.count_before<0||result.count_before>10000){result.error=2;return;}
    // Probe names are unique and must not replace a pre-existing preset.
    void** items=field<void**>(manager,4);
    for(int i=0;i<result.count_before;++i) {
        unsigned char length=field<unsigned char>(items[i],0);
        if(length==name_a.length && !memcmp(static_cast<char*>(items[i])+1,name_a.text,length)){result.error=3;return;}
        if(length==name_b.length && !memcmp(static_cast<char*>(items[i])+1,name_b.text,length)){result.error=3;return;}
    }
    unsigned char old_smooth=get_smooth();
    add(name_a.text);save(name_a.text);
    add(name_b.text);save(name_b.text);
    if(count()!=result.count_before+2){result.error=4;return;}
    items=field<void**>(manager,4);
    void* preset=items[result.count_before+1];
    result.before_x=field<float>(transform,0x1c);
    result.requested_x=result.before_x+128.0f;
    if(!std::isfinite(result.before_x)){result.error=5;return;}
    field<float>(preset,0x18)=result.requested_x;
    set_smooth(1);
    result.smoothing=get_smooth();
    result.entry_jump=*reinterpret_cast<unsigned char*>(0x6005b8)==0xe9;
    load(name_b.text);
    result.after_x=field<float>(transform,0x1c);
    result.destination_x=field<float>(camera,0x158);
    result.moving=field<unsigned char>(camera,0x164);
    // Restore through the same public APIs before releasing the window thread.
    set_smooth(0);load(name_a.text);remove(name_b.text);remove(name_a.text);set_smooth(old_smooth);
    result.count_after=count();result.ready=1;
}

static LRESULT CALLBACK procedure(HWND window,UINT message,WPARAM w,LPARAM l) {
    if(message==message_id) {
        __try { run_engine(); }
        __except(EXCEPTION_EXECUTE_HANDLER) { result.error=GetExceptionCode(); }
        InterlockedExchange(&completed,1);return 1;
    }
    return CallWindowProcA(previous,window,message,w,l);
}
static BOOL CALLBACK find_window(HWND window,LPARAM) {
    DWORD pid=0;GetWindowThreadProcessId(window,&pid);
    char title[256]={};GetWindowTextA(window,title,sizeof(title));
    if(pid==GetCurrentProcessId()&&!GetParent(window)&&IsWindowVisible(window)&&!_stricmp(title,"Cossacks 3")) {
        window_handle=window;return FALSE;
    }
    return TRUE;
}
static DWORD WINAPI worker(void*) {
    result.pid=GetCurrentProcessId();result.worker_thread=GetCurrentThreadId();
    name_a.length=static_cast<int>(strlen(name_a.text));name_b.length=static_cast<int>(strlen(name_b.text));
    for(int i=0;i<60&&!window_handle;++i){EnumWindows(find_window,0);if(!window_handle)Sleep(500);}
    if(window_handle) {
        message_id=RegisterWindowMessageA("C3CameraRecoveryProbe.20261016.v1");
        SetLastError(0);
        previous=reinterpret_cast<WNDPROC>(SetWindowLongPtrA(window_handle,GWLP_WNDPROC,reinterpret_cast<LONG_PTR>(procedure)));
        if(!previous||!message_id)result.error=6;
        else for(int i=0;i<30;++i) {
            InterlockedExchange(&completed,0);
            DWORD_PTR ignored=0;
            auto sent=SendMessageTimeoutA(window_handle,message_id,0,0,SMTO_ABORTIFHUNG|SMTO_BLOCK,5000,&ignored);
            if(!sent||!completed)return 7; // Do not race a still-running callback or retry it.
            if(result.ready||result.error)break;
            Sleep(500);
        }
    } else result.error=8;
    // Static request state and DLL remain alive through process exit even on timeout.
    char path[MAX_PATH];GetModuleFileNameA(nullptr,path,sizeof(path));
    char* slash=strrchr(path,'\\');if(!slash)return 1;strcpy_s(slash+1,sizeof(path)-(slash+1-path),"camera-probe.json");
    FILE* file=nullptr;fopen_s(&file,path,"wb");
    if(file){fprintf(file,"{\"pid\":%lu,\"worker_thread\":%lu,\"engine_thread\":%lu,\"error\":%lu,\"ready\":%d,\"modes\":[%d,%d,%d],\"count_before\":%d,\"count_after\":%d,\"smoothing\":%d,\"moving\":%d,\"entry_jump\":%d,\"before_x\":%.9g,\"requested_x\":%.9g,\"after_x\":%.9g,\"destination_x\":%.9g}\n",
        result.pid,result.worker_thread,result.engine_thread,result.error,result.ready,result.modes[0],result.modes[1],result.modes[2],result.count_before,result.count_after,result.smoothing,result.moving,result.entry_jump,result.before_x,result.requested_x,result.after_x,result.destination_x);fclose(file);}
    return 0;
}
BOOL WINAPI DllMain(HINSTANCE module,DWORD reason,LPVOID) {
    if(reason==DLL_PROCESS_ATTACH){DisableThreadLibraryCalls(module);HANDLE thread=CreateThread(nullptr,0,worker,nullptr,0,nullptr);if(thread)CloseHandle(thread);}
    return TRUE;
}
