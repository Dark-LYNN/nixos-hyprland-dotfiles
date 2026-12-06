--------------------------------------------------------------------
-- Hyprland 0.57.2 Lua API definitions for LuaLS (sumneko.lua).
--
-- Generated from the running binary via config introspection:
-- every `hl.*` name below was dumped from `pairs(hl)` inside
-- `Hyprland --verify-config`; argument shapes verified by probing
-- (calls returning a valid HL.Dispatcher / rule handle are OK,
-- nil returns mean the args were not accepted).
--
-- This file is never executed — it lives in workspace.library
-- (see .luarc.json) and only feeds the language server.
--------------------------------------------------------------------

---@meta hyprland-types

-- ───────────────────────── dispatchers ─────────────────────────

---@class HDispatcher
---A descriptor returned by `hl.dsp.*` calls. Feed into `hl.bind()` or
---execute immediately via `hl.dispatch()`.

---@class HdspWindow
---@field close fun(): HDispatcher             close the active window (old: killactive)
---@field kill fun(): HDispatcher
---@field float fun(opts?: HFloatOpts): HDispatcher
---@field fullscreen fun(state?: number): HDispatcher
---@field fullscreen_state fun(...): HDispatcher
---@field pseudo fun(): HDispatcher
---@field move fun(opts: HMoveOpts): HDispatcher
---@field resize fun(opts?: HResizeOpts): HDispatcher  no-arg form = mouse-drag resize (bindm)
---@field center fun(): HDispatcher
---@field pin fun(): HDispatcher
---@field tag fun(...): HDispatcher
---@field clear_tags fun(...): HDispatcher
---@field swap fun(...): HDispatcher
---@field cycle_next fun(...): HDispatcher
---@field signal fun(...): HDispatcher
---@field set_prop fun(opts: table): HDispatcher
---@field bring_to_top fun(...): HDispatcher
---@field alter_zorder fun(...): HDispatcher
---@field deny_from_group fun(...): HDispatcher
---@field toggle_swallow fun(...): HDispatcher
---@field drag fun(): HDispatcher               mouse window-drag (old: movewindow bindm)
---@field resize_unused fun(): HDispatcher

---@class HdspWorkspace
---@field toggle_special fun(name?: string): HDispatcher
---@field move fun(...): HDispatcher
---@field rename fun(...): HDispatcher
---@field change_id fun(...): HDispatcher
---@field swap_monitors fun(...): HDispatcher

---@class HdspGroup
---@field toggle fun(...): HDispatcher
---@field next fun(...): HDispatcher
---@field prev fun(...): HDispatcher
---@field lock fun(...): HDispatcher
---@field lock_active fun(...): HDispatcher
---@field active fun(...): HDispatcher
---@field move_window fun(...): HDispatcher

---@class HdspCursor
---@field move fun(...): HDispatcher
---@field move_to_corner fun(...): HDispatcher

---@class Hdsp
---@field window HdspWindow
---@field workspace HdspWorkspace
---@field group HdspGroup
---@field cursor HdspCursor
---@field exec_cmd fun(command: string): HDispatcher      run a shell command
---@field exec_raw fun(command: string): HDispatcher
---@field focus fun(opts: HFocusOpts): HDispatcher        old: movefocus / workspace
---@field layout fun(message: string): HDispatcher        old: layoutmsg (e.g. "togglesplit")
---@field event fun(...): HDispatcher
---@field dpms fun(...): HDispatcher
---@field exit fun(...): HDispatcher
---@field submap fun(...): HDispatcher
---@field global fun(...): HDispatcher
---@field pass fun(...): HDispatcher
---@field no_op fun(...): HDispatcher
---@field send_shortcut fun(...): HDispatcher
---@field send_key_state fun(...): HDispatcher
---@field release_input_capture fun(...): HDispatcher
---@field reload_config fun(...): HDispatcher           old: hyprctl reload
---@field force_idle fun(...): HDispatcher
---@field force_renderer_reload fun(...): HDispatcher

-- ───────────────────── dispatcher option tables ─────────────────────

---@class HFloatOpts
---@field action? string "toggle"

