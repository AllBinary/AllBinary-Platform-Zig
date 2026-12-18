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
// package org.allbinary.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const Memory = @import("org/allbinary/system/Memory.zig").Memory;
const GameStatisticsFactory = @import("org/allbinary/canvas/GameStatisticsFactory.zig").GameStatisticsFactory;

pub const SpecialMessageUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.canvas.SpecialMessageUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var SINGLETON: ?*SpecialMessageUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = SpecialMessageUtil.create();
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
    }
    

    pub fn getInstance() ?*SpecialMessageUtil {
        Self.jclinit();
        return Inheritance.upcast(?*SpecialMessageUtil, Inheritance.upcast(?*SpecialMessageUtil, SpecialMessageUtil.SINGLETON));
    }
    

    pub fn get(self: *Self) ?*String {
        _ = &self;
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ Memory.getInfo() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(GameStatisticsFactory.getInstance())) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Option: ") });
        if (Inheritance.call(Features.getInstance().?, "isDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL_AUTO_SELECT").* })) {
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL_AUTO_SELECT").*.?, "getName", .{  }) });
        } else {
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL_MINIMUM").*.?, "getName", .{  }) });
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

