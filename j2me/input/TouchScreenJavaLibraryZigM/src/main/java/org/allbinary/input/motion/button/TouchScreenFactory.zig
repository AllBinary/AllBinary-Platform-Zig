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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const TouchScreenType = @import("org/allbinary/input/motion/button/TouchScreenType.zig").TouchScreenType;
const TouchScreenTypesFactory = @import("org/allbinary/input/motion/button/TouchScreenTypesFactory.zig").TouchScreenTypesFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TouchScreenFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.TouchScreenFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    touch: bool = false,
    multiTouch: bool = false,
    multiTouchDistinct: bool = false,
    touchScreenType: ?*TouchScreenType = null,
    var SINGLETON: ?*TouchScreenFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = TouchScreenFactory.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.touch = false;
        this.multiTouch = false;
        this.multiTouchDistinct = false;
        this.touchScreenType = Inheritance.upcast(?*TouchScreenType, Inheritance.fieldPointer(TouchScreenTypesFactory.getInstance().?, "NOTOUCH").*);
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
        { // try
            _ = Inheritance.call(this, "setTouch", .{ true });
            _ = Inheritance.call(this, "setMultiTouch", .{ false });
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, TouchScreenFactory.SINGLETON, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
    }
    

    pub fn getInstance() ?*TouchScreenFactory {
        Self.jclinit();
        return Inheritance.upcast(?*TouchScreenFactory, Inheritance.upcast(?*TouchScreenFactory, TouchScreenFactory.SINGLETON));
    }
    

    pub fn setMultiTouch(self: *Self, multiTouch: bool) void {
        self.multiTouch = multiTouch;
    }
    

    pub fn isMultiTouch(self: *Self) bool {
        return self.multiTouch;
    }
    

    pub fn setTouch(self: *Self, touch: bool) void {
        self.touch = touch;
    }
    

    pub fn isTouch(self: *Self) bool {
        return self.touch;
    }
    

    pub fn setMultiTouchDistinct(self: *Self, multiTouchDistinct: bool) void {
        self.multiTouchDistinct = multiTouchDistinct;
    }
    

    pub fn isMultiTouchDistinct(self: *Self) bool {
        return self.multiTouchDistinct;
    }
    

    pub fn setTouchScreenType(self: *Self, touchScreenType: ?*TouchScreenType) void {
        self.touchScreenType = touchScreenType;
    }
    

    pub fn getTouchScreenType(self: *Self) ?*TouchScreenType {
        return Inheritance.upcast(?*TouchScreenType, self.touchScreenType);
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("TouchScreen: ") });
        _ = Inheritance.call(stringBuffer.?, "appendboolean", .{ Inheritance.call(self, "isTouch", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" MultiTouch: ") });
        _ = Inheritance.call(stringBuffer.?, "appendboolean", .{ Inheritance.call(self, "isMultiTouch", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Distinct MultiTouch: ") });
        _ = Inheritance.call(stringBuffer.?, "appendboolean", .{ Inheritance.call(self, "isMultiTouchDistinct", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" TouchScreenType: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ Inheritance.call(self, "getTouchScreenType", .{  }) }) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