---@class HMoveOpts
---@field workspace? number|string target workspace (old: movetoworkspace)
---@field x? number pixel delta for moveactive-style moves
---@field y? number pixel delta

---@class HResizeOpts
---`resize({x=60,y=0})` is the old `resizeactive 60 0`.
---Note: `delta`/`size`/`dx`/`dy` keys are NOT accepted (verified).
---@field x? number
---@field y? number

---@class HFocusOpts
---`focus({direction="l"})` = old movefocus; `focus({workspace=N})` = old workspace N.
---@field direction? string "l"|"r"|"u"|"d"
---@field workspace? number|string number, "e+1", "m+1", "special:name" ...

-- ───────────────────────── handles ─────────────────────────

---@class HKeybind
---@field set_enabled fun(self: HKeybind, enabled: boolean)

---@class HWindowRule
---@field set_enabled fun(self: HWindowRule, enabled: boolean)

---@class HLayerRule
---@field set_enabled fun(self: HLayerRule, enabled: boolean)

---@class HWorkspaceRule
---@field set_enabled fun(self: HWorkspaceRule, enabled: boolean)

---@class HEventSubscription
---@field set_enabled fun(self: HEventSubscription, enabled: boolean)

-- ───────────────────── rule option tables ─────────────────────

---@class HMonitorOpts
---@field output string monitor name, e.g. "HDMI-A-1"
---@field mode string e.g. "1920x1080@75" or "preferred"
---@field position string e.g. "0x0" or "auto"
---@field scale number|string

---@class HWorkspaceRuleOpts
---@field workspace number|string
---@field monitor string binds the workspace to a monitor
---@field default boolean open on the assigned monitor by default
---@field gaps_in? number
---@field gaps_out? number

---@class HWindowMatch
---@field class? string regex, e.g. "^discord$"
---@field title? string regex
---@field initialClass? string
---@field initialTitle? string
---@field xwayland? boolean
---@field float? boolean     matches floating state (usable as a condition)
---@field fullscreen? boolean
---@field pin? boolean
---@field workspace? string|number

---@class HWindowRuleOpts
---@field name string unique rule name (required)
---@field match HWindowMatch
---@field float? boolean
---@field tile? boolean
---@field fullscreen? boolean
---@field opacity? number
---@field animation? string "popin", "none", ...
---@field no_blur? boolean
---@field border_size? number
---@field no_initial_focus? boolean
---@field no_focus? boolean
---@field stay_focused? boolean
---@field suppress_event? string e.g. "maximize"
---@field size? string "Wx H" as "438 504"
---@field move? string "X Y" as "1350 0" or "20 monitor_h-120"
---@field center? boolean
---@field workspace? number|string

---@class HLayerMatch
---@field namespace string regex, e.g. "waybar"

---@class HLayerRuleOpts
---@field name string unique rule name (required)
---@field match HLayerMatch
---@field blur? number|boolean
---@field no_anim? boolean

---@class HGestureOpts
---@field fingers number
---@field direction string "horizontal"|"vertical"
---@field action string "workspace"|"scroll"...

-- ───────────────────── animation / curve tables ─────────────────────

---@class HBezierCurveDef
---@field type string "bezier"
---@field points { [1]: number, [2]: number }[] two control points

---@class HSpringCurveDef
---@field type string "spring"
---@field mass number
---@field stiffness number
---@field damping number

---@class HAnimationOpts
---@field leaf string "global","border","windows","windowsIn","windowsOut","windowsMove","fade","fadeIn","fadeOut","layers","layersIn","layersOut","fadeLayersIn","fadeLayersOut","workspaces","workspacesIn","workspacesOut","zoomFactor"
---@field enabled boolean
---@field speed number
---@field bezier? string curve name
---@field spring? string curve name
---@field style? string "slide","popin 87%","fade",...

-- ───────────────────── bind flags ─────────────────────

---@class HBindFlags
---@field mouse? boolean      for bindm-style binds (mouse:272 etc.)
---@field locked? boolean    bindl: works when locked (e.g. session lock)
---@field repeating? boolean binde: repeats while held
---@field release? boolean    bindr: fire on release
---@field nonconsumed? boolean bindn

-- ───────────────────── config sections ─────────────────────

