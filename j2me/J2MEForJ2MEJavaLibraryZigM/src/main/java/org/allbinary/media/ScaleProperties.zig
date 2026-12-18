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
// package org.allbinary.media

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;

pub const ScaleProperties = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.ScaleProperties";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    scaleX: f32 = 0.0,
    scaleY: f32 = 0.0,
    scaleWidth: i32 = 0,
    scaleHeight: i32 = 0,
    shouldScale: bool = false,
    pub var instance: ?*ScaleProperties = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ScaleProperties.create();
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
        this.scaleX = 1.0;
        this.scaleY = 1.0;
        this.scaleWidth = 0;
        this.scaleHeight = 0;
        this.shouldScale = false;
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
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(CommonLabels.getInstance().?, "COLON_SEP").* }).?, "appendboolean", .{ self.shouldScale }).?, "append", .{ String.literal("scaleX: ") }).?, "appendfloat", .{ self.scaleX }).?, "append", .{ String.literal("scaleY: ") }).?, "appendfloat", .{ self.scaleY }).?, "append", .{ String.literal("scaleWidth: ") }).?, "appendint", .{ self.scaleWidth }).?, "append", .{ String.literal("scaleHeight: ") }).?, "appendint", .{ self.scaleHeight }))));
    }
};

