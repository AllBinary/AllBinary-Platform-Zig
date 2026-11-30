// Generated Code Do Not Modify
// package org.allbinary.graphics

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InputStream = @import("java/io/InputStream.zig").InputStream;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
// const Bitmap = @import("android/graphics/Bitmap.zig").Bitmap;
// const BitmapFactory = @import("android/graphics/BitmapFactory.zig").BitmapFactory;
const IOException = @import("java/io/IOException.zig").IOException;
const PlatformBitmapBaseFactory = @import("org/allbinary/platform/graphics/PlatformBitmapBaseFactory.zig").PlatformBitmapBaseFactory;
const PlatformBitmapBase = @import("org/allbinary/platform/graphics/PlatformBitmapBase.zig").PlatformBitmapBase;
const AndroidImageInterface = @import("org/microemu/android/device/AndroidImageInterface.zig").AndroidImageInterface;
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

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(PlatformBitmapBaseFactory);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.ARGB_8888 = Inheritance.callStatic(OpenGLBitmapConfig, "create1", .{ (jclinit_N65931: { Inheritance.clinit(Bitmap); break :jclinit_N65931 Bitmap.Config; }).ARGB_8888 });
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
        _ = &self;
        return Inheritance.callStatic(OpenGLBitmap, "create1", .{ Inheritance.callStatic(Bitmap, "createBitmap", .{ width, height, Inheritance.fieldPointer(config.?, "bitmapConfig").* }) });
    }
    

    // throws IOException
    pub fn decodeStream(self: *Self, inputStream: ?*InputStream) ?*OpenGLBitmap {
        _ = &self;
        return Inheritance.callStatic(OpenGLBitmap, "create1", .{ Inheritance.callStatic(BitmapFactory, "decodeStream", .{ inputStream }) });
    }
    

    pub fn createBitmap(self: *Self, image: ?*Image) ?*PlatformBitmapBase {
        _ = &self;
        return Inheritance.upcast(?*PlatformBitmapBase, Inheritance.callStatic(OpenGLBitmap, "create1", .{ Inheritance.receiverOf((Inheritance.cast(?*AndroidImageInterface, image)).?, "getBitmap").getBitmap() }));
    }
};

