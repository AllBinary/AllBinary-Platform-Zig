// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const KeyEvent = @import("java/awt/event/KeyEvent.zig").KeyEvent;
const JsType = @import("jsinterop/annotations/JsType.zig").JsType;

pub const ABKeyEventWrapper = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.ABKeyEventWrapper";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    VK_ENTER: i32 = 0,
    VK_BACK_SPACE: i32 = 0,
    VK_TAB: i32 = 0,
    VK_CANCEL: i32 = 0,
    VK_CLEAR: i32 = 0,
    VK_SHIFT: i32 = 0,
    VK_CONTROL: i32 = 0,
    VK_ALT: i32 = 0,
    VK_PAUSE: i32 = 0,
    VK_CAPS_LOCK: i32 = 0,
    VK_ESCAPE: i32 = 0,
    VK_SPACE: i32 = 0,
    VK_PAGE_UP: i32 = 0,
    VK_PAGE_DOWN: i32 = 0,
    VK_END: i32 = 0,
    VK_HOME: i32 = 0,
    VK_LEFT: i32 = 0,
    VK_UP: i32 = 0,
    VK_RIGHT: i32 = 0,
    VK_DOWN: i32 = 0,
    VK_COMMA: i32 = 0,
    VK_MINUS: i32 = 0,
    VK_PERIOD: i32 = 0,
    VK_SLASH: i32 = 0,
    VK_0: i32 = 0,
    VK_1: i32 = 0,
    VK_2: i32 = 0,
    VK_3: i32 = 0,
    VK_4: i32 = 0,
    VK_5: i32 = 0,
    VK_6: i32 = 0,
    VK_7: i32 = 0,
    VK_8: i32 = 0,
    VK_9: i32 = 0,
    VK_SEMICOLON: i32 = 0,
    VK_EQUALS: i32 = 0,
    VK_A: i32 = 0,
    VK_B: i32 = 0,
    VK_C: i32 = 0,
    VK_D: i32 = 0,
    VK_E: i32 = 0,
    VK_F: i32 = 0,
    VK_G: i32 = 0,
    VK_H: i32 = 0,
    VK_I: i32 = 0,
    VK_J: i32 = 0,
    VK_K: i32 = 0,
    VK_L: i32 = 0,
    VK_M: i32 = 0,
    VK_N: i32 = 0,
    VK_O: i32 = 0,
    VK_P: i32 = 0,
    VK_Q: i32 = 0,
    VK_R: i32 = 0,
    VK_S: i32 = 0,
    VK_T: i32 = 0,
    VK_U: i32 = 0,
    VK_V: i32 = 0,
    VK_W: i32 = 0,
    VK_X: i32 = 0,
    VK_Y: i32 = 0,
    VK_Z: i32 = 0,
    VK_OPEN_BRACKET: i32 = 0,
    VK_BACK_SLASH: i32 = 0,
    VK_CLOSE_BRACKET: i32 = 0,
    VK_NUMPAD0: i32 = 0,
    VK_NUMPAD1: i32 = 0,
    VK_NUMPAD2: i32 = 0,
    VK_NUMPAD3: i32 = 0,
    VK_NUMPAD4: i32 = 0,
    VK_NUMPAD5: i32 = 0,
    VK_NUMPAD6: i32 = 0,
    VK_NUMPAD7: i32 = 0,
    VK_NUMPAD8: i32 = 0,
    VK_NUMPAD9: i32 = 0,
    VK_MULTIPLY: i32 = 0,
    VK_ADD: i32 = 0,
    VK_SEPARATER: i32 = 0,
    VK_SEPARATOR: i32 = 0,
    VK_SUBTRACT: i32 = 0,
    VK_DECIMAL: i32 = 0,
    VK_DIVIDE: i32 = 0,
    VK_DELETE: i32 = 0,
    VK_NUM_LOCK: i32 = 0,
    VK_SCROLL_LOCK: i32 = 0,
    VK_F1: i32 = 0,
    VK_F2: i32 = 0,
    VK_F3: i32 = 0,
    VK_F4: i32 = 0,
    VK_F5: i32 = 0,
    VK_F6: i32 = 0,
    VK_F7: i32 = 0,
    VK_F8: i32 = 0,
    VK_F9: i32 = 0,
    VK_F10: i32 = 0,
    VK_F11: i32 = 0,
    VK_F12: i32 = 0,
    VK_F13: i32 = 0,
    VK_F14: i32 = 0,
    VK_F15: i32 = 0,
    VK_F16: i32 = 0,
    VK_F17: i32 = 0,
    VK_F18: i32 = 0,
    VK_F19: i32 = 0,
    VK_F20: i32 = 0,
    VK_F21: i32 = 0,
    VK_F22: i32 = 0,
    VK_F23: i32 = 0,
    VK_F24: i32 = 0,
    VK_PRINTSCREEN: i32 = 0,
    VK_INSERT: i32 = 0,
    VK_HELP: i32 = 0,
    VK_META: i32 = 0,
    VK_BACK_QUOTE: i32 = 0,
    VK_QUOTE: i32 = 0,
    VK_KP_UP: i32 = 0,
    VK_KP_DOWN: i32 = 0,
    VK_KP_LEFT: i32 = 0,
    VK_KP_RIGHT: i32 = 0,
    VK_DEAD_GRAVE: i32 = 0,
    VK_DEAD_ACUTE: i32 = 0,
    VK_DEAD_CIRCUMFLEX: i32 = 0,
    VK_DEAD_TILDE: i32 = 0,
    VK_DEAD_MACRON: i32 = 0,
    VK_DEAD_BREVE: i32 = 0,
    VK_DEAD_ABOVEDOT: i32 = 0,
    VK_DEAD_DIAERESIS: i32 = 0,
    VK_DEAD_ABOVERING: i32 = 0,
    VK_DEAD_DOUBLEACUTE: i32 = 0,
    VK_DEAD_CARON: i32 = 0,
    VK_DEAD_CEDILLA: i32 = 0,
    VK_DEAD_OGONEK: i32 = 0,
    VK_DEAD_IOTA: i32 = 0,
    VK_DEAD_VOICED_SOUND: i32 = 0,
    VK_DEAD_SEMIVOICED_SOUND: i32 = 0,
    VK_AMPERSAND: i32 = 0,
    VK_ASTERISK: i32 = 0,
    VK_QUOTEDBL: i32 = 0,
    VK_LESS: i32 = 0,
    VK_GREATER: i32 = 0,
    VK_BRACELEFT: i32 = 0,
    VK_BRACERIGHT: i32 = 0,
    VK_AT: i32 = 0,
    VK_COLON: i32 = 0,
    VK_CIRCUMFLEX: i32 = 0,
    VK_DOLLAR: i32 = 0,
    VK_EURO_SIGN: i32 = 0,
    VK_EXCLAMATION_MARK: i32 = 0,
    VK_INVERTED_EXCLAMATION_MARK: i32 = 0,
    VK_LEFT_PARENTHESIS: i32 = 0,
    VK_NUMBER_SIGN: i32 = 0,
    VK_PLUS: i32 = 0,
    VK_RIGHT_PARENTHESIS: i32 = 0,
    VK_UNDERSCORE: i32 = 0,
    VK_WINDOWS: i32 = 0,
    VK_CONTEXT_MENU: i32 = 0,
    VK_FINAL: i32 = 0,
    VK_CONVERT: i32 = 0,
    VK_NONCONVERT: i32 = 0,
    VK_ACCEPT: i32 = 0,
    VK_MODECHANGE: i32 = 0,
    VK_KANA: i32 = 0,
    VK_KANJI: i32 = 0,
    VK_ALPHANUMERIC: i32 = 0,
    VK_KATAKANA: i32 = 0,
    VK_HIRAGANA: i32 = 0,
    VK_FULL_WIDTH: i32 = 0,
    VK_HALF_WIDTH: i32 = 0,
    VK_ROMAN_CHARACTERS: i32 = 0,
    VK_ALL_CANDIDATES: i32 = 0,
    VK_PREVIOUS_CANDIDATE: i32 = 0,
    VK_CODE_INPUT: i32 = 0,
    VK_JAPANESE_KATAKANA: i32 = 0,
    VK_JAPANESE_HIRAGANA: i32 = 0,
    VK_JAPANESE_ROMAN: i32 = 0,
    VK_KANA_LOCK: i32 = 0,
    VK_INPUT_METHOD_ON_OFF: i32 = 0,
    VK_CUT: i32 = 0,
    VK_COPY: i32 = 0,
    VK_PASTE: i32 = 0,
    VK_UNDO: i32 = 0,
    VK_AGAIN: i32 = 0,
    VK_FIND: i32 = 0,
    VK_PROPS: i32 = 0,
    VK_STOP: i32 = 0,
    VK_COMPOSE: i32 = 0,
    VK_ALT_GRAPH: i32 = 0,
    VK_BEGIN: i32 = 0,
    VK_UNDEFINED: i32 = 0,
    var instance: ?*ABKeyEventWrapper = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ABKeyEventWrapper.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.VK_ENTER = (jclinit_N65759: { Inheritance.clinit(KeyEvent); break :jclinit_N65759 Inheritance.Declaring(KeyEvent, "VK_ENTER").VK_ENTER; });
        this.VK_BACK_SPACE = (jclinit_N65805: { Inheritance.clinit(KeyEvent); break :jclinit_N65805 Inheritance.Declaring(KeyEvent, "VK_BACK_SPACE").VK_BACK_SPACE; });
        this.VK_TAB = (jclinit_N65851: { Inheritance.clinit(KeyEvent); break :jclinit_N65851 Inheritance.Declaring(KeyEvent, "VK_TAB").VK_TAB; });
        this.VK_CANCEL = (jclinit_N65897: { Inheritance.clinit(KeyEvent); break :jclinit_N65897 Inheritance.Declaring(KeyEvent, "VK_CANCEL").VK_CANCEL; });
        this.VK_CLEAR = (jclinit_N65943: { Inheritance.clinit(KeyEvent); break :jclinit_N65943 Inheritance.Declaring(KeyEvent, "VK_CLEAR").VK_CLEAR; });
        this.VK_SHIFT = (jclinit_N65989: { Inheritance.clinit(KeyEvent); break :jclinit_N65989 Inheritance.Declaring(KeyEvent, "VK_SHIFT").VK_SHIFT; });
        this.VK_CONTROL = (jclinit_N66035: { Inheritance.clinit(KeyEvent); break :jclinit_N66035 Inheritance.Declaring(KeyEvent, "VK_CONTROL").VK_CONTROL; });
        this.VK_ALT = (jclinit_N66081: { Inheritance.clinit(KeyEvent); break :jclinit_N66081 Inheritance.Declaring(KeyEvent, "VK_ALT").VK_ALT; });
        this.VK_PAUSE = (jclinit_N66127: { Inheritance.clinit(KeyEvent); break :jclinit_N66127 Inheritance.Declaring(KeyEvent, "VK_PAUSE").VK_PAUSE; });
        this.VK_CAPS_LOCK = (jclinit_N66173: { Inheritance.clinit(KeyEvent); break :jclinit_N66173 Inheritance.Declaring(KeyEvent, "VK_CAPS_LOCK").VK_CAPS_LOCK; });
        this.VK_ESCAPE = (jclinit_N66219: { Inheritance.clinit(KeyEvent); break :jclinit_N66219 Inheritance.Declaring(KeyEvent, "VK_ESCAPE").VK_ESCAPE; });
        this.VK_SPACE = (jclinit_N66265: { Inheritance.clinit(KeyEvent); break :jclinit_N66265 Inheritance.Declaring(KeyEvent, "VK_SPACE").VK_SPACE; });
        this.VK_PAGE_UP = (jclinit_N66311: { Inheritance.clinit(KeyEvent); break :jclinit_N66311 Inheritance.Declaring(KeyEvent, "VK_PAGE_UP").VK_PAGE_UP; });
        this.VK_PAGE_DOWN = (jclinit_N66357: { Inheritance.clinit(KeyEvent); break :jclinit_N66357 Inheritance.Declaring(KeyEvent, "VK_PAGE_DOWN").VK_PAGE_DOWN; });
        this.VK_END = (jclinit_N66403: { Inheritance.clinit(KeyEvent); break :jclinit_N66403 Inheritance.Declaring(KeyEvent, "VK_END").VK_END; });
        this.VK_HOME = (jclinit_N66449: { Inheritance.clinit(KeyEvent); break :jclinit_N66449 Inheritance.Declaring(KeyEvent, "VK_HOME").VK_HOME; });
        this.VK_LEFT = (jclinit_N66495: { Inheritance.clinit(KeyEvent); break :jclinit_N66495 Inheritance.Declaring(KeyEvent, "VK_LEFT").VK_LEFT; });
        this.VK_UP = (jclinit_N66541: { Inheritance.clinit(KeyEvent); break :jclinit_N66541 Inheritance.Declaring(KeyEvent, "VK_UP").VK_UP; });
        this.VK_RIGHT = (jclinit_N66587: { Inheritance.clinit(KeyEvent); break :jclinit_N66587 Inheritance.Declaring(KeyEvent, "VK_RIGHT").VK_RIGHT; });
        this.VK_DOWN = (jclinit_N66633: { Inheritance.clinit(KeyEvent); break :jclinit_N66633 Inheritance.Declaring(KeyEvent, "VK_DOWN").VK_DOWN; });
        this.VK_COMMA = (jclinit_N66679: { Inheritance.clinit(KeyEvent); break :jclinit_N66679 Inheritance.Declaring(KeyEvent, "VK_COMMA").VK_COMMA; });
        this.VK_MINUS = (jclinit_N66725: { Inheritance.clinit(KeyEvent); break :jclinit_N66725 Inheritance.Declaring(KeyEvent, "VK_MINUS").VK_MINUS; });
        this.VK_PERIOD = (jclinit_N66771: { Inheritance.clinit(KeyEvent); break :jclinit_N66771 Inheritance.Declaring(KeyEvent, "VK_PERIOD").VK_PERIOD; });
        this.VK_SLASH = (jclinit_N66817: { Inheritance.clinit(KeyEvent); break :jclinit_N66817 Inheritance.Declaring(KeyEvent, "VK_SLASH").VK_SLASH; });
        this.VK_0 = (jclinit_N66863: { Inheritance.clinit(KeyEvent); break :jclinit_N66863 Inheritance.Declaring(KeyEvent, "VK_0").VK_0; });
        this.VK_1 = (jclinit_N66909: { Inheritance.clinit(KeyEvent); break :jclinit_N66909 Inheritance.Declaring(KeyEvent, "VK_1").VK_1; });
        this.VK_2 = (jclinit_N66955: { Inheritance.clinit(KeyEvent); break :jclinit_N66955 Inheritance.Declaring(KeyEvent, "VK_2").VK_2; });
        this.VK_3 = (jclinit_N67001: { Inheritance.clinit(KeyEvent); break :jclinit_N67001 Inheritance.Declaring(KeyEvent, "VK_3").VK_3; });
        this.VK_4 = (jclinit_N67047: { Inheritance.clinit(KeyEvent); break :jclinit_N67047 Inheritance.Declaring(KeyEvent, "VK_4").VK_4; });
        this.VK_5 = (jclinit_N67093: { Inheritance.clinit(KeyEvent); break :jclinit_N67093 Inheritance.Declaring(KeyEvent, "VK_5").VK_5; });
        this.VK_6 = (jclinit_N67139: { Inheritance.clinit(KeyEvent); break :jclinit_N67139 Inheritance.Declaring(KeyEvent, "VK_6").VK_6; });
        this.VK_7 = (jclinit_N67185: { Inheritance.clinit(KeyEvent); break :jclinit_N67185 Inheritance.Declaring(KeyEvent, "VK_7").VK_7; });
        this.VK_8 = (jclinit_N67231: { Inheritance.clinit(KeyEvent); break :jclinit_N67231 Inheritance.Declaring(KeyEvent, "VK_8").VK_8; });
        this.VK_9 = (jclinit_N67277: { Inheritance.clinit(KeyEvent); break :jclinit_N67277 Inheritance.Declaring(KeyEvent, "VK_9").VK_9; });
        this.VK_SEMICOLON = (jclinit_N67323: { Inheritance.clinit(KeyEvent); break :jclinit_N67323 Inheritance.Declaring(KeyEvent, "VK_SEMICOLON").VK_SEMICOLON; });
        this.VK_EQUALS = (jclinit_N67369: { Inheritance.clinit(KeyEvent); break :jclinit_N67369 Inheritance.Declaring(KeyEvent, "VK_EQUALS").VK_EQUALS; });
        this.VK_A = (jclinit_N67415: { Inheritance.clinit(KeyEvent); break :jclinit_N67415 Inheritance.Declaring(KeyEvent, "VK_A").VK_A; });
        this.VK_B = (jclinit_N67461: { Inheritance.clinit(KeyEvent); break :jclinit_N67461 Inheritance.Declaring(KeyEvent, "VK_B").VK_B; });
        this.VK_C = (jclinit_N67507: { Inheritance.clinit(KeyEvent); break :jclinit_N67507 Inheritance.Declaring(KeyEvent, "VK_C").VK_C; });
        this.VK_D = (jclinit_N67553: { Inheritance.clinit(KeyEvent); break :jclinit_N67553 Inheritance.Declaring(KeyEvent, "VK_D").VK_D; });
        this.VK_E = (jclinit_N67599: { Inheritance.clinit(KeyEvent); break :jclinit_N67599 Inheritance.Declaring(KeyEvent, "VK_E").VK_E; });
        this.VK_F = (jclinit_N67645: { Inheritance.clinit(KeyEvent); break :jclinit_N67645 Inheritance.Declaring(KeyEvent, "VK_F").VK_F; });
        this.VK_G = (jclinit_N67691: { Inheritance.clinit(KeyEvent); break :jclinit_N67691 Inheritance.Declaring(KeyEvent, "VK_G").VK_G; });
        this.VK_H = (jclinit_N67737: { Inheritance.clinit(KeyEvent); break :jclinit_N67737 Inheritance.Declaring(KeyEvent, "VK_H").VK_H; });
        this.VK_I = (jclinit_N67783: { Inheritance.clinit(KeyEvent); break :jclinit_N67783 Inheritance.Declaring(KeyEvent, "VK_I").VK_I; });
        this.VK_J = (jclinit_N67829: { Inheritance.clinit(KeyEvent); break :jclinit_N67829 Inheritance.Declaring(KeyEvent, "VK_J").VK_J; });
        this.VK_K = (jclinit_N67875: { Inheritance.clinit(KeyEvent); break :jclinit_N67875 Inheritance.Declaring(KeyEvent, "VK_K").VK_K; });
        this.VK_L = (jclinit_N67921: { Inheritance.clinit(KeyEvent); break :jclinit_N67921 Inheritance.Declaring(KeyEvent, "VK_L").VK_L; });
        this.VK_M = (jclinit_N67967: { Inheritance.clinit(KeyEvent); break :jclinit_N67967 Inheritance.Declaring(KeyEvent, "VK_M").VK_M; });
        this.VK_N = (jclinit_N68013: { Inheritance.clinit(KeyEvent); break :jclinit_N68013 Inheritance.Declaring(KeyEvent, "VK_N").VK_N; });
        this.VK_O = (jclinit_N68059: { Inheritance.clinit(KeyEvent); break :jclinit_N68059 Inheritance.Declaring(KeyEvent, "VK_O").VK_O; });
        this.VK_P = (jclinit_N68105: { Inheritance.clinit(KeyEvent); break :jclinit_N68105 Inheritance.Declaring(KeyEvent, "VK_P").VK_P; });
        this.VK_Q = (jclinit_N68151: { Inheritance.clinit(KeyEvent); break :jclinit_N68151 Inheritance.Declaring(KeyEvent, "VK_Q").VK_Q; });
        this.VK_R = (jclinit_N68197: { Inheritance.clinit(KeyEvent); break :jclinit_N68197 Inheritance.Declaring(KeyEvent, "VK_R").VK_R; });
        this.VK_S = (jclinit_N68243: { Inheritance.clinit(KeyEvent); break :jclinit_N68243 Inheritance.Declaring(KeyEvent, "VK_S").VK_S; });
        this.VK_T = (jclinit_N68289: { Inheritance.clinit(KeyEvent); break :jclinit_N68289 Inheritance.Declaring(KeyEvent, "VK_T").VK_T; });
        this.VK_U = (jclinit_N68335: { Inheritance.clinit(KeyEvent); break :jclinit_N68335 Inheritance.Declaring(KeyEvent, "VK_U").VK_U; });
        this.VK_V = (jclinit_N68381: { Inheritance.clinit(KeyEvent); break :jclinit_N68381 Inheritance.Declaring(KeyEvent, "VK_V").VK_V; });
        this.VK_W = (jclinit_N68427: { Inheritance.clinit(KeyEvent); break :jclinit_N68427 Inheritance.Declaring(KeyEvent, "VK_W").VK_W; });
        this.VK_X = (jclinit_N68473: { Inheritance.clinit(KeyEvent); break :jclinit_N68473 Inheritance.Declaring(KeyEvent, "VK_X").VK_X; });
        this.VK_Y = (jclinit_N68519: { Inheritance.clinit(KeyEvent); break :jclinit_N68519 Inheritance.Declaring(KeyEvent, "VK_Y").VK_Y; });
        this.VK_Z = (jclinit_N68565: { Inheritance.clinit(KeyEvent); break :jclinit_N68565 Inheritance.Declaring(KeyEvent, "VK_Z").VK_Z; });
        this.VK_OPEN_BRACKET = (jclinit_N68611: { Inheritance.clinit(KeyEvent); break :jclinit_N68611 Inheritance.Declaring(KeyEvent, "VK_OPEN_BRACKET").VK_OPEN_BRACKET; });
        this.VK_BACK_SLASH = (jclinit_N68657: { Inheritance.clinit(KeyEvent); break :jclinit_N68657 Inheritance.Declaring(KeyEvent, "VK_BACK_SLASH").VK_BACK_SLASH; });
        this.VK_CLOSE_BRACKET = (jclinit_N68703: { Inheritance.clinit(KeyEvent); break :jclinit_N68703 Inheritance.Declaring(KeyEvent, "VK_CLOSE_BRACKET").VK_CLOSE_BRACKET; });
        this.VK_NUMPAD0 = (jclinit_N68749: { Inheritance.clinit(KeyEvent); break :jclinit_N68749 Inheritance.Declaring(KeyEvent, "VK_NUMPAD0").VK_NUMPAD0; });
        this.VK_NUMPAD1 = (jclinit_N68795: { Inheritance.clinit(KeyEvent); break :jclinit_N68795 Inheritance.Declaring(KeyEvent, "VK_NUMPAD1").VK_NUMPAD1; });
        this.VK_NUMPAD2 = (jclinit_N68841: { Inheritance.clinit(KeyEvent); break :jclinit_N68841 Inheritance.Declaring(KeyEvent, "VK_NUMPAD2").VK_NUMPAD2; });
        this.VK_NUMPAD3 = (jclinit_N68887: { Inheritance.clinit(KeyEvent); break :jclinit_N68887 Inheritance.Declaring(KeyEvent, "VK_NUMPAD3").VK_NUMPAD3; });
        this.VK_NUMPAD4 = (jclinit_N68933: { Inheritance.clinit(KeyEvent); break :jclinit_N68933 Inheritance.Declaring(KeyEvent, "VK_NUMPAD4").VK_NUMPAD4; });
        this.VK_NUMPAD5 = (jclinit_N68979: { Inheritance.clinit(KeyEvent); break :jclinit_N68979 Inheritance.Declaring(KeyEvent, "VK_NUMPAD5").VK_NUMPAD5; });
        this.VK_NUMPAD6 = (jclinit_N69025: { Inheritance.clinit(KeyEvent); break :jclinit_N69025 Inheritance.Declaring(KeyEvent, "VK_NUMPAD6").VK_NUMPAD6; });
        this.VK_NUMPAD7 = (jclinit_N69071: { Inheritance.clinit(KeyEvent); break :jclinit_N69071 Inheritance.Declaring(KeyEvent, "VK_NUMPAD7").VK_NUMPAD7; });
        this.VK_NUMPAD8 = (jclinit_N69117: { Inheritance.clinit(KeyEvent); break :jclinit_N69117 Inheritance.Declaring(KeyEvent, "VK_NUMPAD8").VK_NUMPAD8; });
        this.VK_NUMPAD9 = (jclinit_N69163: { Inheritance.clinit(KeyEvent); break :jclinit_N69163 Inheritance.Declaring(KeyEvent, "VK_NUMPAD9").VK_NUMPAD9; });
        this.VK_MULTIPLY = (jclinit_N69209: { Inheritance.clinit(KeyEvent); break :jclinit_N69209 Inheritance.Declaring(KeyEvent, "VK_MULTIPLY").VK_MULTIPLY; });
        this.VK_ADD = (jclinit_N69255: { Inheritance.clinit(KeyEvent); break :jclinit_N69255 Inheritance.Declaring(KeyEvent, "VK_ADD").VK_ADD; });
        this.VK_SEPARATER = (jclinit_N69301: { Inheritance.clinit(KeyEvent); break :jclinit_N69301 Inheritance.Declaring(KeyEvent, "VK_SEPARATER").VK_SEPARATER; });
        this.VK_SEPARATOR = (jclinit_N69347: { Inheritance.clinit(KeyEvent); break :jclinit_N69347 Inheritance.Declaring(KeyEvent, "VK_SEPARATOR").VK_SEPARATOR; });
        this.VK_SUBTRACT = (jclinit_N69393: { Inheritance.clinit(KeyEvent); break :jclinit_N69393 Inheritance.Declaring(KeyEvent, "VK_SUBTRACT").VK_SUBTRACT; });
        this.VK_DECIMAL = (jclinit_N69439: { Inheritance.clinit(KeyEvent); break :jclinit_N69439 Inheritance.Declaring(KeyEvent, "VK_DECIMAL").VK_DECIMAL; });
        this.VK_DIVIDE = (jclinit_N69485: { Inheritance.clinit(KeyEvent); break :jclinit_N69485 Inheritance.Declaring(KeyEvent, "VK_DIVIDE").VK_DIVIDE; });
        this.VK_DELETE = (jclinit_N69531: { Inheritance.clinit(KeyEvent); break :jclinit_N69531 Inheritance.Declaring(KeyEvent, "VK_DELETE").VK_DELETE; });
        this.VK_NUM_LOCK = (jclinit_N69577: { Inheritance.clinit(KeyEvent); break :jclinit_N69577 Inheritance.Declaring(KeyEvent, "VK_NUM_LOCK").VK_NUM_LOCK; });
        this.VK_SCROLL_LOCK = (jclinit_N69623: { Inheritance.clinit(KeyEvent); break :jclinit_N69623 Inheritance.Declaring(KeyEvent, "VK_SCROLL_LOCK").VK_SCROLL_LOCK; });
        this.VK_F1 = (jclinit_N69669: { Inheritance.clinit(KeyEvent); break :jclinit_N69669 Inheritance.Declaring(KeyEvent, "VK_F1").VK_F1; });
        this.VK_F2 = (jclinit_N69715: { Inheritance.clinit(KeyEvent); break :jclinit_N69715 Inheritance.Declaring(KeyEvent, "VK_F2").VK_F2; });
        this.VK_F3 = (jclinit_N69761: { Inheritance.clinit(KeyEvent); break :jclinit_N69761 Inheritance.Declaring(KeyEvent, "VK_F3").VK_F3; });
        this.VK_F4 = (jclinit_N69807: { Inheritance.clinit(KeyEvent); break :jclinit_N69807 Inheritance.Declaring(KeyEvent, "VK_F4").VK_F4; });
        this.VK_F5 = (jclinit_N69853: { Inheritance.clinit(KeyEvent); break :jclinit_N69853 Inheritance.Declaring(KeyEvent, "VK_F5").VK_F5; });
        this.VK_F6 = (jclinit_N69899: { Inheritance.clinit(KeyEvent); break :jclinit_N69899 Inheritance.Declaring(KeyEvent, "VK_F6").VK_F6; });
        this.VK_F7 = (jclinit_N69945: { Inheritance.clinit(KeyEvent); break :jclinit_N69945 Inheritance.Declaring(KeyEvent, "VK_F7").VK_F7; });
        this.VK_F8 = (jclinit_N69991: { Inheritance.clinit(KeyEvent); break :jclinit_N69991 Inheritance.Declaring(KeyEvent, "VK_F8").VK_F8; });
        this.VK_F9 = (jclinit_N70037: { Inheritance.clinit(KeyEvent); break :jclinit_N70037 Inheritance.Declaring(KeyEvent, "VK_F9").VK_F9; });
        this.VK_F10 = (jclinit_N70083: { Inheritance.clinit(KeyEvent); break :jclinit_N70083 Inheritance.Declaring(KeyEvent, "VK_F10").VK_F10; });
        this.VK_F11 = (jclinit_N70129: { Inheritance.clinit(KeyEvent); break :jclinit_N70129 Inheritance.Declaring(KeyEvent, "VK_F11").VK_F11; });
        this.VK_F12 = (jclinit_N70175: { Inheritance.clinit(KeyEvent); break :jclinit_N70175 Inheritance.Declaring(KeyEvent, "VK_F12").VK_F12; });
        this.VK_F13 = (jclinit_N70221: { Inheritance.clinit(KeyEvent); break :jclinit_N70221 Inheritance.Declaring(KeyEvent, "VK_F13").VK_F13; });
        this.VK_F14 = (jclinit_N70267: { Inheritance.clinit(KeyEvent); break :jclinit_N70267 Inheritance.Declaring(KeyEvent, "VK_F14").VK_F14; });
        this.VK_F15 = (jclinit_N70313: { Inheritance.clinit(KeyEvent); break :jclinit_N70313 Inheritance.Declaring(KeyEvent, "VK_F15").VK_F15; });
        this.VK_F16 = (jclinit_N70359: { Inheritance.clinit(KeyEvent); break :jclinit_N70359 Inheritance.Declaring(KeyEvent, "VK_F16").VK_F16; });
        this.VK_F17 = (jclinit_N70405: { Inheritance.clinit(KeyEvent); break :jclinit_N70405 Inheritance.Declaring(KeyEvent, "VK_F17").VK_F17; });
        this.VK_F18 = (jclinit_N70451: { Inheritance.clinit(KeyEvent); break :jclinit_N70451 Inheritance.Declaring(KeyEvent, "VK_F18").VK_F18; });
        this.VK_F19 = (jclinit_N70497: { Inheritance.clinit(KeyEvent); break :jclinit_N70497 Inheritance.Declaring(KeyEvent, "VK_F19").VK_F19; });
        this.VK_F20 = (jclinit_N70543: { Inheritance.clinit(KeyEvent); break :jclinit_N70543 Inheritance.Declaring(KeyEvent, "VK_F20").VK_F20; });
        this.VK_F21 = (jclinit_N70589: { Inheritance.clinit(KeyEvent); break :jclinit_N70589 Inheritance.Declaring(KeyEvent, "VK_F21").VK_F21; });
        this.VK_F22 = (jclinit_N70635: { Inheritance.clinit(KeyEvent); break :jclinit_N70635 Inheritance.Declaring(KeyEvent, "VK_F22").VK_F22; });
        this.VK_F23 = (jclinit_N70681: { Inheritance.clinit(KeyEvent); break :jclinit_N70681 Inheritance.Declaring(KeyEvent, "VK_F23").VK_F23; });
        this.VK_F24 = (jclinit_N70727: { Inheritance.clinit(KeyEvent); break :jclinit_N70727 Inheritance.Declaring(KeyEvent, "VK_F24").VK_F24; });
        this.VK_PRINTSCREEN = (jclinit_N70773: { Inheritance.clinit(KeyEvent); break :jclinit_N70773 Inheritance.Declaring(KeyEvent, "VK_PRINTSCREEN").VK_PRINTSCREEN; });
        this.VK_INSERT = (jclinit_N70819: { Inheritance.clinit(KeyEvent); break :jclinit_N70819 Inheritance.Declaring(KeyEvent, "VK_INSERT").VK_INSERT; });
        this.VK_HELP = (jclinit_N70865: { Inheritance.clinit(KeyEvent); break :jclinit_N70865 Inheritance.Declaring(KeyEvent, "VK_HELP").VK_HELP; });
        this.VK_META = (jclinit_N70911: { Inheritance.clinit(KeyEvent); break :jclinit_N70911 Inheritance.Declaring(KeyEvent, "VK_META").VK_META; });
        this.VK_BACK_QUOTE = (jclinit_N70957: { Inheritance.clinit(KeyEvent); break :jclinit_N70957 Inheritance.Declaring(KeyEvent, "VK_BACK_QUOTE").VK_BACK_QUOTE; });
        this.VK_QUOTE = (jclinit_N71003: { Inheritance.clinit(KeyEvent); break :jclinit_N71003 Inheritance.Declaring(KeyEvent, "VK_QUOTE").VK_QUOTE; });
        this.VK_KP_UP = (jclinit_N71049: { Inheritance.clinit(KeyEvent); break :jclinit_N71049 Inheritance.Declaring(KeyEvent, "VK_KP_UP").VK_KP_UP; });
        this.VK_KP_DOWN = (jclinit_N71095: { Inheritance.clinit(KeyEvent); break :jclinit_N71095 Inheritance.Declaring(KeyEvent, "VK_KP_DOWN").VK_KP_DOWN; });
        this.VK_KP_LEFT = (jclinit_N71141: { Inheritance.clinit(KeyEvent); break :jclinit_N71141 Inheritance.Declaring(KeyEvent, "VK_KP_LEFT").VK_KP_LEFT; });
        this.VK_KP_RIGHT = (jclinit_N71187: { Inheritance.clinit(KeyEvent); break :jclinit_N71187 Inheritance.Declaring(KeyEvent, "VK_KP_RIGHT").VK_KP_RIGHT; });
        this.VK_DEAD_GRAVE = (jclinit_N71233: { Inheritance.clinit(KeyEvent); break :jclinit_N71233 Inheritance.Declaring(KeyEvent, "VK_DEAD_GRAVE").VK_DEAD_GRAVE; });
        this.VK_DEAD_ACUTE = (jclinit_N71279: { Inheritance.clinit(KeyEvent); break :jclinit_N71279 Inheritance.Declaring(KeyEvent, "VK_DEAD_ACUTE").VK_DEAD_ACUTE; });
        this.VK_DEAD_CIRCUMFLEX = (jclinit_N71325: { Inheritance.clinit(KeyEvent); break :jclinit_N71325 Inheritance.Declaring(KeyEvent, "VK_DEAD_CIRCUMFLEX").VK_DEAD_CIRCUMFLEX; });
        this.VK_DEAD_TILDE = (jclinit_N71371: { Inheritance.clinit(KeyEvent); break :jclinit_N71371 Inheritance.Declaring(KeyEvent, "VK_DEAD_TILDE").VK_DEAD_TILDE; });
        this.VK_DEAD_MACRON = (jclinit_N71417: { Inheritance.clinit(KeyEvent); break :jclinit_N71417 Inheritance.Declaring(KeyEvent, "VK_DEAD_MACRON").VK_DEAD_MACRON; });
        this.VK_DEAD_BREVE = (jclinit_N71463: { Inheritance.clinit(KeyEvent); break :jclinit_N71463 Inheritance.Declaring(KeyEvent, "VK_DEAD_BREVE").VK_DEAD_BREVE; });
        this.VK_DEAD_ABOVEDOT = (jclinit_N71509: { Inheritance.clinit(KeyEvent); break :jclinit_N71509 Inheritance.Declaring(KeyEvent, "VK_DEAD_ABOVEDOT").VK_DEAD_ABOVEDOT; });
        this.VK_DEAD_DIAERESIS = (jclinit_N71555: { Inheritance.clinit(KeyEvent); break :jclinit_N71555 Inheritance.Declaring(KeyEvent, "VK_DEAD_DIAERESIS").VK_DEAD_DIAERESIS; });
        this.VK_DEAD_ABOVERING = (jclinit_N71601: { Inheritance.clinit(KeyEvent); break :jclinit_N71601 Inheritance.Declaring(KeyEvent, "VK_DEAD_ABOVERING").VK_DEAD_ABOVERING; });
        this.VK_DEAD_DOUBLEACUTE = (jclinit_N71647: { Inheritance.clinit(KeyEvent); break :jclinit_N71647 Inheritance.Declaring(KeyEvent, "VK_DEAD_DOUBLEACUTE").VK_DEAD_DOUBLEACUTE; });
        this.VK_DEAD_CARON = (jclinit_N71693: { Inheritance.clinit(KeyEvent); break :jclinit_N71693 Inheritance.Declaring(KeyEvent, "VK_DEAD_CARON").VK_DEAD_CARON; });
        this.VK_DEAD_CEDILLA = (jclinit_N71739: { Inheritance.clinit(KeyEvent); break :jclinit_N71739 Inheritance.Declaring(KeyEvent, "VK_DEAD_CEDILLA").VK_DEAD_CEDILLA; });
        this.VK_DEAD_OGONEK = (jclinit_N71785: { Inheritance.clinit(KeyEvent); break :jclinit_N71785 Inheritance.Declaring(KeyEvent, "VK_DEAD_OGONEK").VK_DEAD_OGONEK; });
        this.VK_DEAD_IOTA = (jclinit_N71831: { Inheritance.clinit(KeyEvent); break :jclinit_N71831 Inheritance.Declaring(KeyEvent, "VK_DEAD_IOTA").VK_DEAD_IOTA; });
        this.VK_DEAD_VOICED_SOUND = (jclinit_N71877: { Inheritance.clinit(KeyEvent); break :jclinit_N71877 Inheritance.Declaring(KeyEvent, "VK_DEAD_VOICED_SOUND").VK_DEAD_VOICED_SOUND; });
        this.VK_DEAD_SEMIVOICED_SOUND = (jclinit_N71923: { Inheritance.clinit(KeyEvent); break :jclinit_N71923 Inheritance.Declaring(KeyEvent, "VK_DEAD_SEMIVOICED_SOUND").VK_DEAD_SEMIVOICED_SOUND; });
        this.VK_AMPERSAND = (jclinit_N71969: { Inheritance.clinit(KeyEvent); break :jclinit_N71969 Inheritance.Declaring(KeyEvent, "VK_AMPERSAND").VK_AMPERSAND; });
        this.VK_ASTERISK = (jclinit_N72015: { Inheritance.clinit(KeyEvent); break :jclinit_N72015 Inheritance.Declaring(KeyEvent, "VK_ASTERISK").VK_ASTERISK; });
        this.VK_QUOTEDBL = (jclinit_N72061: { Inheritance.clinit(KeyEvent); break :jclinit_N72061 Inheritance.Declaring(KeyEvent, "VK_QUOTEDBL").VK_QUOTEDBL; });
        this.VK_LESS = (jclinit_N72107: { Inheritance.clinit(KeyEvent); break :jclinit_N72107 Inheritance.Declaring(KeyEvent, "VK_LESS").VK_LESS; });
        this.VK_GREATER = (jclinit_N72153: { Inheritance.clinit(KeyEvent); break :jclinit_N72153 Inheritance.Declaring(KeyEvent, "VK_GREATER").VK_GREATER; });
        this.VK_BRACELEFT = (jclinit_N72199: { Inheritance.clinit(KeyEvent); break :jclinit_N72199 Inheritance.Declaring(KeyEvent, "VK_BRACELEFT").VK_BRACELEFT; });
        this.VK_BRACERIGHT = (jclinit_N72245: { Inheritance.clinit(KeyEvent); break :jclinit_N72245 Inheritance.Declaring(KeyEvent, "VK_BRACERIGHT").VK_BRACERIGHT; });
        this.VK_AT = (jclinit_N72291: { Inheritance.clinit(KeyEvent); break :jclinit_N72291 Inheritance.Declaring(KeyEvent, "VK_AT").VK_AT; });
        this.VK_COLON = (jclinit_N72337: { Inheritance.clinit(KeyEvent); break :jclinit_N72337 Inheritance.Declaring(KeyEvent, "VK_COLON").VK_COLON; });
        this.VK_CIRCUMFLEX = (jclinit_N72383: { Inheritance.clinit(KeyEvent); break :jclinit_N72383 Inheritance.Declaring(KeyEvent, "VK_CIRCUMFLEX").VK_CIRCUMFLEX; });
        this.VK_DOLLAR = (jclinit_N72429: { Inheritance.clinit(KeyEvent); break :jclinit_N72429 Inheritance.Declaring(KeyEvent, "VK_DOLLAR").VK_DOLLAR; });
        this.VK_EURO_SIGN = (jclinit_N72475: { Inheritance.clinit(KeyEvent); break :jclinit_N72475 Inheritance.Declaring(KeyEvent, "VK_EURO_SIGN").VK_EURO_SIGN; });
        this.VK_EXCLAMATION_MARK = (jclinit_N72521: { Inheritance.clinit(KeyEvent); break :jclinit_N72521 Inheritance.Declaring(KeyEvent, "VK_EXCLAMATION_MARK").VK_EXCLAMATION_MARK; });
        this.VK_INVERTED_EXCLAMATION_MARK = (jclinit_N72567: { Inheritance.clinit(KeyEvent); break :jclinit_N72567 Inheritance.Declaring(KeyEvent, "VK_INVERTED_EXCLAMATION_MARK").VK_INVERTED_EXCLAMATION_MARK; });
        this.VK_LEFT_PARENTHESIS = (jclinit_N72613: { Inheritance.clinit(KeyEvent); break :jclinit_N72613 Inheritance.Declaring(KeyEvent, "VK_LEFT_PARENTHESIS").VK_LEFT_PARENTHESIS; });
        this.VK_NUMBER_SIGN = (jclinit_N72659: { Inheritance.clinit(KeyEvent); break :jclinit_N72659 Inheritance.Declaring(KeyEvent, "VK_NUMBER_SIGN").VK_NUMBER_SIGN; });
        this.VK_PLUS = (jclinit_N72705: { Inheritance.clinit(KeyEvent); break :jclinit_N72705 Inheritance.Declaring(KeyEvent, "VK_PLUS").VK_PLUS; });
        this.VK_RIGHT_PARENTHESIS = (jclinit_N72751: { Inheritance.clinit(KeyEvent); break :jclinit_N72751 Inheritance.Declaring(KeyEvent, "VK_RIGHT_PARENTHESIS").VK_RIGHT_PARENTHESIS; });
        this.VK_UNDERSCORE = (jclinit_N72797: { Inheritance.clinit(KeyEvent); break :jclinit_N72797 Inheritance.Declaring(KeyEvent, "VK_UNDERSCORE").VK_UNDERSCORE; });
        this.VK_WINDOWS = (jclinit_N72843: { Inheritance.clinit(KeyEvent); break :jclinit_N72843 Inheritance.Declaring(KeyEvent, "VK_WINDOWS").VK_WINDOWS; });
        this.VK_CONTEXT_MENU = (jclinit_N72889: { Inheritance.clinit(KeyEvent); break :jclinit_N72889 Inheritance.Declaring(KeyEvent, "VK_CONTEXT_MENU").VK_CONTEXT_MENU; });
        this.VK_FINAL = (jclinit_N72935: { Inheritance.clinit(KeyEvent); break :jclinit_N72935 Inheritance.Declaring(KeyEvent, "VK_FINAL").VK_FINAL; });
        this.VK_CONVERT = (jclinit_N72981: { Inheritance.clinit(KeyEvent); break :jclinit_N72981 Inheritance.Declaring(KeyEvent, "VK_CONVERT").VK_CONVERT; });
        this.VK_NONCONVERT = (jclinit_N73027: { Inheritance.clinit(KeyEvent); break :jclinit_N73027 Inheritance.Declaring(KeyEvent, "VK_NONCONVERT").VK_NONCONVERT; });
        this.VK_ACCEPT = (jclinit_N73073: { Inheritance.clinit(KeyEvent); break :jclinit_N73073 Inheritance.Declaring(KeyEvent, "VK_ACCEPT").VK_ACCEPT; });
        this.VK_MODECHANGE = (jclinit_N73119: { Inheritance.clinit(KeyEvent); break :jclinit_N73119 Inheritance.Declaring(KeyEvent, "VK_MODECHANGE").VK_MODECHANGE; });
        this.VK_KANA = (jclinit_N73165: { Inheritance.clinit(KeyEvent); break :jclinit_N73165 Inheritance.Declaring(KeyEvent, "VK_KANA").VK_KANA; });
        this.VK_KANJI = (jclinit_N73211: { Inheritance.clinit(KeyEvent); break :jclinit_N73211 Inheritance.Declaring(KeyEvent, "VK_KANJI").VK_KANJI; });
        this.VK_ALPHANUMERIC = (jclinit_N73257: { Inheritance.clinit(KeyEvent); break :jclinit_N73257 Inheritance.Declaring(KeyEvent, "VK_ALPHANUMERIC").VK_ALPHANUMERIC; });
        this.VK_KATAKANA = (jclinit_N73303: { Inheritance.clinit(KeyEvent); break :jclinit_N73303 Inheritance.Declaring(KeyEvent, "VK_KATAKANA").VK_KATAKANA; });
        this.VK_HIRAGANA = (jclinit_N73349: { Inheritance.clinit(KeyEvent); break :jclinit_N73349 Inheritance.Declaring(KeyEvent, "VK_HIRAGANA").VK_HIRAGANA; });
        this.VK_FULL_WIDTH = (jclinit_N73395: { Inheritance.clinit(KeyEvent); break :jclinit_N73395 Inheritance.Declaring(KeyEvent, "VK_FULL_WIDTH").VK_FULL_WIDTH; });
        this.VK_HALF_WIDTH = (jclinit_N73441: { Inheritance.clinit(KeyEvent); break :jclinit_N73441 Inheritance.Declaring(KeyEvent, "VK_HALF_WIDTH").VK_HALF_WIDTH; });
        this.VK_ROMAN_CHARACTERS = (jclinit_N73487: { Inheritance.clinit(KeyEvent); break :jclinit_N73487 Inheritance.Declaring(KeyEvent, "VK_ROMAN_CHARACTERS").VK_ROMAN_CHARACTERS; });
        this.VK_ALL_CANDIDATES = (jclinit_N73533: { Inheritance.clinit(KeyEvent); break :jclinit_N73533 Inheritance.Declaring(KeyEvent, "VK_ALL_CANDIDATES").VK_ALL_CANDIDATES; });
        this.VK_PREVIOUS_CANDIDATE = (jclinit_N73579: { Inheritance.clinit(KeyEvent); break :jclinit_N73579 Inheritance.Declaring(KeyEvent, "VK_PREVIOUS_CANDIDATE").VK_PREVIOUS_CANDIDATE; });
        this.VK_CODE_INPUT = (jclinit_N73625: { Inheritance.clinit(KeyEvent); break :jclinit_N73625 Inheritance.Declaring(KeyEvent, "VK_CODE_INPUT").VK_CODE_INPUT; });
        this.VK_JAPANESE_KATAKANA = (jclinit_N73671: { Inheritance.clinit(KeyEvent); break :jclinit_N73671 Inheritance.Declaring(KeyEvent, "VK_JAPANESE_KATAKANA").VK_JAPANESE_KATAKANA; });
        this.VK_JAPANESE_HIRAGANA = (jclinit_N73717: { Inheritance.clinit(KeyEvent); break :jclinit_N73717 Inheritance.Declaring(KeyEvent, "VK_JAPANESE_HIRAGANA").VK_JAPANESE_HIRAGANA; });
        this.VK_JAPANESE_ROMAN = (jclinit_N73763: { Inheritance.clinit(KeyEvent); break :jclinit_N73763 Inheritance.Declaring(KeyEvent, "VK_JAPANESE_ROMAN").VK_JAPANESE_ROMAN; });
        this.VK_KANA_LOCK = (jclinit_N73809: { Inheritance.clinit(KeyEvent); break :jclinit_N73809 Inheritance.Declaring(KeyEvent, "VK_KANA_LOCK").VK_KANA_LOCK; });
        this.VK_INPUT_METHOD_ON_OFF = (jclinit_N73855: { Inheritance.clinit(KeyEvent); break :jclinit_N73855 Inheritance.Declaring(KeyEvent, "VK_INPUT_METHOD_ON_OFF").VK_INPUT_METHOD_ON_OFF; });
        this.VK_CUT = (jclinit_N73901: { Inheritance.clinit(KeyEvent); break :jclinit_N73901 Inheritance.Declaring(KeyEvent, "VK_CUT").VK_CUT; });
        this.VK_COPY = (jclinit_N73947: { Inheritance.clinit(KeyEvent); break :jclinit_N73947 Inheritance.Declaring(KeyEvent, "VK_COPY").VK_COPY; });
        this.VK_PASTE = (jclinit_N73993: { Inheritance.clinit(KeyEvent); break :jclinit_N73993 Inheritance.Declaring(KeyEvent, "VK_PASTE").VK_PASTE; });
        this.VK_UNDO = (jclinit_N74039: { Inheritance.clinit(KeyEvent); break :jclinit_N74039 Inheritance.Declaring(KeyEvent, "VK_UNDO").VK_UNDO; });
        this.VK_AGAIN = (jclinit_N74085: { Inheritance.clinit(KeyEvent); break :jclinit_N74085 Inheritance.Declaring(KeyEvent, "VK_AGAIN").VK_AGAIN; });
        this.VK_FIND = (jclinit_N74131: { Inheritance.clinit(KeyEvent); break :jclinit_N74131 Inheritance.Declaring(KeyEvent, "VK_FIND").VK_FIND; });
        this.VK_PROPS = (jclinit_N74177: { Inheritance.clinit(KeyEvent); break :jclinit_N74177 Inheritance.Declaring(KeyEvent, "VK_PROPS").VK_PROPS; });
        this.VK_STOP = (jclinit_N74223: { Inheritance.clinit(KeyEvent); break :jclinit_N74223 Inheritance.Declaring(KeyEvent, "VK_STOP").VK_STOP; });
        this.VK_COMPOSE = (jclinit_N74269: { Inheritance.clinit(KeyEvent); break :jclinit_N74269 Inheritance.Declaring(KeyEvent, "VK_COMPOSE").VK_COMPOSE; });
        this.VK_ALT_GRAPH = (jclinit_N74315: { Inheritance.clinit(KeyEvent); break :jclinit_N74315 Inheritance.Declaring(KeyEvent, "VK_ALT_GRAPH").VK_ALT_GRAPH; });
        this.VK_BEGIN = (jclinit_N74361: { Inheritance.clinit(KeyEvent); break :jclinit_N74361 Inheritance.Declaring(KeyEvent, "VK_BEGIN").VK_BEGIN; });
        this.VK_UNDEFINED = (jclinit_N74407: { Inheritance.clinit(KeyEvent); break :jclinit_N74407 Inheritance.Declaring(KeyEvent, "VK_UNDEFINED").VK_UNDEFINED; });
    }

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn getInstance() ?*ABKeyEventWrapper {
        Self.jclinit();
        return Inheritance.upcast(?*ABKeyEventWrapper, Inheritance.upcast(?*ABKeyEventWrapper, ABKeyEventWrapper.instance));
    }
};

