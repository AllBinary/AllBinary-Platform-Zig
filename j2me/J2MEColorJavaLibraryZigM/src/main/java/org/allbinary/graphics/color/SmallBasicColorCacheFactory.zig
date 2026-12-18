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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;

pub const SmallBasicColorCacheFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.color.SmallBasicColorCacheFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    SIZE: i32 = 0,
    INDEX_TO_COLOR: []i32 = &.{},
    BASIC_COLOR_ARRAY: []?*BasicColor = &.{},
    colorIndex: i32 = 0,
    var instance: ?*SmallBasicColorCacheFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = SmallBasicColorCacheFactory.create();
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
        this.SIZE = 255;
        this.INDEX_TO_COLOR = array_N65770: { const array_N65770_array = Inheritance.allocateArray(i32, @intCast(this.SIZE)) catch unreachable; @memset(array_N65770_array, 0); break :array_N65770 array_N65770_array; };
        this.BASIC_COLOR_ARRAY = array_N65831: { const array_N65831_array = Inheritance.allocateArray(?*BasicColor, @intCast(this.SIZE)) catch unreachable; @memset(array_N65831_array, null); break :array_N65831 array_N65831_array; };
        this.colorIndex = 0;
    }
    

    pub fn getInstance() ?*SmallBasicColorCacheFactory {
        Self.jclinit();
        return Inheritance.upcast(?*SmallBasicColorCacheFactory, Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.instance));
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
    

    pub fn add(self: *Self, basicDefaultColor: ?*BasicColor) void {
        self.BASIC_COLOR_ARRAY[@intCast(self.colorIndex)] = Inheritance.upcast(@TypeOf(self.BASIC_COLOR_ARRAY[@intCast(self.colorIndex)]), basicDefaultColor);
        self.INDEX_TO_COLOR[@intCast(self.colorIndex)] = Inheritance.call(basicDefaultColor.?, "intValue", .{  });
        self.colorIndex += 1;
    }
    

    pub fn getAndOrCreate(self: *Self, colorAsInt: i32) ?*BasicColor {
        var basicColor: ?*BasicColor = null;
        {
            var index: i32 = 0;
            while (index < self.SIZE) : (index += 1) {
            if (self.INDEX_TO_COLOR[@intCast(index)] == colorAsInt) {
                return Inheritance.upcast(?*BasicColor, self.BASIC_COLOR_ARRAY[@intCast(index)]);
            }
            }
        }
        const ALPHA_MASK: i32 = @as(i32, @bitCast(@as(u32, 0xFF000000)));
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(BasicColorFactory.getInstance().?, "createInstanceAN", .{ colorAsInt & ALPHA_MASK, colorAsInt & 0x00FFFFFF, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* }));
        _ = Inheritance.call(self, "add", .{ basicColor });
        return Inheritance.upcast(?*BasicColor, basicColor);
    }
};