---@class HGeneralSection
---@field layout? string "dwindle"|"master"|"scrolling"
---@field gaps_in? number
---@field gaps_out? number
---@field gaps_workspaces? number|boolean
---@field border_size? number
---@field col? table active_border / inactive_border (strings or gradient tables)
---@field resize_on_border? boolean
---@field allow_tearing? boolean
---@field sensitivity? number

---@class HDecorationSection
---@field rounding? number
---@field rounding_power? number
---@field active_opacity? number
---@field inactive_opacity? number
---@field shadow? table
---@field blur? table

---@class HDwindleSection
---@field preserve_split? boolean
---@field force_split? number

---@class HMasterSection
---@field new_status? string
---@field new_on_top? boolean

---@class HInputSection
---@field kb_layout? string
---@field kb_variant? string
---@field kb_model? string
---@field kb_options? string
---@field kb_rules? string
---@field follow_mouse? number
---@field sensitivity? number
---@field touchpad? table

---@class HMiscSection
---@field disable_hyprland_logo? boolean
---@field disable_splash_rendering? boolean
---@field mouse_move_enables_dpms? boolean
---@field mouse_move_focuses_monitor? boolean
---@field animate_manual_resizes? boolean
---@field vrr? number
---@field enable_swallow? boolean
---@field force_default_wallpaper? number
---@field layers? table

---@class HConfigSections
---Sections mirror the old .conf `section { ... }` blocks.
---@field general? HGeneralSection
---@field decoration? HDecorationSection
---@field animations? table
---@field dwindle? HDwindleSection
---@field master? HMasterSection
---@field scrolling? table
---@field input? HInputSection
---@field misc? HMiscSection
---@field xwayland? table
---@field layers? table
---@field ecosystem? table

-- ───────────────────────── the global ─────────────────────────

---@class Hyprland
---Global table injected by Hyprland's embedded Lua interpreter.
---It only exists while Hyprland evaluates your config — which is why
---a standalone Lua language server cannot see it without this file.
---@field version fun(): string
---@field monitor fun(opts: HMonitorOpts)
---@field workspace_rule fun(opts: HWorkspaceRuleOpts): HWorkspaceRule
---@field window_rule fun(opts: HWindowRuleOpts): HWindowRule
---@field layer_rule fun(opts: HLayerRuleOpts): HLayerRule
---@field bind fun(key: string, dispatcher: HDispatcher, flags?: HBindFlags): HKeybind
---@field unbind fun(key: string)
---@field gesture fun(opts: HGestureOpts)
---@field device fun(opts: table)
---@field env fun(name: string, value: string)
---@field config fun(sections: HConfigSections)
---@field curve fun(name: string, def: HBezierCurveDef|HSpringCurveDef)
---@field animation fun(opts: HAnimationOpts)
---@field on fun(event: string, callback: fun()): HEventSubscription
---@field exec_cmd fun(command: string)
---@field dispatch fun(dispatcher: HDispatcher)
---@field define_submap fun(name: string)
---@field submap fun(...)
---@field permission fun(path: string, permission: string, mode: string)
---@field notification table
---@field timer fun(...)
---@field plugin table
---@field layout table
---@field get_monitors fun(): table
---@field get_monitor fun(name: string): table
---@field get_monitor_at fun(...): table
---@field get_monitor_at_cursor fun(): table
---@field get_active_monitor fun(): table
---@field get_workspaces fun(): table
---@field get_workspace fun(...): table
---@field get_active_workspace fun(): table
---@field get_active_special_workspace fun(): table
---@field get_workspace_windows fun(...): table
---@field get_windows fun(): table
---@field get_window fun(...): table
---@field get_active_window fun(): table
---@field get_last_window fun(): table
---@field get_last_workspace fun(): table
---@field get_urgent_window fun(): table
---@field get_layers fun(): table
---@field get_devices fun(): table
---@field get_config fun(): table
---@field get_cursor_pos fun(): number, number
---@field get_current_submap fun(): string
---@field get_loaded_plugins fun(): table
---@field is_key_down fun(...): boolean
---@field clear_crashed_lockscreen fun(...)
---@field exec_scheduled_prop_refresh_immediately fun(...)
---@field dsp Hdsp

---@type Hyprland
hl = {}
