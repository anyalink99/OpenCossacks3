// tab_plugins.cpp — schema-driven UI.
//
// На init: читаем [loader] plugins= из c3patch.ini, LoadLibrary каждый
// DLL, GetProcAddress c3plugin_get_schema → собираем список схем.
// Render: итерируем схемы, для каждого поля рендерим контрол по type.
// На commit: WritePrivateProfileString в INI.
//
// Если плагин не экспортирует c3plugin_get_schema — он не показывается
// в GUI (но host'ом всё равно может быть загружен). Это нормально для
// legacy плагинов или служебных DLL.

#include "tab_plugins.h"

#include <windows.h>
#include <stdio.h>
#include <string.h>

#include "imgui/imgui.h"
#include "ini_helper.h"
#include "../shared/c3_plugin.h"

namespace tab_plugins {

// ── Loaded-plugin registry ──────────────────────────────────────────

struct LiveField {
    union {
        bool  b;
        int   i;
        float f;
    } v;
    char s[64];
};

struct LoadedPlugin {
    // hmod удалён — DLL unload'ится через FreeLibrary сразу после копии
    // schema. Это освобождает файл, чтобы plugins/*.dll можно было
    // пересобирать без закрытия GUI.
    c3::PluginSchema  *schema_owned;  // глубокая копия в GUI heap
    LiveField         *live;          // parallel to schema->fields
};

constexpr int MAX_PLUGINS = 16;
static LoadedPlugin g_plugins[MAX_PLUGINS];
static int          g_plugin_count = 0;

// Peacetime special state (per-plugin in case multiple plugins want it;
// for now only game_settings uses it, single instance OK).
static const int   PT_PRESET_VALS[]   = { -1, 0, 10, 20, 30, 45, 60, 90 };
static const char *PT_PRESET_LABELS[] = {
    "(don't touch)", "off (0)", "10 minutes", "20 minutes",
    "30 minutes", "45 minutes", "60 minutes", "90 minutes", nullptr
};
static const int   PT_PRESET_COUNT    = (int)(sizeof(PT_PRESET_VALS)/sizeof(int));

struct PeacetimeState {
    int  preset_idx;
    bool custom_on;
    int  custom_min;
};
static PeacetimeState g_pt = { 0, false, 25 };

static void peacetime_load_from(int v) {
    for (int i = 0; i < PT_PRESET_COUNT; i++) {
        if (PT_PRESET_VALS[i] == v) {
            g_pt.preset_idx = i;
            g_pt.custom_on  = false;
            return;
        }
    }
    g_pt.custom_on   = true;
    g_pt.custom_min  = v;
    g_pt.preset_idx  = 0;
}
static int peacetime_effective() {
    return g_pt.custom_on ? g_pt.custom_min : PT_PRESET_VALS[g_pt.preset_idx];
}

// ── Plugin discovery + load ─────────────────────────────────────────

static int split_csv(char *s, const char **out, int max_out) {
    int n = 0; char *p = s;
    while (*p && n < max_out) {
        while (*p == ' ' || *p == '\t') p++;
        if (!*p) break;
        out[n++] = p;
        while (*p && *p != ',') p++;
        if (*p == ',') *p++ = '\0';
    }
    for (int i = 0; i < n; i++) {
        char *e = (char*)out[i] + strlen(out[i]);
        while (e > out[i] && (e[-1] == ' ' || e[-1] == '\t' || e[-1] == '\r'))
            *--e = '\0';
    }
    return n;
}

static void load_live_field(const c3::PluginField &f, LiveField &lf,
                             const char *section) {
    switch (f.type) {
    case c3::FT_BOOL:
        lf.v.b = ini::get_bool(section, f.key, f.bdef);
        break;
    case c3::FT_INT:
    case c3::FT_INT_ENUM:
        lf.v.i = ini::get_int(section, f.key, f.idef);
        break;
    case c3::FT_FLOAT:
        lf.v.f = ini::get_float(section, f.key, f.fdef);
        break;
    case c3::FT_STRING:
    case c3::FT_STRING_ENUM:
        ini::get_string(section, f.key, f.sdef ? f.sdef : "",
                         lf.s, sizeof(lf.s));
        break;
    case c3::FT_PEACETIME_SPECIAL: {
        int v = ini::get_int(section, f.key, f.idef);
        peacetime_load_from(v);
        lf.v.i = v;
        break;
    }
    }
}

// Same logic as host's apply_schema_defaults (see host/host.cpp). Done
// in GUI too so that launching only the GUI (without Cossacks) populates
// missing defaults.
static void apply_schema_defaults(const c3::PluginSchema *schema) {
    if (!schema || !schema->section) return;
    for (int i = 0; i < schema->field_count; i++) {
        const c3::PluginField &f = schema->fields[i];
        char existing[64];
        DWORD got = GetPrivateProfileStringA(schema->section, f.key, "\x01",
                                              existing, sizeof(existing),
                                              ini::get_path());
        if (got == 1 && existing[0] == '\x01') {
            char val[64];
            switch (f.type) {
            case c3::FT_BOOL: strcpy_s(val, sizeof(val), f.bdef ? "1" : "0"); break;
            case c3::FT_INT: case c3::FT_INT_ENUM: case c3::FT_PEACETIME_SPECIAL:
                snprintf(val, sizeof(val), "%d", f.idef); break;
            case c3::FT_FLOAT:
                snprintf(val, sizeof(val), "%g", f.fdef); break;
            case c3::FT_STRING: case c3::FT_STRING_ENUM:
                strncpy_s(val, sizeof(val), f.sdef ? f.sdef : "", _TRUNCATE); break;
            }
            WritePrivateProfileStringA(schema->section, f.key, val, ini::get_path());
        }
    }
}

static void load_all_state() {
    for (int p = 0; p < g_plugin_count; p++) {
        LoadedPlugin &lp = g_plugins[p];
        if (!lp.schema_owned) continue;
        for (int i = 0; i < lp.schema_owned->field_count; i++) {
            load_live_field(lp.schema_owned->fields[i], lp.live[i],
                             lp.schema_owned->section);
        }
    }
}

// Deep-copy schema из DLL-owned памяти в GUI heap. После этого DLL
// можно безопасно FreeLibrary'ть. Owned-копия живёт до следующего
// discover_plugins() — там free_schema() её освободит.
static c3::PluginSchema *copy_schema(const c3::PluginSchema *src) {
    if (!src) return nullptr;
    c3::PluginSchema *dst = (c3::PluginSchema*)calloc(1, sizeof(*dst));
    dst->schema_version = src->schema_version;
    dst->section = _strdup(src->section ? src->section : "");
    dst->description = _strdup(src->description ? src->description : "");
    dst->field_count = src->field_count;
    c3::PluginField *fields = (c3::PluginField*)calloc(src->field_count,
                                                         sizeof(c3::PluginField));
    for (int i = 0; i < src->field_count; i++) {
        const c3::PluginField &sf = src->fields[i];
        c3::PluginField &df = fields[i];
        df = sf;
        df.key     = _strdup(sf.key     ? sf.key     : "");
        df.label   = sf.label   ? _strdup(sf.label)   : nullptr;
        df.tooltip = sf.tooltip ? _strdup(sf.tooltip) : nullptr;
        df.sdef    = sf.sdef    ? _strdup(sf.sdef)    : nullptr;
        if (sf.enum_labels) {
            int n = 0;
            while (sf.enum_labels[n]) n++;
            char **labels = (char**)calloc(n + 1, sizeof(char*));
            for (int j = 0; j < n; j++) labels[j] = _strdup(sf.enum_labels[j]);
            df.enum_labels = (const char *const *)labels;
            if (sf.enum_int_vals) {
                int *ints = (int*)malloc(n * sizeof(int));
                memcpy(ints, sf.enum_int_vals, n * sizeof(int));
                df.enum_int_vals = ints;
            }
            if (sf.enum_str_vals) {
                char **strs = (char**)calloc(n, sizeof(char*));
                for (int j = 0; j < n; j++) strs[j] = _strdup(sf.enum_str_vals[j]);
                df.enum_str_vals = (const char *const *)strs;
            }
        }
    }
    dst->fields = fields;
    return dst;
}

static void free_schema(c3::PluginSchema *s) {
    if (!s) return;
    free((void*)s->section);
    free((void*)s->description);
    for (int i = 0; i < s->field_count; i++) {
        c3::PluginField *f = (c3::PluginField*)&s->fields[i];
        free((void*)f->key);
        free((void*)f->label);
        free((void*)f->tooltip);
        free((void*)f->sdef);
        if (f->enum_labels) {
            int n = 0;
            while (f->enum_labels[n]) n++;
            for (int j = 0; j < n; j++) free((void*)f->enum_labels[j]);
            free((void*)f->enum_labels);
        }
        if (f->enum_int_vals) free((void*)f->enum_int_vals);
        if (f->enum_str_vals) {
            int n = 0;
            while (f->enum_labels && f->enum_labels[n]) n++;
            for (int j = 0; j < n; j++) free((void*)f->enum_str_vals[j]);
            free((void*)f->enum_str_vals);
        }
    }
    free((void*)s->fields);
    free(s);
}

static void discover_plugins() {
    // Free anything previously loaded (schemas + live arrays)
    for (int i = 0; i < g_plugin_count; i++) {
        if (g_plugins[i].live) {
            free(g_plugins[i].live);
            g_plugins[i].live = nullptr;
        }
        if (g_plugins[i].schema_owned) {
            free_schema(g_plugins[i].schema_owned);
            g_plugins[i].schema_owned = nullptr;
        }
    }
    g_plugin_count = 0;

    char ini_path_copy[MAX_PATH];
    strncpy_s(ini_path_copy, sizeof(ini_path_copy), ini::get_path(), _TRUNCATE);
    // dirname
    char *slash = strrchr(ini_path_copy, '\\');
    if (!slash) return;
    *(slash + 1) = '\0';
    char ini_dir[MAX_PATH];
    strncpy_s(ini_dir, sizeof(ini_dir), ini_path_copy, _TRUNCATE);

    char csv[4096];
    DWORD n = GetPrivateProfileStringA("loader", "plugins", "",
                                        csv, sizeof(csv), ini::get_path());
    if (n == 0) return;

    const char *tokens[MAX_PLUGINS];
    int ntok = split_csv(csv, tokens, MAX_PLUGINS);

    for (int i = 0; i < ntok && g_plugin_count < MAX_PLUGINS; i++) {
        const char *rel = tokens[i];
        char full[MAX_PATH];
        if (rel[0] == '\\' || (strlen(rel) > 1 && rel[1] == ':')) {
            strcpy_s(full, sizeof(full), rel);
        } else {
            snprintf(full, sizeof(full), "%s%s", ini_dir, rel);
        }
        HMODULE hmod = LoadLibraryA(full);
        if (!hmod) continue;
        auto schema_fn = (c3::PluginGetSchemaFn)GetProcAddress(hmod,
                                            C3_PLUGIN_EXPORT_SCHEMA);
        if (!schema_fn) {
            FreeLibrary(hmod);
            continue;
        }
        const c3::PluginSchema *schema = schema_fn();
        if (!schema || !schema->section) {
            FreeLibrary(hmod);
            continue;
        }
        // Deep-copy → own memory → можно FreeLibrary СРАЗУ.
        c3::PluginSchema *owned = copy_schema(schema);
        FreeLibrary(hmod);
        if (!owned) continue;

        LoadedPlugin &lp = g_plugins[g_plugin_count++];
        lp.schema_owned = owned;
        lp.live = (LiveField*)calloc(owned->field_count, sizeof(LiveField));

        apply_schema_defaults(owned);  // write missing keys to INI
    }

    load_all_state();
}

void init() {
    discover_plugins();
}

// ── Drawing ─────────────────────────────────────────────────────────

static void tooltip_if(const char *t) {
    if (t && *t && ImGui::IsItemHovered()) {
        ImGui::BeginTooltip();
        ImGui::PushTextWrapPos(ImGui::GetFontSize() * 35.0f);
        ImGui::TextUnformatted(t);
        ImGui::PopTextWrapPos();
        ImGui::EndTooltip();
    }
}

static const char *label_of(const c3::PluginField &f) {
    return (f.label && *f.label) ? f.label : f.key;
}

static void draw_peacetime_special(const c3::PluginField &f,
                                    const char *section) {
    bool committed = false;
    ImGui::SetNextItemWidth(180);
    ImGui::BeginDisabled(g_pt.custom_on);
    if (ImGui::BeginCombo("##pt_preset", PT_PRESET_LABELS[g_pt.preset_idx])) {
        for (int i = 0; PT_PRESET_LABELS[i]; i++) {
            bool sel = (i == g_pt.preset_idx);
            if (ImGui::Selectable(PT_PRESET_LABELS[i], sel)) {
                g_pt.preset_idx = i;
                committed = true;
            }
            if (sel) ImGui::SetItemDefaultFocus();
        }
        ImGui::EndCombo();
    }
    ImGui::EndDisabled();
    ImGui::SameLine();
    ImGui::TextUnformatted(label_of(f));
    tooltip_if(f.tooltip);

    ImGui::Indent();
    if (ImGui::Checkbox("Custom value (our override)", &g_pt.custom_on))
        committed = true;
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip("Direct gfloat_peacetime override - any number of\n"
                          "minutes, bypassing lobby enum (10/20/30/...).");
    ImGui::SameLine();
    ImGui::BeginDisabled(!g_pt.custom_on);
    ImGui::SetNextItemWidth(120);
    if (ImGui::InputInt("##pt_custom_min", &g_pt.custom_min, 1, 5,
                         ImGuiInputTextFlags_EnterReturnsTrue))
        committed = true;
    if (ImGui::IsItemDeactivatedAfterEdit()) committed = true;
    if (g_pt.custom_min < 0)    g_pt.custom_min = 0;
    if (g_pt.custom_min > 9999) g_pt.custom_min = 9999;
    ImGui::SameLine();
    ImGui::TextDisabled("min");
    ImGui::EndDisabled();
    ImGui::Unindent();

    if (committed) ini::set_int(section, f.key, peacetime_effective());
}

static void draw_field(const c3::PluginField &f, LiveField &lf,
                        const char *section) {
    ImGui::PushID(f.key);
    bool committed = false;
    const char *lab = label_of(f);

    switch (f.type) {
    case c3::FT_BOOL:
        if (ImGui::Checkbox(lab, &lf.v.b)) committed = true;
        break;
    case c3::FT_INT:
        ImGui::SetNextItemWidth(180);
        ImGui::InputInt(lab, &lf.v.i, 1, 10,
                         ImGuiInputTextFlags_EnterReturnsTrue);
        if (ImGui::IsItemDeactivatedAfterEdit()) committed = true;
        if (f.imax > f.imin) {
            if (lf.v.i < f.imin) lf.v.i = f.imin;
            if (lf.v.i > f.imax) lf.v.i = f.imax;
        }
        break;
    case c3::FT_FLOAT:
        ImGui::SetNextItemWidth(180);
        ImGui::InputFloat(lab, &lf.v.f, f.fstep, f.fstep * 10.0f, "%.3g",
                           ImGuiInputTextFlags_EnterReturnsTrue);
        if (ImGui::IsItemDeactivatedAfterEdit()) committed = true;
        if (f.fmax > f.fmin) {
            if (lf.v.f < f.fmin) lf.v.f = f.fmin;
            if (lf.v.f > f.fmax) lf.v.f = f.fmax;
        }
        break;
    case c3::FT_INT_ENUM: {
        if (!f.enum_labels || !f.enum_int_vals) break;
        int sel = 0;
        for (int k = 0; f.enum_labels[k]; k++)
            if (f.enum_int_vals[k] == lf.v.i) { sel = k; break; }
        ImGui::SetNextItemWidth(220);
        if (ImGui::BeginCombo(lab, f.enum_labels[sel])) {
            for (int k = 0; f.enum_labels[k]; k++) {
                bool is_sel = (k == sel);
                if (ImGui::Selectable(f.enum_labels[k], is_sel)) {
                    lf.v.i = f.enum_int_vals[k];
                    committed = true;
                }
                if (is_sel) ImGui::SetItemDefaultFocus();
            }
            ImGui::EndCombo();
        }
        break;
    }
    case c3::FT_STRING_ENUM: {
        if (!f.enum_labels || !f.enum_str_vals) break;
        int sel = 0;
        for (int k = 0; f.enum_labels[k]; k++)
            if (strcmp(f.enum_str_vals[k], lf.s) == 0) { sel = k; break; }
        ImGui::SetNextItemWidth(220);
        if (ImGui::BeginCombo(lab, f.enum_labels[sel])) {
            for (int k = 0; f.enum_labels[k]; k++) {
                bool is_sel = (k == sel);
                if (ImGui::Selectable(f.enum_labels[k], is_sel)) {
                    strncpy_s(lf.s, sizeof(lf.s), f.enum_str_vals[k], _TRUNCATE);
                    committed = true;
                }
                if (is_sel) ImGui::SetItemDefaultFocus();
            }
            ImGui::EndCombo();
        }
        break;
    }
    case c3::FT_STRING:
        ImGui::SetNextItemWidth(220);
        ImGui::InputText(lab, lf.s, sizeof(lf.s));
        if (ImGui::IsItemDeactivatedAfterEdit()) committed = true;
        break;
    case c3::FT_PEACETIME_SPECIAL:
        draw_peacetime_special(f, section);
        ImGui::PopID();
        return;
    }
    tooltip_if(f.tooltip);

    if (committed) {
        switch (f.type) {
        case c3::FT_BOOL:       ini::set_bool  (section, f.key, lf.v.b); break;
        case c3::FT_INT:
        case c3::FT_INT_ENUM:   ini::set_int   (section, f.key, lf.v.i); break;
        case c3::FT_FLOAT:      ini::set_float (section, f.key, lf.v.f); break;
        case c3::FT_STRING:
        case c3::FT_STRING_ENUM: ini::set_string(section, f.key, lf.s); break;
        case c3::FT_PEACETIME_SPECIAL: break;  // handled by draw_peacetime_special
        }
    }
    ImGui::PopID();
}

void draw() {
    ImGui::TextDisabled("Changes auto-save to c3patch.ini; plugins pick them up via INI poll within ~1.5 sec.");
    ImGui::Spacing();
    ImGui::Separator();
    ImGui::Spacing();

    ImGui::BeginChild("##plugins_scroll", ImVec2(0, -ImGui::GetFrameHeightWithSpacing()),
                       false, ImGuiWindowFlags_HorizontalScrollbar);

    if (g_plugin_count == 0) {
        ImGui::TextWrapped("No plugins loaded. Check that c3patch.ini has [loader] plugins= "
                           "set to existing DLLs that export c3plugin_get_schema.");
    }

    for (int p = 0; p < g_plugin_count; p++) {
        LoadedPlugin &lp = g_plugins[p];
        if (!lp.schema_owned) continue;
        const c3::PluginSchema *s = lp.schema_owned;
        ImGui::PushID(s->section);

        // Find the "enabled" field (if any) so we can show its checkbox in the header
        int enabled_idx = -1;
        for (int i = 0; i < s->field_count; i++) {
            if (strcmp(s->fields[i].key, "enabled") == 0) {
                enabled_idx = i;
                break;
            }
        }
        if (enabled_idx >= 0 && s->fields[enabled_idx].type == c3::FT_BOOL) {
            if (ImGui::Checkbox("##en", &lp.live[enabled_idx].v.b)) {
                ini::set_bool(s->section, s->fields[enabled_idx].key,
                              lp.live[enabled_idx].v.b);
            }
            ImGui::SameLine();
        }
        bool open = ImGui::CollapsingHeader(s->section,
            ImGuiTreeNodeFlags_DefaultOpen);

        if (open) {
            if (s->description && *s->description)
                ImGui::TextDisabled("%s", s->description);
            ImGui::Spacing();

            bool body_enabled = (enabled_idx < 0) || lp.live[enabled_idx].v.b;
            ImGui::BeginDisabled(!body_enabled);
            ImGui::Indent();
            for (int i = 0; i < s->field_count; i++) {
                if (i == enabled_idx) continue;  // already in header
                draw_field(s->fields[i], lp.live[i], s->section);
            }
            ImGui::Unindent();
            ImGui::EndDisabled();
            ImGui::Spacing();
        }
        ImGui::PopID();
    }
    ImGui::EndChild();

    if (ImGui::Button("Reload from INI")) {
        load_all_state();
    }
    ImGui::SameLine();
    if (ImGui::Button("Re-scan plugin list")) {
        discover_plugins();
    }
    ImGui::SameLine();
    ImGui::TextDisabled("(reload if INI edited externally; re-scan if plugin DLL added/removed)");
}

}  // namespace tab_plugins
