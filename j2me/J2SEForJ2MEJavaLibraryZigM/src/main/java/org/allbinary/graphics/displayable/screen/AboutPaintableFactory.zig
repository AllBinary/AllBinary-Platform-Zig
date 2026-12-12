//
// AllBinary Open License Version 1
// Copyright (c) 2022 AllBinary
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
// package org.allbinary.graphics.displayable.screen

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AboutPaintable = @import("org/allbinary/game/paint/AboutPaintable.zig").AboutPaintable;
const NullPaintable = @import("org/allbinary/graphics/paint/NullPaintable.zig").NullPaintable;
const Paintable = @import("org/allbinary/graphics/paint/Paintable.zig").Paintable;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const AboutPaintableFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.displayable.screen.AboutPaintableFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    paintableArray: []?*Paintable = &.{},
    var instance: ?*AboutPaintableFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AboutPaintableFactory.create();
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
        this.paintableArray = (allocator.dupe(?*Paintable, &[_]?*Paintable{ Inheritance.upcast(?*Paintable, NullPaintable.getInstance()) }) catch unreachable);
    }
    

    pub fn getInstance() ?*AboutPaintableFactory {
        Self.jclinit();
        return Inheritance.upcast(?*AboutPaintableFactory, Inheritance.upcast(?*AboutPaintableFactory, AboutPaintableFactory.instance));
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
        const INFO: []?*String = (allocator.dupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("Built with the")), Inheritance.upcast(?*String, String.literal("AllBinary Platform")), Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*), Inheritance.upcast(?*String, String.literal("Comments or Questions:")), Inheritance.upcast(?*String, String.literal("support@allbinary.com")) }) catch unreachable);
        const DEVELOPERS: []?*String = (allocator.dupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("Developed By:")), Inheritance.upcast(?*String, String.literal("Travis Berthelot")) }) catch unreachable);
        this.paintableArray = Inheritance.upcast(@TypeOf(this.paintableArray), Inheritance.call(Inheritance.callStatic(AboutPaintable, "getInstance", .{ INFO, DEVELOPERS }).?, "getPaintableArrayInstance", .{  }));
    }
};

