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
// package org.allbinary.media.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const PlaynImmutableImage = @import("org/microemu/device/playn/PlaynImmutableImage.zig").PlaynImmutableImage;
const PlaynMutableImage = @import("org/microemu/device/playn/PlaynMutableImage.zig").PlaynMutableImage;
const Canvas = @import("playn/core/Canvas.zig").Canvas;
const CoreImage = @import("playn/core/CoreImage.zig").CoreImage;
const ImageImpl = @import("playn/core/ImageImpl.zig").ImageImpl;
const HTMLPlaynUtil = @import("playn/html/HTMLPlaynUtil.zig").HTMLPlaynUtil;
const ImageCreationUtil = @import("org/allbinary/media/image/ImageCreationUtil.zig").ImageCreationUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageRotationUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.ImageRotationUtil";
    playnUtil: ?*HTMLPlaynUtil = null,
    var instance: ?*ImageRotationUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ImageRotationUtil.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.playnUtil = Inheritance.upcast(?*HTMLPlaynUtil, HTMLPlaynUtil.getInstance());
    }
    

    pub fn getInstance() ?*ImageRotationUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ImageRotationUtil, Inheritance.upcast(?*ImageRotationUtil, ImageRotationUtil.instance));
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
    

    pub fn rotateImage(self: *Self, originalImage: ?*Image, image: ?*Image, totalAngle: i32) ?*Image {
        if (image.?.isMutable()) {
            const htmlImage: ?*PlaynMutableImage = Inheritance.upcast(?*PlaynMutableImage, Inheritance.cast(?*PlaynMutableImage, image));
            const canvasImage: ?*ImageImpl = Inheritance.upcast(?*ImageImpl, Inheritance.cast(?*ImageImpl, htmlImage.?.getImage()));
            const canvas: ?*Canvas = Inheritance.upcast(?*Canvas, Inheritance.call(self.playnUtil.?, "getCanvas", .{ canvasImage }));
            _ = Inheritance.receiver(canvas.?, "save").save();
            _ = Inheritance.receiver(canvas.?, "clear").clear();
            _ = Inheritance.call(canvas.?, "translate", .{ Inheritance.divide(originalImage.?.getWidth(), 2), Inheritance.divide(originalImage.?.getHeight(), 2) });
            const image2: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(self, "rotateImageCanvasSurface", .{ originalImage, image, canvas, totalAngle }));
            _ = Inheritance.call(self, "drawImage", .{ originalImage, image, canvas });
            _ = Inheritance.receiver(canvas.?, "restore").restore();
            return Inheritance.upcast(?*Image, image2);
        } else {
            return null;
        }
    }
    

    pub fn rotateImageCanvasSurfaceClear(self: *Self, originalImage: ?*Image, image: ?*Image, canvasSurface: ?*Canvas, totalAngle: i32) ?*Image {
        if (image.?.isMutable()) {
            _ = Inheritance.call(canvasSurface.?, "translate", .{ Inheritance.divide(-originalImage.?.getWidth(), 2), Inheritance.divide(-originalImage.?.getHeight(), 2) });
            _ = Inheritance.receiver(canvasSurface.?, "clear").clear();
            _ = Inheritance.call(canvasSurface.?, "translate", .{ Inheritance.divide(originalImage.?.getWidth(), 2), Inheritance.divide(originalImage.?.getHeight(), 2) });
            return Inheritance.upcast(?*Image, Inheritance.call(self, "rotateImageCanvasSurface", .{ originalImage, image, canvasSurface, totalAngle }));
        } else {
            return null;
        }
    }
    

    pub fn rotateImageCanvasSurface(self: *Self, originalImage: ?*Image, image: ?*Image, canvasSurface: ?*Canvas, totalAngle: i32) ?*Image {
        _ = originalImage;
        _ = &self;
        if (image.?.isMutable()) {
            _ = Inheritance.call(canvasSurface.?, "rotate", .{ Inheritance.number(f32, std.math.degreesToRadians(totalAngle)) });
            return Inheritance.upcast(?*Image, image);
        } else {
            return null;
        }
    }
    

    pub fn drawImage(self: *Self, originalImage: ?*Image, image: ?*Image, canvasSurface: ?*Canvas) void {
        _ = image;
        _ = &self;
        var originalPlayNImage: ?*CoreImage = null;
        if (originalImage.?.isMutable()) {
            const originalHTMLImage: ?*PlaynMutableImage = Inheritance.upcast(?*PlaynMutableImage, Inheritance.cast(?*PlaynMutableImage, originalImage));
            originalPlayNImage = Inheritance.upcast(@TypeOf(originalPlayNImage), Inheritance.cast(?*CoreImage, originalHTMLImage.?.getImage()));
        } else {
            const originalHTMLImage: ?*PlaynImmutableImage = Inheritance.upcast(?*PlaynImmutableImage, Inheritance.cast(?*PlaynImmutableImage, originalImage));
            originalPlayNImage = Inheritance.upcast(@TypeOf(originalPlayNImage), Inheritance.cast(?*CoreImage, originalHTMLImage.?.getImage()));
        }
        _ = Inheritance.call(canvasSurface.?, "draw", .{ originalPlayNImage, Inheritance.divide(-originalImage.?.getWidth(), 2), Inheritance.divide(-originalImage.?.getHeight(), 2) });
    }
    

    // throws Exception
    pub fn createRotatedImage(self: *Self, originalImage: ?*Image, rotationInDegrees: i32) ?*Image {
        const image: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(ImageCreationUtil.getInstance().?, "createImageWH", .{ originalImage.?.getWidth(), originalImage.?.getHeight() }));
        const rotatedImage: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(self, "rotateImage", .{ originalImage, image, rotationInDegrees }));
        if (Object.isNull(rotatedImage)) {
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Not Mutable") }; break :exception error.Exception; }});
        }
        return Inheritance.upcast(?*Image, rotatedImage);
    }
};

