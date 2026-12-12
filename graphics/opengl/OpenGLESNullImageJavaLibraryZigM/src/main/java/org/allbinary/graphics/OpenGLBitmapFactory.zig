// Generated Code Do Not Modify
// package org.allbinary.graphics

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const IOException = @import("java/io/IOException.zig").IOException;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const PlatformBitmapBase = @import("org/allbinary/platform/graphics/PlatformBitmapBase.zig").PlatformBitmapBase;
const PlatformBitmapBaseFactory = @import("org/allbinary/platform/graphics/PlatformBitmapBaseFactory.zig").PlatformBitmapBaseFactory;
const OpenGLBitmap = @import("org/allbinary/graphics/OpenGLBitmap.zig").OpenGLBitmap;
const OpenGLBitmapConfig = @import("org/allbinary/graphics/OpenGLBitmapConfig.zig").OpenGLBitmapConfig;

pub const OpenGLBitmapFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.OpenGLBitmapFactory";
    base: PlatformBitmapBaseFactory = undefined,
    ARGB_8888: ?*OpenGLBitmapConfig = null,
    var instance: ?*OpenGLBitmapFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = OpenGLBitmapFactory.create();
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
        Inheritance.clinit(PlatformBitmapBaseFactory);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.ARGB_8888 = Inheritance.callStatic(OpenGLBitmapConfig, "create1", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*OpenGLBitmapFactory {
        Self.jclinit();
        return Inheritance.upcast(?*OpenGLBitmapFactory, Inheritance.upcast(?*OpenGLBitmapFactory, OpenGLBitmapFactory.instance));
    }
    

    pub fn createBitmap3(self: *Self, width: i32, height: i32, config: ?*OpenGLBitmapConfig) ?*OpenGLBitmap {
        _ = width;
        _ = height;
        _ = config;
        _ = &self;
        return Inheritance.callStatic(OpenGLBitmap, "create1", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
    }
    

    // throws IOException
    pub fn decodeStream(self: *Self, inputStream: ?*InputStream) ?*OpenGLBitmap {
        _ = inputStream;
        _ = &self;
        return Inheritance.callStatic(OpenGLBitmap, "create1", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* });
    }
    

    pub fn createBitmap(self: *Self, image: ?*Image) ?*PlatformBitmapBase {
        _ = image;
        _ = &self;
        return Inheritance.upcast(?*PlatformBitmapBase, Inheritance.callStatic(OpenGLBitmap, "create1", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").* }));
    }
};

