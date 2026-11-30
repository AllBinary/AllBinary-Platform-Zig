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
const OpenGLESPostLoadPlatformImage = @import("javax/microedition/lcdui/OpenGLESPostLoadPlatformImage.zig").OpenGLESPostLoadPlatformImage;
const PostLoadImageProcessor = @import("javax/microedition/lcdui/PostLoadImageProcessor.zig").PostLoadImageProcessor;
const GraphicsStrings = @import("org/allbinary/graphics/GraphicsStrings.zig").GraphicsStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const PlatformBitmapBase = @import("org/allbinary/platform/graphics/PlatformBitmapBase.zig").PlatformBitmapBase;
const PlatformBitmapBaseFactory = @import("org/allbinary/platform/graphics/PlatformBitmapBaseFactory.zig").PlatformBitmapBaseFactory;
const PlatformTextureBaseFactory = @import("org/allbinary/platform/opengles/PlatformTextureBaseFactory.zig").PlatformTextureBaseFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const OpenGLESImageProcessor = @import("org/allbinary/image/opengles/OpenGLESImageProcessor.zig").OpenGLESImageProcessor;
const OpenGLESImageProperties = @import("org/allbinary/image/opengles/OpenGLESImageProperties.zig").OpenGLESImageProperties;
const OpenGLESImageTranslate = @import("org/allbinary/image/opengles/OpenGLESImageTranslate.zig").OpenGLESImageTranslate;
const OpenGLImageCacheFactory = @import("org/allbinary/image/opengles/OpenGLImageCacheFactory.zig").OpenGLImageCacheFactory;
const OpenGLSurfaceChangedInterface = @import("org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.zig").OpenGLSurfaceChangedInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

