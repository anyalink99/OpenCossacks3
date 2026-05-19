#include "tab_plugins.h"

#include <windows.h>
#include <stdio.h>
#include <string.h>

#include "imgui/imgui.h"
#include "ini_helper.h"

namespace tab_plugins {

// ── Schema definitions ──────────────────────────────────────────────

enum FieldKind {
    FK_BOOL,           // checkbox
    FK_INT_INPUT,      // integer input with +/- buttons (Enter / focus-loss commits)
    FK_FLOAT_INPUT,    // float input with +/- buttons
    FK_INT_ENUM,       // combo, int-valued
    FK_STRING_ENUM,    // combo, string-valued (writes string to INI)
    FK_STRING_FREE,    // free-text input (empty string = «не трогать»)
    FK_PEACETIME_SPECIAL, // game_settings.peacetime: preset combo + custom override
};

// Forward decl — used by load_plugin() but defined later (near draw_peacetime).
static void peacetime_load_from(int v);

struct Field {
    const char *key;
    const char *label;
    const char *tooltip;
    FieldKind   kind;
    // numeric defaults / ranges
    float       fmin, fmax, fdef, fstep;
    int         imin, imax, idef;
    bool        bdef;
    // for enums
    const char *const *enum_labels;   // null-terminated array of labels
    const int        *enum_int_vals;  // for INT_ENUM
    const char *const *enum_str_vals; // for STRING_ENUM (if NULL, use labels)
    const char *sdef;
};

// ── game_settings ────────────────────────────────────────────────────
//
// Для STRING_ENUM-полей: LABELS — что показывается в combo, VALUES —
// что пишется в INI. «не трогать» → пустая строка в INI (плагин
// интерпретирует пусто как «использовать lobby-настройку»).
static const char *G_FOW_LABELS[]            = { "(не трогать)", "off", "on", nullptr };
static const char *G_FOW_VALUES[]            = { "",             "off", "on" };
static const char *G_YES_NO_DEFAULT_LABELS[] = { "(не трогать)", "no", "yes", nullptr };
static const char *G_YES_NO_DEFAULT_VALUES[] = { "",             "no", "yes" };
static const char *G_LIMIT_LABELS[]   = { "(не трогать)", "500", "750", "1000", "1500", "2200", "3000", "5000", "8000", nullptr };
static const char *G_LIMIT_VALUES[]   = { "",             "500", "750", "1000", "1500", "2200", "3000", "5000", "8000" };
static const char *G_STARTUNITS_LABELS[] = {
    "(не трогать)", "default", "small_army", "medium_army", "large_army",
    "towers", "cannons", "cannons_and_howitzers", "barrack17", "barrack18",
    "village", "log_cabins", "union", "peasant_slot", "different_nations", nullptr
};
static const char *G_STARTUNITS_VALUES[] = {
    "", "default", "small_army", "medium_army", "large_army",
    "towers", "cannons", "cannons_and_howitzers", "barrack17", "barrack18",
    "village", "log_cabins", "union", "peasant_slot", "different_nations"
};

static const Field FIELDS_GAME_SETTINGS[] = {
    {"starting_resources", "Стартовые ресурсы",
     "Дать каждому игроку N каждого ресурса. 0 = не трогать.",
     FK_INT_INPUT, 0,0,0,0,  0, 999999, 0, false, nullptr,nullptr,nullptr,nullptr},

    {"peacetime", "Peacetime",
     "Стандартные lobby-варианты + Custom value (наш обход — любое число минут через прямую запись в gfloat_peacetime).",
     FK_PEACETIME_SPECIAL, 0,0,0,0, 0,0,-1, false, nullptr,nullptr,nullptr,nullptr},

    {"fow", "Fog of War",
     "off = вся карта видна (баллоны становятся неактуальны).",
     FK_STRING_ENUM, 0,0,0,0, 0,0,0, false,
     G_FOW_LABELS, nullptr, G_FOW_VALUES, ""},

    {"balloons", "Балloons (lobby)", "",
     FK_STRING_ENUM, 0,0,0,0, 0,0,0, false,
     G_YES_NO_DEFAULT_LABELS, nullptr, G_YES_NO_DEFAULT_VALUES, ""},

    {"cannons", "Cannons (lobby)",
     "no также отключает башни и стены (engine ограничение).",
     FK_STRING_ENUM, 0,0,0,0, 0,0,0, false,
     G_YES_NO_DEFAULT_LABELS, nullptr, G_YES_NO_DEFAULT_VALUES, ""},

    {"century18", "Century 18 (старт)",
     "yes = старт в 18 веке вместо 17.",
     FK_STRING_ENUM, 0,0,0,0, 0,0,0, false,
     G_YES_NO_DEFAULT_LABELS, nullptr, G_YES_NO_DEFAULT_VALUES, ""},

    {"limit", "Лимит юнитов",
     "Только перечисленные числа допустимы.",
     FK_STRING_ENUM, 0,0,0,0, 0,0,0, false,
     G_LIMIT_LABELS, nullptr, G_LIMIT_VALUES, ""},

    {"startingunits", "Стартовая армия", "",
     FK_STRING_ENUM, 0,0,0,0, 0,0,0, false,
     G_STARTUNITS_LABELS, nullptr, G_STARTUNITS_VALUES, ""},
};

// ── balance_tweaks ───────────────────────────────────────────────────
static const Field FIELDS_BALANCE[] = {
    {"buildtime",    "Время постройки/производства",
     "Множитель. 0.5 = 2× быстрее. 1.0 = no-op.",
     FK_FLOAT_INPUT, 0.1f, 5.0f, 1.0f, 0.05f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"hp",           "Max HP",
     "Множитель макс. HP всех юнитов и зданий.",
     FK_FLOAT_INPUT, 0.1f, 10.0f, 1.0f, 0.1f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"damage",       "Урон оружия",
     "Множитель base damage всех типов оружия.",
     FK_FLOAT_INPUT, 0.1f, 10.0f, 1.0f, 0.1f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"attack_speed", "Скорость атак",
     "> 1.0 = чаще атакуют. Делит cooldown между ударами.",
     FK_FLOAT_INPUT, 0.1f, 5.0f, 1.0f, 0.05f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"vision",       "Радиус обзора",
     "Множитель vision у юнитов и зданий (включая башни).",
     FK_FLOAT_INPUT, 0.1f, 5.0f, 1.0f, 0.1f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"cost",         "Стоимость",
     "Множитель цены по всем ресурсам.",
     FK_FLOAT_INPUT, 0.1f, 5.0f, 1.0f, 0.05f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
};

// ── cheats ───────────────────────────────────────────────────────────
static const Field FIELDS_CHEATS[] = {
    {"switch_player",     "Switch player  (Alt+1..8)",
     "Взять контроль над союзником (AFK / вышел).",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"peace_mode",        "Peace mode  (Ctrl+W)",
     "Toggle стрельбы.",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"no_fog_of_war",     "No fog of war",
     "Cheat-механизм, отдельно от game_settings.fow.",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"place_units",       "Place units  (P)",
     "Editor-панель размещения юнитов (любая нация).",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"no_speed_limit",    "No speed limit",
     "Editor-only. Может ломать MP-sync.",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"copy_paste",        "Copy/paste",
     "Editor-only.",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"move_units",        "Move units (force)",
     "Editor-only.",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"show_all_missions", "Show all missions",
     "Кампания/single-player.",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
};

// ── hp_bars ──────────────────────────────────────────────────────────
static const Field FIELDS_HP_BARS[] = {
    {"width", "Ширина полоски (world units)", "",
     FK_FLOAT_INPUT, 0.3f, 5.0f, 1.5f, 0.1f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"height_offset", "Высота над юнитом (world units)", "",
     FK_FLOAT_INPUT, 0.0f, 5.0f, 1.5f, 0.1f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"show_buildings", "Над зданиями",
     "По умолчанию — только над юнитами.",
     FK_BOOL, 0,0,0,0,0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"update_ms", "Частота обновления (ms)",
     "Floor 30ms в плагине. Меньше → плавнее, дороже.",
     FK_INT_INPUT, 0,0,0,0,  30, 5000, 150, false, nullptr,nullptr,nullptr,nullptr},
};

// ── unit_groups ──────────────────────────────────────────────────────
static const int ALIGN_VALUES[] = { 0, 1, 2 };
static const char *ALIGN_LABELS[] = { "0 — left/top", "1 — center", "2 — right/bottom", nullptr };

static const Field FIELDS_UNIT_GROUPS[] = {
    {"height_offset", "Высота над группой", "",
     FK_FLOAT_INPUT, 0.5f, 5.0f, 2.5f, 0.1f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"text_scale", "Масштаб текста", "",
     FK_FLOAT_INPUT, 0.005f, 0.1f, 0.03f, 0.005f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"update_ms", "Частота обновления (ms)",
     "Floor 100ms в плагине.",
     FK_INT_INPUT, 0,0,0,0,  100, 5000, 250, false, nullptr,nullptr,nullptr,nullptr},
    {"min_group", "Мин. размер группы (не показывать ниже)", "",
     FK_INT_INPUT, 0,0,0,0,  1, 20, 2, false, nullptr,nullptr,nullptr,nullptr},
    {"text_align", "Выравнивание по горизонтали", "",
     FK_INT_ENUM, 0,0,0,0, 0,0,2, false, ALIGN_LABELS, ALIGN_VALUES, nullptr, nullptr},
    {"text_layout", "Выравнивание по вертикали", "",
     FK_INT_ENUM, 0,0,0,0, 0,0,2, false, ALIGN_LABELS, ALIGN_VALUES, nullptr, nullptr},
    {"shadow_enabled", "Тень для читаемости",
     "Отключить если рендерится поверх текста.",
     FK_BOOL, 0,0,0,0,0,0,0, true, nullptr,nullptr,nullptr,nullptr},
    {"shadow_offset_x", "Тень — offset X (world)", "",
     FK_FLOAT_INPUT, -0.5f, 0.5f, 0.03f, 0.01f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"shadow_offset_y", "Тень — offset Y (world)", "",
     FK_FLOAT_INPUT, -0.5f, 0.5f, -0.06f, 0.01f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
    {"shadow_offset_z", "Тень — offset Z (world)", "",
     FK_FLOAT_INPUT, -0.5f, 0.5f, -0.06f, 0.01f, 0,0,0, false, nullptr,nullptr,nullptr,nullptr},
};

// ── Plugin list ──────────────────────────────────────────────────────
struct Plugin {
    const char *section;
    const char *title;
    const char *description;
    const Field *fields;
    int field_count;
};

static const Plugin PLUGINS[] = {
    {"game_settings", "Game settings",
     "Lobby-настройки + peacetime + fow + стартовые ресурсы. Apply на старте каждого матча.",
     FIELDS_GAME_SETTINGS, sizeof(FIELDS_GAME_SETTINGS)/sizeof(Field)},

    {"balance_tweaks", "Balance tweaks",
     "Глобальные множители для unit/building статов. Apply на старте матча.",
     FIELDS_BALANCE, sizeof(FIELDS_BALANCE)/sizeof(Field)},

    {"cheats", "Cheats",
     "Разблокирует встроенные gProfile.bCheat* флаги cossacks (недоступны через UI стока).",
     FIELDS_CHEATS, sizeof(FIELDS_CHEATS)/sizeof(Field)},

    {"hp_bars", "HP bars (визуал)",
     "Полоски HP над юнитами через DebugDrawLine.",
     FIELDS_HP_BARS, sizeof(FIELDS_HP_BARS)/sizeof(Field)},

    {"unit_groups", "Unit groups (визуал)",
     "Над группами same-type юнитов показывает count / DPS / HP.",
     FIELDS_UNIT_GROUPS, sizeof(FIELDS_UNIT_GROUPS)/sizeof(Field)},
};

static const int N_PLUGINS = sizeof(PLUGINS) / sizeof(Plugin);

// ── Live state (mirrored from INI) ──────────────────────────────────
//
// Храним отдельно от Field, потому что Field — const-schema.
// Для каждого плагина и его полей кэшируем текущее значение в живом
// виде (bool/int/float/string), draw() рисует через эти ссылки.

struct LiveField {
    union {
        bool  b;
        int   i;
        float f;
    } v;
    char s[64];  // для STRING_*
};

struct LivePlugin {
    bool      enabled;
    LiveField fields[20];  // достаточно для текущих плагинов
};

static LivePlugin g_state[N_PLUGINS];

static void load_plugin(int idx) {
    const Plugin &p = PLUGINS[idx];
    LivePlugin   &s = g_state[idx];
    s.enabled = ini::get_bool(p.section, "enabled", false);
    for (int i = 0; i < p.field_count; i++) {
        const Field &f = p.fields[i];
        LiveField   &lf = s.fields[i];
        switch (f.kind) {
        case FK_BOOL:
            lf.v.b = ini::get_bool(p.section, f.key, f.bdef);
            break;
        case FK_INT_INPUT:
        case FK_INT_ENUM:
            lf.v.i = ini::get_int(p.section, f.key, f.idef);
            break;
        case FK_FLOAT_INPUT:
            lf.v.f = ini::get_float(p.section, f.key, f.fdef);
            break;
        case FK_STRING_ENUM:
        case FK_STRING_FREE:
            ini::get_string(p.section, f.key, f.sdef ? f.sdef : "",
                             lf.s, sizeof(lf.s));
            break;
        case FK_PEACETIME_SPECIAL: {
            int v = ini::get_int(p.section, f.key, f.idef);
            peacetime_load_from(v);
            break;
        }
        }
    }
}

void init() {
    for (int i = 0; i < N_PLUGINS; i++) load_plugin(i);
}

// ── Draw helpers ─────────────────────────────────────────────────────
static void tooltip_if(const char *t) {
    if (t && *t && ImGui::IsItemHovered()) {
        ImGui::BeginTooltip();
        ImGui::PushTextWrapPos(ImGui::GetFontSize() * 35.0f);
        ImGui::TextUnformatted(t);
        ImGui::PopTextWrapPos();
        ImGui::EndTooltip();
    }
}

// ── Peacetime special handler ────────────────────────────────────────
//
// Combo с lobby-пресетами + чекбокс «Custom value» + numeric input.
// На диск пишется ОДНО поле `peacetime` (int): -1 = не трогать,
// 0 = выкл, N > 0 = N минут (наш обход через прямой gfloat_peacetime
// override; lobby всё равно ограничен enum'ом — direct write обходит).
//
// State (custom_enabled, custom_value) живёт только в GUI-памяти.
// При init() реконструируется из значения `peacetime` в INI:
// если совпало с одним из presets — preset; иначе custom.

static const int   PT_PRESET_VALS[]   = { -1, 0, 10, 20, 30, 45, 60, 90 };
static const char *PT_PRESET_LABELS[] = {
    "(не трогать)", "выкл (0)", "10 минут", "20 минут",
    "30 минут", "45 минут", "60 минут", "90 минут", nullptr
};
static const int   PT_PRESET_COUNT    = (int)(sizeof(PT_PRESET_VALS)/sizeof(int));

static int  g_pt_preset_idx  = 0;
static bool g_pt_custom_on   = false;
static int  g_pt_custom_min  = 25;

static void peacetime_load_from(int v) {
    for (int i = 0; i < PT_PRESET_COUNT; i++) {
        if (PT_PRESET_VALS[i] == v) {
            g_pt_preset_idx = i;
            g_pt_custom_on  = false;
            return;
        }
    }
    g_pt_custom_on   = true;
    g_pt_custom_min  = v;
    g_pt_preset_idx  = 0;
}

static int peacetime_effective_value() {
    return g_pt_custom_on ? g_pt_custom_min : PT_PRESET_VALS[g_pt_preset_idx];
}

static void draw_peacetime(const Plugin &p, const Field &f) {
    bool committed = false;

    // Preset combo
    ImGui::SetNextItemWidth(180);
    ImGui::BeginDisabled(g_pt_custom_on);
    if (ImGui::BeginCombo("##pt_preset", PT_PRESET_LABELS[g_pt_preset_idx])) {
        for (int i = 0; PT_PRESET_LABELS[i]; i++) {
            bool sel = (i == g_pt_preset_idx);
            if (ImGui::Selectable(PT_PRESET_LABELS[i], sel)) {
                g_pt_preset_idx = i;
                committed = true;
            }
            if (sel) ImGui::SetItemDefaultFocus();
        }
        ImGui::EndCombo();
    }
    ImGui::EndDisabled();
    ImGui::SameLine();
    ImGui::TextUnformatted(f.label);
    if (f.tooltip && *f.tooltip && ImGui::IsItemHovered()) {
        ImGui::BeginTooltip();
        ImGui::PushTextWrapPos(ImGui::GetFontSize() * 35.0f);
        ImGui::TextUnformatted(f.tooltip);
        ImGui::PopTextWrapPos();
        ImGui::EndTooltip();
    }

    // Custom row
    ImGui::Indent();
    if (ImGui::Checkbox("Custom value (наш обход)", &g_pt_custom_on)) {
        committed = true;
    }
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip("Прямая запись в gfloat_peacetime — позволяет любое число минут,\n"
                          "минуя lobby-enum (10/20/30/...).");
    ImGui::SameLine();
    ImGui::BeginDisabled(!g_pt_custom_on);
    ImGui::SetNextItemWidth(120);
    if (ImGui::InputInt("##pt_custom_min", &g_pt_custom_min, 1, 5,
                         ImGuiInputTextFlags_EnterReturnsTrue)) {
        committed = true;
    }
    if (ImGui::IsItemDeactivatedAfterEdit()) committed = true;
    if (g_pt_custom_min < 0)    g_pt_custom_min = 0;
    if (g_pt_custom_min > 9999) g_pt_custom_min = 9999;
    ImGui::SameLine();
    ImGui::TextDisabled("мин");
    ImGui::EndDisabled();
    ImGui::Unindent();

    if (committed) {
        ini::set_int(p.section, f.key, peacetime_effective_value());
    }
}

static void draw_field(const Plugin &p, const Field &f, LiveField &lf) {
    ImGui::PushID(f.key);
    bool committed = false;

    switch (f.kind) {
    case FK_BOOL:
        if (ImGui::Checkbox(f.label, &lf.v.b)) committed = true;
        break;
    case FK_INT_INPUT: {
        ImGui::SetNextItemWidth(180);
        // step=1, step_fast=10 (Ctrl-click hold accelerates)
        ImGui::InputInt(f.label, &lf.v.i, 1, 10,
                         ImGuiInputTextFlags_EnterReturnsTrue);
        if (ImGui::IsItemDeactivatedAfterEdit()) committed = true;
        // clamp в bounds после edit'а
        if (lf.v.i < f.imin) lf.v.i = f.imin;
        if (lf.v.i > f.imax) lf.v.i = f.imax;
        break;
    }
    case FK_FLOAT_INPUT: {
        ImGui::SetNextItemWidth(180);
        ImGui::InputFloat(f.label, &lf.v.f, f.fstep, f.fstep * 10.0f, "%.3g",
                           ImGuiInputTextFlags_EnterReturnsTrue);
        if (ImGui::IsItemDeactivatedAfterEdit()) committed = true;
        if (lf.v.f < f.fmin) lf.v.f = f.fmin;
        if (lf.v.f > f.fmax) lf.v.f = f.fmax;
        break;
    }
    case FK_PEACETIME_SPECIAL:
        draw_peacetime(p, f);
        ImGui::PopID();
        return;
    case FK_INT_ENUM: {
        int sel = 0;
        for (int k = 0; f.enum_labels[k]; k++)
            if (f.enum_int_vals[k] == lf.v.i) { sel = k; break; }
        ImGui::SetNextItemWidth(220);
        if (ImGui::BeginCombo(f.label, f.enum_labels[sel])) {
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
    case FK_STRING_ENUM: {
        int sel = 0;
        for (int k = 0; f.enum_labels[k]; k++)
            if (strcmp(f.enum_str_vals[k], lf.s) == 0) { sel = k; break; }
        ImGui::SetNextItemWidth(220);
        if (ImGui::BeginCombo(f.label, f.enum_labels[sel])) {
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
    case FK_STRING_FREE:
        ImGui::SetNextItemWidth(220);
        ImGui::InputText(f.label, lf.s, sizeof(lf.s));
        if (ImGui::IsItemDeactivatedAfterEdit()) committed = true;
        break;
    }
    tooltip_if(f.tooltip);

    if (committed) {
        switch (f.kind) {
        case FK_BOOL:         ini::set_bool  (p.section, f.key, lf.v.b); break;
        case FK_INT_INPUT:
        case FK_INT_ENUM:     ini::set_int   (p.section, f.key, lf.v.i); break;
        case FK_FLOAT_INPUT:   ini::set_float (p.section, f.key, lf.v.f); break;
        case FK_STRING_ENUM:
        case FK_STRING_FREE:  ini::set_string(p.section, f.key, lf.s);   break;
        }
    }

    ImGui::PopID();
}

void draw() {
    ImGui::TextDisabled("Изменения сохраняются в c3patch.ini автоматически.");
    ImGui::TextDisabled("Плагины подхватят их в течение ~1.5 сек (поллинг INI).");
    ImGui::Spacing();
    ImGui::Separator();
    ImGui::Spacing();

    ImGui::BeginChild("##plugins_scroll", ImVec2(0, -ImGui::GetFrameHeightWithSpacing()),
                       false, ImGuiWindowFlags_HorizontalScrollbar);

    for (int i = 0; i < N_PLUGINS; i++) {
        const Plugin &p = PLUGINS[i];
        LivePlugin   &s = g_state[i];

        ImGui::PushID(p.section);
        // Header: checkbox + plugin name
        if (ImGui::Checkbox("##en", &s.enabled)) {
            ini::set_bool(p.section, "enabled", s.enabled);
        }
        ImGui::SameLine();
        bool open = ImGui::CollapsingHeader(p.title,
            ImGuiTreeNodeFlags_DefaultOpen);

        if (open) {
            ImGui::TextDisabled("%s", p.description);
            ImGui::Spacing();

            ImGui::BeginDisabled(!s.enabled);
            ImGui::Indent();
            for (int k = 0; k < p.field_count; k++)
                draw_field(p, p.fields[k], s.fields[k]);
            ImGui::Unindent();
            ImGui::EndDisabled();
            ImGui::Spacing();
        }
        ImGui::PopID();
    }

    ImGui::EndChild();

    // Reload-from-disk кнопка (если юзер правит INI руками снаружи)
    if (ImGui::Button("Перечитать INI с диска")) {
        for (int i = 0; i < N_PLUGINS; i++) load_plugin(i);
    }
    ImGui::SameLine();
    ImGui::TextDisabled("(если редактировал INI снаружи)");
}

}  // namespace tab_plugins
