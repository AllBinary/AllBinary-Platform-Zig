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
// package org.allbinary.graphics.color

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;

pub const ColorTemperatureUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.color.ColorTemperatureUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    basicColorFactory: ?*BasicColorFactory = null,
    var instance: ?*ColorTemperatureUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ColorTemperatureUtil.create();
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
        this.basicColorFactory = Inheritance.upcast(?*BasicColorFactory, BasicColorFactory.getInstance());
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
    

    pub fn getInstance() ?*ColorTemperatureUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ColorTemperatureUtil, Inheritance.upcast(?*ColorTemperatureUtil, ColorTemperatureUtil.instance));
    }
    

    pub fn getBasicColor(self: *Self, thirdTemp: i32) ?*BasicColor {
        var basicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(self.basicColorFactory.?, "RED").*);
        if (thirdTemp > 3700) {
            basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.fieldPointer(self.basicColorFactory.?, "PURPLE").*);
        } else if (thirdTemp > 3200) {
            basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.fieldPointer(self.basicColorFactory.?, "BLUE").*);
        } else if (thirdTemp > 2700) {
            basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.fieldPointer(self.basicColorFactory.?, "PUCE").*);
        } else if (thirdTemp > 2200) {
            basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.fieldPointer(self.basicColorFactory.?, "WHITE").*);
        } else if (thirdTemp > 1700) {
            basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.fieldPointer(self.basicColorFactory.?, "GREEN").*);
        } else if (thirdTemp > 1200) {
            basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.fieldPointer(self.basicColorFactory.?, "YELLOW").*);
        } else if (thirdTemp > 700) {
            basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.fieldPointer(self.basicColorFactory.?, "ORANGE").*);
        }
        return Inheritance.upcast(?*BasicColor, basicColor);
    }
};