//OpenGLESSWTJOGLImageJavaLibrary
pub const OpenGLESImage = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.opengles.OpenGLESImage";
    pub const java_interfaces = .{ OpenGLSurfaceChangedInterface };
    base: Image = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    textureFactory: ?*PlatformTextureBaseFactory = null,
    openGLBitmap: ?*PlatformBitmapBase = null,
    imageProcessor: ?*OpenGLESImageProcessor = null,
    openGLESImageTranslate: ?*OpenGLESImageTranslate = null,
    openGLESImageProperties: ?*OpenGLESImageProperties = null,
    // Implements OpenGLSurfaceChangedInterface
    pub var NULL_OPENGL_IMAGE: ?*OpenGLESImage = null;
    pub var texture2dList: ?*BasicArrayList = null;
    pub const TYPE: i32 = 4;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_OPENGL_IMAGE = Inheritance.callStatic(OpenGLESImage, "create3", .{ (jclinit_N66060: { Inheritance.clinit(NullImage); break :jclinit_N66060 Inheritance.Declaring(NullImage, "NULL_IMAGE").NULL_IMAGE; }), (jclinit_N66076: { Inheritance.clinit(PlatformBitmapBaseFactory); break :jclinit_N66076 Inheritance.Declaring(PlatformBitmapBaseFactory, "NULL_PLATFORM_BITMAP_BASE_FACTORY").NULL_PLATFORM_BITMAP_BASE_FACTORY; }), (jclinit_N66092: { Inheritance.clinit(PlatformTextureBaseFactory); break :jclinit_N66092 Inheritance.Declaring(PlatformTextureBaseFactory, "NULL_PLATFORM_TEXTURE_BASE_FACTORY").NULL_PLATFORM_TEXTURE_BASE_FACTORY; }) });
        texture2dList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(Image);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        
        this.imageProcessor = Inheritance.upcast(?*OpenGLESImageProcessor, OpenGLESImageProcessor.getInstance());
        this.openGLESImageTranslate = Inheritance.upcast(?*OpenGLESImageTranslate, OpenGLESImageTranslate.getInstance());
        this.openGLESImageProperties = OpenGLESImageProperties.create();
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
        Inheritance.construct(&this.base, "create2", .{ image.?.getName(), (jclinit_N66511: { Inheritance.clinit(PostLoadImageProcessor); break :jclinit_N66511 Inheritance.Declaring(PostLoadImageProcessor, "NULL_POST_LOAD_IMAGE_PROCESSOR").NULL_POST_LOAD_IMAGE_PROCESSOR; }) });
        this.initFields();
        this.openGLBitmap = Inheritance.upcast(@TypeOf(this.openGLBitmap), Inheritance.call(bitmapFactory.?, "createBitmap", .{ image }));
        this.textureFactory = textureFactory;
        _ = Inheritance.call(OpenGLImageCacheFactory.getInstance().?, "init", .{ this });
        Inheritance.fieldPointer(this, "platformImage").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "platformImage").*), OpenGLESPostLoadPlatformImage.getInstance());
        Inheritance.bindOverrides(this);
    }
    

    pub fn getHeight(self: *Self) i32 {
        return Inheritance.number(i32, (Inheritance.arithmetic(.multiply, self.openGLBitmap.?.getHeight(), Inheritance.fieldPointer(self.openGLESImageProperties.?, "scaleY2").*)));
    }
    

    pub fn getWidth(self: *Self) i32 {
        return Inheritance.number(i32, (Inheritance.arithmetic(.multiply, self.openGLBitmap.?.getWidth(), Inheritance.fieldPointer(self.openGLESImageProperties.?, "scaleX2").*)));
    }
    

    // throws Exception
    pub fn set(self: *Self, gl: ?*GL) void {
        _ = gl;
        std.debug.panic("{any}", .{exception: { _ = .{ Inheritance.fieldPointer(self.commonStrings.?, "NOT_IMPLEMENTED").* }; break :exception error.Exception; }});
    }
    

    pub fn initTexture(self: *Self, gl: ?*GL10) bool {
        if (!Inheritance.call(OpenGLESImage.texture2dList.?, "contains", .{ self })) {
            _ = Inheritance.call(OpenGLESImage.texture2dList.?, "add", .{ self });
            const textures: []i32 = array_N67146: { const array_N67146_array = allocator.alloc(i32, @intCast(1)) catch unreachable; @memset(array_N67146_array, 0); break :array_N67146 array_N67146_array; };
            _ = Inheritance.call(gl.?, "glEnable", .{ (jclinit_N67206: { Inheritance.clinit(GL10); break :jclinit_N67206 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }) });
            if (Inheritance.fieldPointer(self.openGLESImageProperties.?, "textureID").* != -1) {
                textures[@intCast(0)] = Inheritance.fieldPointer(self.openGLESImageProperties.?, "textureID").*;
                _ = Inheritance.call(gl.?, "glDeleteTextures", .{ 1, textures, 0 });
            }
            _ = Inheritance.call(gl.?, "glGenTextures", .{ 1, textures, 0 });
            Inheritance.fieldPointer(self.openGLESImageProperties.?, "textureID").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.openGLESImageProperties.?, "textureID").*), textures[@intCast(0)]);
            _ = Inheritance.call(gl.?, "glBindTexture", .{ (jclinit_N67463: { Inheritance.clinit(GL10); break :jclinit_N67463 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }), Inheritance.fieldPointer(self.openGLESImageProperties.?, "textureID").* });
            _ = Inheritance.call(gl.?, "glTexParameterf", .{ (jclinit_N67521: { Inheritance.clinit(GL10); break :jclinit_N67521 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }), (jclinit_N67537: { Inheritance.clinit(GL10); break :jclinit_N67537 Inheritance.Declaring(GL10, "GL_TEXTURE_MIN_FILTER").GL_TEXTURE_MIN_FILTER; }), (jclinit_N67553: { Inheritance.clinit(GL10); break :jclinit_N67553 Inheritance.Declaring(GL10, "GL_NEAREST").GL_NEAREST; }) });
            _ = Inheritance.call(gl.?, "glTexParameterf", .{ (jclinit_N67596: { Inheritance.clinit(GL10); break :jclinit_N67596 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }), (jclinit_N67612: { Inheritance.clinit(GL10); break :jclinit_N67612 Inheritance.Declaring(GL10, "GL_TEXTURE_WRAP_S").GL_TEXTURE_WRAP_S; }), (jclinit_N67628: { Inheritance.clinit(GL10); break :jclinit_N67628 Inheritance.Declaring(GL10, "GL_CLAMP_TO_EDGE").GL_CLAMP_TO_EDGE; }) });
            _ = Inheritance.call(gl.?, "glTexParameterf", .{ (jclinit_N67671: { Inheritance.clinit(GL10); break :jclinit_N67671 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }), (jclinit_N67687: { Inheritance.clinit(GL10); break :jclinit_N67687 Inheritance.Declaring(GL10, "GL_TEXTURE_WRAP_T").GL_TEXTURE_WRAP_T; }), (jclinit_N67703: { Inheritance.clinit(GL10); break :jclinit_N67703 Inheritance.Declaring(GL10, "GL_CLAMP_TO_EDGE").GL_CLAMP_TO_EDGE; }) });
            return true;
        }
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
    

    pub fn toString(self: *Self) ?*String {
        const graphicsStrings: ?*GraphicsStrings = Inheritance.upcast(?*GraphicsStrings, GraphicsStrings.getInstance());
        return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.receiver(self, "getName").getName() }).?, "append", .{ String.valueOf(&self.base) }).?, "append", .{ Inheritance.fieldPointer(graphicsStrings.?, "OPACITY").* }).?, "appendfloat", .{ Inheritance.number(f32, Inheritance.fieldPointer(self.openGLESImageProperties.?, "alphaf").*) }))));
    }
};

