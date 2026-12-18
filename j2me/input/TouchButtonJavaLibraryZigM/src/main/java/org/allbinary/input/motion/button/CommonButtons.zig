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
// package org.allbinary.input.motion.button

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;

pub const CommonButtons = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.CommonButtons";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    STANDARD_BUTTON_SIZE: i32 = 0,
    NORMAL_BUTTON: ?*Rectangle = null,
    LARGE_BUTTON: ?*Rectangle = null,
    var instance: ?*CommonButtons = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = CommonButtons.create();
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
        _ = this;
        
        
        
    }
    

    pub fn getInstance() ?*CommonButtons {
        Self.jclinit();
        return Inheritance.upcast(?*CommonButtons, Inheritance.upcast(?*CommonButtons, CommonButtons.instance));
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
        const displayInfo: ?*DisplayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        var commonButtonSize: i32 = 128;
        while (commonButtonSize > 64) {
            const totalColumns: i32 = Inheritance.divide(Inheritance.call(displayInfo.?, "getLastWidth", .{  }), commonButtonSize);
            const totalRows: i32 = Inheritance.divide(Inheritance.call(displayInfo.?, "getLastHeight", .{  }), commonButtonSize);
            var max: i32 = totalColumns;
            if (totalRows > max) {
                max = totalRows;
            }
            if (max > 9) {
                break;
            }
            commonButtonSize = commonButtonSize >> @intCast(1);
        }
        this.STANDARD_BUTTON_SIZE = commonButtonSize;
        this.NORMAL_BUTTON = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*, this.STANDARD_BUTTON_SIZE, this.STANDARD_BUTTON_SIZE });
        this.LARGE_BUTTON = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*, this.STANDARD_BUTTON_SIZE << @intCast(1), this.STANDARD_BUTTON_SIZE << @intCast(1) });
    }
};

