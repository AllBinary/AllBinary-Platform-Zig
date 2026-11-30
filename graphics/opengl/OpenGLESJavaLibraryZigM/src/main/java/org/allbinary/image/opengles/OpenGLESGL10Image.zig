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
const ByteBuffer = @import("java/nio/ByteBuffer.zig").ByteBuffer;
const ByteOrder = @import("java/nio/ByteOrder.zig").ByteOrder;
const FloatBuffer = @import("java/nio/FloatBuffer.zig").FloatBuffer;
const GL = @import("javax/microedition/khronos/opengles/GL.zig").GL;
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const OpenGLLogUtil = @import("org/allbinary/graphics/opengles/OpenGLLogUtil.zig").OpenGLLogUtil;
const GLUtil = @import("org/allbinary/opengles/GLUtil.zig").GLUtil;
const PlatformBitmapBaseFactory = @import("org/allbinary/platform/graphics/PlatformBitmapBaseFactory.zig").PlatformBitmapBaseFactory;
const PlatformTextureBaseFactory = @import("org/allbinary/platform/opengles/PlatformTextureBaseFactory.zig").PlatformTextureBaseFactory;
const OpenGLESImage = @import("org/allbinary/image/opengles/OpenGLESImage.zig").OpenGLESImage;
const OpenGLESImageDraw = @import("org/allbinary/image/opengles/OpenGLESImageDraw.zig").OpenGLESImageDraw;
const OpenGLESImageProcessor = @import("org/allbinary/image/opengles/OpenGLESImageProcessor.zig").OpenGLESImageProcessor;
const OpenGLESImageProperties = @import("org/allbinary/image/opengles/OpenGLESImageProperties.zig").OpenGLESImageProperties;

