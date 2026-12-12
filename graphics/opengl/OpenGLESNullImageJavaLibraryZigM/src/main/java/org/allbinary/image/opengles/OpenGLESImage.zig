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
const GL = @import("javax/microedition/khronos/opengles/GL.zig").GL;
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const NullImage = @import("javax/microedition/lcdui/NullImage.zig").NullImage;
const PlatformBitmapBase = @import("org/allbinary/platform/graphics/PlatformBitmapBase.zig").PlatformBitmapBase;
const PlatformBitmapBaseFactory = @import("org/allbinary/platform/graphics/PlatformBitmapBaseFactory.zig").PlatformBitmapBaseFactory;
const PlatformTextureBaseFactory = @import("org/allbinary/platform/opengles/PlatformTextureBaseFactory.zig").PlatformTextureBaseFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const OpenGLESImageProcessor = @import("org/allbinary/image/opengles/OpenGLESImageProcessor.zig").OpenGLESImageProcessor;
const OpenGLESImageProperties = @import("org/allbinary/image/opengles/OpenGLESImageProperties.zig").OpenGLESImageProperties;
const OpenGLESImageTranslate = @import("org/allbinary/image/opengles/OpenGLESImageTranslate.zig").OpenGLESImageTranslate;
const OpenGLSurfaceChangedInterface = @import("org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.zig").OpenGLSurfaceChangedInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

//OpenGLESNullImageJavaLibrary
pub const OpenGLESImage = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.opengles.OpenGLESImage";
    pub const java_interfaces = .{ OpenGLSurfaceChangedInterface };
    base: Image = undefined,
    commonStrings: ?*CommonStrings = null,
    textureFactory: ?*PlatformTextureBaseFactory = null,
    openGLBitmap: ?*PlatformBitmapBase = null,
    openGLESImageProperties: ?*OpenGLESImageProperties = null,
    imageProcessor: ?*OpenGLESImageProcessor = null,
    openGLESImageTranslate: ?*OpenGLESImageTranslate = null,
    // Implements OpenGLSurfaceChangedInterface
    pub var NULL_OPENGL_IMAGE: ?*OpenGLESImage = null;
    pub var texture2dList: ?*BasicArrayList = null;
    pub const TYPE: i32 = 4;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_OPENGL_IMAGE = Inheritance.callStatic(OpenGLESImage, "create3", .{ (jclinit_N65920: { Inheritance.clinit(NullImage); break :jclinit_N65920 Inheritance.Declaring(NullImage, "NULL_IMAGE").NULL_IMAGE; }), (jclinit_N65936: { Inheritance.clinit(PlatformBitmapBaseFactory); break :jclinit_N65936 Inheritance.Declaring(PlatformBitmapBaseFactory, "NULL_PLATFORM_BITMAP_BASE_FACTORY").NULL_PLATFORM_BITMAP_BASE_FACTORY; }), (jclinit_N65952: { Inheritance.clinit(PlatformTextureBaseFactory); break :jclinit_N65952 Inheritance.Declaring(PlatformTextureBaseFactory, "NULL_PLATFORM_TEXTURE_BASE_FACTORY").NULL_PLATFORM_TEXTURE_BASE_FACTORY; }) });
        texture2dList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        Inheritance.clinit(Image);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        
        this.openGLESImageProperties = OpenGLESImageProperties.create();
        this.imageProcessor = Inheritance.upcast(?*OpenGLESImageProcessor, OpenGLESImageProcessor.getInstance());
        this.openGLESImageTranslate = Inheritance.upcast(?*OpenGLESImageTranslate, OpenGLESImageTranslate.getInstance());
    }
    

    pub fn create3(image: ?*Image, bitmapFactory: ?*PlatformBitmapBaseFactory, textureFactory: ?*PlatformTextureBaseFactory) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(image, bitmapFactory, textureFactory);
        return this;
    }

    pub fn jinit3(this: *Self, image: ?*Image, bitmapFactory: ?*PlatformBitmapBaseFactory, textureFactory: ?*PlatformTextureBaseFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.openGLBitmap = Inheritance.upcast(@TypeOf(this.openGLBitmap), Inheritance.call(bitmapFactory.?, "createBitmap", .{ image }));
        this.textureFactory = textureFactory;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn set(self: *Self, gl: ?*GL) void {
        _ = gl;
        std.debug.panic("{any}", .{exception: { _ = .{ Inheritance.fieldPointer(self.commonStrings.?, "NOT_IMPLEMENTED").* }; break :exception error.Exception; }});
    }
    

    pub fn initTexture(self: *Self, gl: ?*GL10) bool {
        _ = gl;
        _ = &self;
        return false;
    }
    

    pub fn drawRegion(self: *Self, gl: ?*GL10, viewHeight: i32, x_src: f32, y_src: f32, width: f32, height: f32, x: i32, y: i32, z: i32) void {
        _ = gl;
        _ = viewHeight;
        _ = x_src;
        _ = y_src;
        _ = width;
        _ = height;
        _ = x;
        _ = y;
        _ = z;
        _ = &self;
    }
    

    pub fn draw(self: *Self, gl: ?*GL10, x: i32, y: i32, z: i32) void {
        _ = gl;
        _ = x;
        _ = y;
        _ = z;
        _ = &self;
    }
    

    pub fn getType(self: *Self) i32 {
        _ = &self;
        return OpenGLESImage.TYPE;
    }
};

