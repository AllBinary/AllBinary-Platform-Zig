//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const TextField = @import("javax/microedition/lcdui/TextField.zig").TextField;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;

pub const GameConfigurationTextInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.GameConfigurationTextInput";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    label: ?*String = null,
    text: ?*String = null,
    var hashtable: ?*ABHashtable = null;
    pub var SIMULATOR_IP: ?*GameConfigurationTextInput = null;
    pub var SIMULATOR_PORT: ?*GameConfigurationTextInput = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        hashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }));
        SIMULATOR_IP = Inheritance.callStatic(GameConfigurationTextInput, "create2", .{ String.literal("IP: "), String.literal("192.168.1.3") });
        SIMULATOR_PORT = Inheritance.callStatic(GameConfigurationTextInput, "create2", .{ String.literal("Port: "), String.literal("8010") });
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
        this.label = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.text = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
    }
    

    pub fn create2(label: ?*String, text: ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(label, text);
        return this;
    }

    pub fn jinit2(this: *Self, label: ?*String, text: ?*String) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setText", .{ text });
        _ = Inheritance.call(this, "setLabel", .{ label });
        _ = Inheritance.call(GameConfigurationTextInput.hashtable.?, "put", .{ Inheritance.call(this, "getLabel", .{  }), this });
    }
    

    pub fn update(textField: ?*TextField) void {
        Self.jclinit();
        const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.cast(?Object, Inheritance.call(textField.?, "getLabel", .{  })));
        const gameConfigurationTextInput: ?*GameConfigurationTextInput = Inheritance.upcast(?*GameConfigurationTextInput, Inheritance.cast(?*GameConfigurationTextInput, Inheritance.call(GameConfigurationTextInput.hashtable.?, "get", .{ anyType })));
        _ = Inheritance.call(gameConfigurationTextInput.?, "setText", .{ Inheritance.call(textField.?, "getString", .{  }) });
    }
    

    pub fn setText(self: *Self, text: ?*String) void {
        self.text = text;
    }
    

    pub fn getText(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.text);
    }
    

    pub fn setLabel(self: *Self, label: ?*String) void {
        self.label = label;
    }
    

    pub fn getLabel(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.label);
    }
    

    pub fn getHashtable() ?*ABHashtable {
        Self.jclinit();
        return Inheritance.upcast(?*ABHashtable, Inheritance.upcast(?*ABHashtable, GameConfigurationTextInput.hashtable));
    }
};

