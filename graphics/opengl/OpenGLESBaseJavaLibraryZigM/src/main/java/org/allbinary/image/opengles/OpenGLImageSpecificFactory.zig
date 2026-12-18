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
// package org.allbinary.image.opengles

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const OpenGLImageFactory = @import("org/allbinary/image/opengles/OpenGLImageFactory.zig").OpenGLImageFactory;

pub const OpenGLImageSpecificFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.opengles.OpenGLImageSpecificFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    imageFactory: ?*OpenGLImageFactory = null,
    updating: bool = false,
    var instance: ?*OpenGLImageSpecificFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLImageSpecificFactory.create();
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
        this.imageFactory = Inheritance.upcast(?*OpenGLImageFactory, (jclinit_N65747: { Inheritance.clinit(OpenGLImageFactory); break :jclinit_N65747 Inheritance.Declaring(OpenGLImageFactory, "NULL_OPENGL_IMAGE_FACTORY").NULL_OPENGL_IMAGE_FACTORY; }));
        this.updating = false;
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
    

    pub fn getInstance() ?*OpenGLImageSpecificFactory {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLImageSpecificFactory, Inheritance.upcast(?*OpenGLImageSpecificFactory, OpenGLImageSpecificFactory.instance));
    }
    

    pub fn setImageFactory(self: *Self, imageFactory: ?*OpenGLImageFactory) void {
        self.imageFactory = imageFactory;
        _ = Inheritance.callStatic(PreLogUtil, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Selected Image Factory: ") }).?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ self.imageFactory }) }))), self, String.literal("setImageFactory") });
    }
    

    pub fn getImageFactory(self: *Self) ?*OpenGLImageFactory {
        return Inheritance.upcast(?*OpenGLImageFactory, self.imageFactory);
    }
};