pub const OpenGLESGL10Image = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.opengles.OpenGLESGL10Image";
    base: OpenGLESImage = undefined,
    textureVertexFloatBuffer: ?*FloatBuffer = null,
    realOpenGLESImageDraw: ?*OpenGLESImageDraw = null,
    openGLESImageDraw: ?*OpenGLESImageDraw = null,

    fn initFields(this: *Self) void {
        this.textureVertexFloatBuffer = Inheritance.upcast(?*FloatBuffer, Inheritance.receiverOf(Inheritance.call(Inheritance.callStatic(ByteBuffer, "allocateDirect", .{ 4 * 4 * 2 }).?, "order", .{ ByteOrder.nativeOrder() }).?, "asFloatBuffer").asFloatBuffer());
        this.realOpenGLESImageDraw = Inheritance.upcast(?*OpenGLESImageDraw, Anonymous1.create(this));
        this.openGLESImageDraw = Inheritance.upcast(?*OpenGLESImageDraw, OpenGLESImageDraw.getInstance());
    }
    

    pub fn create3(image: ?*Image, bitmapFactory: ?*PlatformBitmapBaseFactory, textureFactory: ?*PlatformTextureBaseFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(image, bitmapFactory, textureFactory);
        return this;
    }

    pub fn jinit3(this: *Self, image: ?*Image, bitmapFactory: ?*PlatformBitmapBaseFactory, textureFactory: ?*PlatformTextureBaseFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ image, bitmapFactory, textureFactory });
        this.initFields();
        _ = this.initVertices();
        Inheritance.bindOverrides(this);
    }
    

    pub fn initVertices(self: *Self) void {
        _ = Inheritance.call(self.textureVertexFloatBuffer.?, "put", .{ 0.0 });
        _ = Inheritance.call(self.textureVertexFloatBuffer.?, "put", .{ 1.0 });
        _ = Inheritance.call(self.textureVertexFloatBuffer.?, "put", .{ 1.0 });
        _ = Inheritance.call(self.textureVertexFloatBuffer.?, "put", .{ 1.0 });
        _ = Inheritance.call(self.textureVertexFloatBuffer.?, "put", .{ 0.0 });
        _ = Inheritance.call(self.textureVertexFloatBuffer.?, "put", .{ 0.0 });
        _ = Inheritance.call(self.textureVertexFloatBuffer.?, "put", .{ 1.0 });
        _ = Inheritance.call(self.textureVertexFloatBuffer.?, "put", .{ 0.0 });
        _ = self.textureVertexFloatBuffer.?.rewind();
    }
    

    pub fn set(self: *Self, gl: ?*GL) void {
        const gl10: ?*GL10 = Inheritance.upcast(?*GL10, Inheritance.cast(?*GL10, gl));
        if (Inheritance.callSuper(&self.base, "initTexture", .{ gl10 })) {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "textureFactory").*.?, "load", .{ gl10, (jclinit_N71473: { Inheritance.clinit(GL10); break :jclinit_N71473 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }), 0, self, 0, true });
            _ = Inheritance.call(gl10.?, "glDisable", .{ (jclinit_N71531: { Inheritance.clinit(GL10); break :jclinit_N71531 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }) });
            self.openGLESImageDraw = self.realOpenGLESImageDraw;
            _ = Inheritance.call(OpenGLLogUtil.getInstance().?, "logError", .{ gl10, self });
        }
    }
    

    pub fn drawRegion(self: *Self, gl: ?*GL10, viewHeight: i32, x_src: f32, y_src: f32, width: f32, height: f32, x: i32, y: i32, z: i32) void {
        _ = Inheritance.call(self.openGLESImageDraw.?, "drawRegion", .{ gl, viewHeight, x_src, y_src, width, height, x, y, z });
    }
    

    pub fn draw(self: *Self, gl: ?*GL10, x: i32, y: i32, z: i32) void {
        _ = Inheritance.call(self.openGLESImageDraw.?, "draw", .{ gl, x, y, z });
    }

    // Java anonymous class body: new OpenGLESImageDraw() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.opengles.OpenGLESGL10Image$1";
        base: OpenGLESImageDraw = undefined,
        jouter: ?*Self = null,
        glUtil: ?*GLUtil = null,
        displayInfoSingleton: ?*DisplayInfoSingleton = null,
        textureVertexFloatBuffer: ?*FloatBuffer = null,
        regionTextureRectangleFloatArray: []f32 = &.{},
        regionTextureVertexFloatBuffer: ?*FloatBuffer = null,
        regionRectangleFloatArray: []f32 = &.{},
        regionRectangleVertexFloatBuffer: ?*FloatBuffer = null,
        openGLESImageProperties: ?*OpenGLESImageProperties = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            const self = jouter.?;
            _ = &self;
            this.glUtil = Inheritance.upcast(?*GLUtil, GLUtil.getInstance());
            this.displayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
            this.textureVertexFloatBuffer = this.textureVertexFloatBuffer;
            this.regionTextureRectangleFloatArray = array_N66199: { const array_N66199_array = allocator.alloc(f32, @intCast(8)) catch unreachable; @memset(array_N66199_array, 0.0); break :array_N66199 array_N66199_array; };
            this.regionTextureVertexFloatBuffer = Inheritance.upcast(?*FloatBuffer, Inheritance.receiverOf(Inheritance.call(Inheritance.callStatic(ByteBuffer, "allocateDirect", .{ 4 * 4 * 2 }).?, "order", .{ ByteOrder.nativeOrder() }).?, "asFloatBuffer").asFloatBuffer());
            this.regionRectangleFloatArray = @constCast(&[_]f32{ 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0 })[0..];
            this.regionRectangleVertexFloatBuffer = Inheritance.upcast(?*FloatBuffer, Inheritance.receiverOf(Inheritance.call(Inheritance.callStatic(ByteBuffer, "allocateDirect", .{ 4 * 4 * 3 }).?, "order", .{ ByteOrder.nativeOrder() }).?, "asFloatBuffer").asFloatBuffer());
            this.openGLESImageProperties = Inheritance.fieldPointer(this, "openGLESImageProperties").*;
            Inheritance.bindOverrides(this);
            return this;
        }
        

        pub fn drawRegion(jself: *Self1, gl: ?*GL10, viewHeight: i32, x_src: f32, y_src: f32, width: f32, height: f32, x: i32, y: i32, z: i32) void {
            const self = jself.jouter.?;
            _ = &self;
            _ = &jself;
            _ = z;
            const imageWidth: i32 = Inheritance.receiver(self, "getWidth").getWidth();
            const imageHeight: i32 = Inheritance.receiver(self, "getHeight").getHeight();
            jself.regionRectangleFloatArray[@intCast(7)] = Inheritance.number(f32, viewHeight);
            jself.regionRectangleFloatArray[@intCast(1)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(1)]), Inheritance.arithmetic(.subtract, jself.regionRectangleFloatArray[@intCast(7)], height));
            jself.regionRectangleFloatArray[@intCast(3)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(3)]), width);
            jself.regionRectangleFloatArray[@intCast(4)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(4)]), jself.regionRectangleFloatArray[@intCast(1)]);
            jself.regionRectangleFloatArray[@intCast(9)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(9)]), jself.regionRectangleFloatArray[@intCast(3)]);
            jself.regionRectangleFloatArray[@intCast(10)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(10)]), jself.regionRectangleFloatArray[@intCast(7)]);
            jself.regionTextureRectangleFloatArray[@intCast(0)] = Inheritance.upcast(@TypeOf(jself.regionTextureRectangleFloatArray[@intCast(0)]), Inheritance.divide(x_src, imageWidth));
            jself.regionTextureRectangleFloatArray[@intCast(1)] = Inheritance.upcast(@TypeOf(jself.regionTextureRectangleFloatArray[@intCast(1)]), Inheritance.divide((y_src + height), imageHeight));
            jself.regionTextureRectangleFloatArray[@intCast(2)] = Inheritance.upcast(@TypeOf(jself.regionTextureRectangleFloatArray[@intCast(2)]), Inheritance.divide((x_src + width), imageWidth));
            jself.regionTextureRectangleFloatArray[@intCast(3)] = Inheritance.upcast(@TypeOf(jself.regionTextureRectangleFloatArray[@intCast(3)]), jself.regionTextureRectangleFloatArray[@intCast(1)]);
            jself.regionTextureRectangleFloatArray[@intCast(4)] = Inheritance.upcast(@TypeOf(jself.regionTextureRectangleFloatArray[@intCast(4)]), jself.regionTextureRectangleFloatArray[@intCast(0)]);
            jself.regionTextureRectangleFloatArray[@intCast(5)] = Inheritance.upcast(@TypeOf(jself.regionTextureRectangleFloatArray[@intCast(5)]), Inheritance.divide(y_src, imageHeight));
            jself.regionTextureRectangleFloatArray[@intCast(6)] = Inheritance.upcast(@TypeOf(jself.regionTextureRectangleFloatArray[@intCast(6)]), jself.regionTextureRectangleFloatArray[@intCast(2)]);
            jself.regionTextureRectangleFloatArray[@intCast(7)] = Inheritance.upcast(@TypeOf(jself.regionTextureRectangleFloatArray[@intCast(7)]), jself.regionTextureRectangleFloatArray[@intCast(5)]);
            const u_center: f32 = Inheritance.divide(Inheritance.number(f32, (Inheritance.plus(jself.regionTextureRectangleFloatArray[@intCast(0)], jself.regionTextureRectangleFloatArray[@intCast(2)]))), 2.0);
            const v_center: f32 = Inheritance.divide(Inheritance.number(f32, (Inheritance.plus(jself.regionTextureRectangleFloatArray[@intCast(5)], jself.regionTextureRectangleFloatArray[@intCast(1)]))), 2.0);
            _ = Inheritance.call(jself.glUtil.?, "rotateUVs", .{ jself.regionTextureRectangleFloatArray, Inheritance.number(f32, -Inheritance.fieldPointer(jself.openGLESImageProperties.?, "angle").*), u_center, v_center });
            _ = Inheritance.receiver(gl.?, "glPushMatrix").glPushMatrix();
            const imageProcessor: ?*OpenGLESImageProcessor = Inheritance.fieldPointer(self, "imageProcessor").*;
            _ = Inheritance.call(Inheritance.fieldPointer(self, "openGLESImageTranslate").*.?, "translate", .{ gl, self, Inheritance.number(f32, x), Inheritance.number(f32, -y) });
            _ = Inheritance.call(imageProcessor.?, "scale", .{ gl, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "scaleX").*, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "scaleY").* });
            _ = Inheritance.call(imageProcessor.?, "colorMask", .{ gl, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "redf").*, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "greenf").*, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "bluef").*, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "alphaf").* });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "openGLESImageTranslate").*.?, "translate2", .{ gl, self });
            _ = Inheritance.call(jself.regionRectangleVertexFloatBuffer.?, "put", .{ jself.regionRectangleFloatArray });
            _ = Inheritance.call(jself.glUtil.?, "position", .{ jself.regionRectangleVertexFloatBuffer, 0 });
            _ = Inheritance.call(gl.?, "glVertexPointer", .{ 3, (jclinit_N68170: { Inheritance.clinit(GL10); break :jclinit_N68170 Inheritance.Declaring(GL10, "GL_FLOAT").GL_FLOAT; }), 0, jself.regionRectangleVertexFloatBuffer });
            _ = Inheritance.call(gl.?, "glEnableClientState", .{ (jclinit_N68224: { Inheritance.clinit(GL10); break :jclinit_N68224 Inheritance.Declaring(GL10, "GL_VERTEX_ARRAY").GL_VERTEX_ARRAY; }) });
            _ = Inheritance.call(gl.?, "glEnable", .{ (jclinit_N68263: { Inheritance.clinit(GL10); break :jclinit_N68263 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }) });
            _ = Inheritance.call(gl.?, "glBindTexture", .{ (jclinit_N68302: { Inheritance.clinit(GL10); break :jclinit_N68302 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }), Inheritance.fieldPointer(jself.openGLESImageProperties.?, "textureID").* });
            _ = Inheritance.call(gl.?, "glEnableClientState", .{ (jclinit_N68360: { Inheritance.clinit(GL10); break :jclinit_N68360 Inheritance.Declaring(GL10, "GL_TEXTURE_COORD_ARRAY").GL_TEXTURE_COORD_ARRAY; }) });
            _ = Inheritance.call(jself.regionTextureVertexFloatBuffer.?, "put", .{ jself.regionTextureRectangleFloatArray });
            _ = Inheritance.call(jself.glUtil.?, "position", .{ jself.regionTextureVertexFloatBuffer, 0 });
            _ = Inheritance.call(gl.?, "glTexCoordPointer", .{ 2, (jclinit_N68481: { Inheritance.clinit(GL10); break :jclinit_N68481 Inheritance.Declaring(GL10, "GL_FLOAT").GL_FLOAT; }), 0, jself.regionTextureVertexFloatBuffer });
            _ = Inheritance.call(gl.?, "glDrawArrays", .{ (jclinit_N68535: { Inheritance.clinit(GL10); break :jclinit_N68535 Inheritance.Declaring(GL10, "GL_TRIANGLE_STRIP").GL_TRIANGLE_STRIP; }), 0, 4 });
            _ = Inheritance.call(gl.?, "glDisableClientState", .{ (jclinit_N68586: { Inheritance.clinit(GL10); break :jclinit_N68586 Inheritance.Declaring(GL10, "GL_VERTEX_ARRAY").GL_VERTEX_ARRAY; }) });
            _ = Inheritance.call(gl.?, "glDisableClientState", .{ (jclinit_N68625: { Inheritance.clinit(GL10); break :jclinit_N68625 Inheritance.Declaring(GL10, "GL_TEXTURE_COORD_ARRAY").GL_TEXTURE_COORD_ARRAY; }) });
            _ = Inheritance.call(gl.?, "glDisable", .{ (jclinit_N68664: { Inheritance.clinit(GL10); break :jclinit_N68664 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }) });
            _ = Inheritance.receiver(gl.?, "glPopMatrix").glPopMatrix();
        }
        

        pub fn draw(jself: *Self1, gl: ?*GL10, x: i32, y: i32, z: i32) void {
            const self = jself.jouter.?;
            _ = &self;
            _ = &jself;
            _ = z;
            const width: i32 = Inheritance.receiver(self, "getWidth").getWidth();
            const height: i32 = Inheritance.receiver(self, "getHeight").getHeight();
            jself.regionRectangleFloatArray[@intCast(7)] = Inheritance.number(f32, jself.displayInfoSingleton.?.getLastHeight());
            jself.regionRectangleFloatArray[@intCast(1)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(1)]), Inheritance.arithmetic(.subtract, jself.regionRectangleFloatArray[@intCast(7)], height));
            jself.regionRectangleFloatArray[@intCast(3)] = @as(f32, @floatFromInt(width));
            jself.regionRectangleFloatArray[@intCast(4)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(4)]), jself.regionRectangleFloatArray[@intCast(1)]);
            jself.regionRectangleFloatArray[@intCast(9)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(9)]), jself.regionRectangleFloatArray[@intCast(3)]);
            jself.regionRectangleFloatArray[@intCast(10)] = Inheritance.upcast(@TypeOf(jself.regionRectangleFloatArray[@intCast(10)]), jself.regionRectangleFloatArray[@intCast(7)]);
            jself.regionTextureRectangleFloatArray[@intCast(0)] = 0.0;
            jself.regionTextureRectangleFloatArray[@intCast(1)] = 1.0;
            jself.regionTextureRectangleFloatArray[@intCast(2)] = 1.0;
            jself.regionTextureRectangleFloatArray[@intCast(3)] = 1.0;
            jself.regionTextureRectangleFloatArray[@intCast(4)] = 0.0;
            jself.regionTextureRectangleFloatArray[@intCast(5)] = 0.0;
            jself.regionTextureRectangleFloatArray[@intCast(6)] = 1.0;
            jself.regionTextureRectangleFloatArray[@intCast(7)] = 0.0;
            _ = Inheritance.receiver(gl.?, "glPushMatrix").glPushMatrix();
            _ = Inheritance.call(Inheritance.fieldPointer(self, "openGLESImageTranslate").*.?, "translate", .{ gl, self, Inheritance.number(f32, x), Inheritance.number(f32, -y) });
            const imageProcessor: ?*OpenGLESImageProcessor = Inheritance.fieldPointer(self, "imageProcessor").*;
            _ = Inheritance.call(imageProcessor.?, "scale", .{ gl, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "scaleX").*, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "scaleY").* });
            _ = Inheritance.call(imageProcessor.?, "colorMask", .{ gl, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "redf").*, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "greenf").*, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "bluef").*, Inheritance.fieldPointer(jself.openGLESImageProperties.?, "alphaf").* });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "openGLESImageTranslate").*.?, "translate2", .{ gl, self });
            _ = Inheritance.call(jself.regionRectangleVertexFloatBuffer.?, "put", .{ jself.regionRectangleFloatArray });
            _ = Inheritance.call(jself.glUtil.?, "position", .{ jself.regionRectangleVertexFloatBuffer, 0 });
            _ = Inheritance.call(gl.?, "glVertexPointer", .{ 3, (jclinit_N70081: { Inheritance.clinit(GL10); break :jclinit_N70081 Inheritance.Declaring(GL10, "GL_FLOAT").GL_FLOAT; }), 0, jself.regionRectangleVertexFloatBuffer });
            _ = Inheritance.call(gl.?, "glEnableClientState", .{ (jclinit_N70135: { Inheritance.clinit(GL10); break :jclinit_N70135 Inheritance.Declaring(GL10, "GL_VERTEX_ARRAY").GL_VERTEX_ARRAY; }) });
            _ = Inheritance.call(gl.?, "glEnable", .{ (jclinit_N70174: { Inheritance.clinit(GL10); break :jclinit_N70174 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }) });
            _ = Inheritance.call(gl.?, "glBindTexture", .{ (jclinit_N70213: { Inheritance.clinit(GL10); break :jclinit_N70213 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }), Inheritance.fieldPointer(jself.openGLESImageProperties.?, "textureID").* });
            _ = Inheritance.call(gl.?, "glEnableClientState", .{ (jclinit_N70271: { Inheritance.clinit(GL10); break :jclinit_N70271 Inheritance.Declaring(GL10, "GL_TEXTURE_COORD_ARRAY").GL_TEXTURE_COORD_ARRAY; }) });
            _ = Inheritance.call(jself.glUtil.?, "rotateUVs", .{ jself.regionTextureRectangleFloatArray, Inheritance.number(f32, -Inheritance.fieldPointer(jself.openGLESImageProperties.?, "angle").*), 0.5, 0.5 });
            _ = Inheritance.call(jself.glUtil.?, "position", .{ jself.textureVertexFloatBuffer, 0 });
            _ = Inheritance.call(jself.textureVertexFloatBuffer.?, "put", .{ jself.regionTextureRectangleFloatArray });
            _ = Inheritance.call(jself.glUtil.?, "position", .{ jself.textureVertexFloatBuffer, 0 });
            _ = Inheritance.call(gl.?, "glTexCoordPointer", .{ 2, (jclinit_N70510: { Inheritance.clinit(GL10); break :jclinit_N70510 Inheritance.Declaring(GL10, "GL_FLOAT").GL_FLOAT; }), 0, jself.textureVertexFloatBuffer });
            _ = Inheritance.call(gl.?, "glDrawArrays", .{ (jclinit_N70564: { Inheritance.clinit(GL10); break :jclinit_N70564 Inheritance.Declaring(GL10, "GL_TRIANGLE_STRIP").GL_TRIANGLE_STRIP; }), 0, 4 });
            _ = Inheritance.call(gl.?, "glDisableClientState", .{ (jclinit_N70615: { Inheritance.clinit(GL10); break :jclinit_N70615 Inheritance.Declaring(GL10, "GL_VERTEX_ARRAY").GL_VERTEX_ARRAY; }) });
            _ = Inheritance.call(gl.?, "glDisableClientState", .{ (jclinit_N70654: { Inheritance.clinit(GL10); break :jclinit_N70654 Inheritance.Declaring(GL10, "GL_TEXTURE_COORD_ARRAY").GL_TEXTURE_COORD_ARRAY; }) });
            _ = Inheritance.call(gl.?, "glDisable", .{ (jclinit_N70693: { Inheritance.clinit(GL10); break :jclinit_N70693 Inheritance.Declaring(GL10, "GL_TEXTURE_2D").GL_TEXTURE_2D; }) });
            _ = Inheritance.receiver(gl.?, "glPopMatrix").glPopMatrix();
        }
    };
};

