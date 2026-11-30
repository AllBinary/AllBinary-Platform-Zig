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
const CanvasImage = @import("playn/core/CanvasImage.zig").CanvasImage;
const CanvasSurface = @import("playn/core/CanvasSurface.zig").CanvasSurface;
const playn_core_Image = @import("playn/core/Image.zig").Image;
const ImageCreationUtil = @import("org/allbinary/media/image/ImageCreationUtil.zig").ImageCreationUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageRotationUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.ImageRotationUtil";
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
    }
    

    pub fn rotateImage(self: *Self, originalImage: ?*Image, image: ?*Image, totalAngle: i32) ?*Image {
        if (image.?.isMutable()) {
            const htmlImage: ?*PlaynMutableImage = Inheritance.upcast(?*PlaynMutableImage, Inheritance.cast(?*PlaynMutableImage, image));
            const canvasImage: ?*CanvasImage = Inheritance.upcast(?*CanvasImage, Inheritance.cast(?*CanvasImage, htmlImage.?.getImage()));
            const canvasSurface: ?*CanvasSurface = Inheritance.upcast(?*CanvasSurface, Inheritance.call(htmlImage.?, "getCanvasSurface", .{ canvasImage }));
            _ = Inheritance.call(canvasSurface.?, "translate", .{ Inheritance.divide(originalImage.?.getWidth(), 2), Inheritance.divide(originalImage.?.getHeight(), 2) });
            const image2: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(self, "rotateImageCanvasSurface", .{ originalImage, image, canvasSurface, totalAngle }));
            _ = Inheritance.call(self, "drawImage", .{ originalImage, image, canvasSurface });
            return Inheritance.upcast(?*Image, image2);
        } else {
            return null;
        }
    }
    

    pub fn rotateImageCanvasSurfaceClear(self: *Self, originalImage: ?*Image, image: ?*Image, canvasSurface: ?*CanvasSurface, totalAngle: i32) ?*Image {
        if (image.?.isMutable()) {
            _ = Inheritance.call(canvasSurface.?, "translate", .{ Inheritance.divide(-originalImage.?.getWidth(), 2), Inheritance.divide(-originalImage.?.getHeight(), 2) });
            _ = canvasSurface.?.clear();
            _ = Inheritance.call(canvasSurface.?, "translate", .{ Inheritance.divide(originalImage.?.getWidth(), 2), Inheritance.divide(originalImage.?.getHeight(), 2) });
            return Inheritance.upcast(?*Image, Inheritance.call(self, "rotateImageCanvasSurface", .{ originalImage, image, canvasSurface, totalAngle }));
        } else {
            return null;
        }
    }
    

    pub fn rotateImageCanvasSurface(self: *Self, originalImage: ?*Image, image: ?*Image, canvasSurface: ?*CanvasSurface, totalAngle: i32) ?*Image {
        _ = originalImage;
        _ = &self;
        if (image.?.isMutable()) {
            _ = Inheritance.call(canvasSurface.?, "rotate", .{ Inheritance.number(f32, std.math.degreesToRadians(totalAngle)) });
            return Inheritance.upcast(?*Image, image);
        } else {
            return null;
        }
    }
    

    pub fn drawImage(self: *Self, originalImage: ?*Image, image: ?*Image, canvasSurface: ?*CanvasSurface) void {
        _ = image;
        _ = &self;
        var originalPlayNImage: ?*playn_core_Image = null;
        if (originalImage.?.isMutable()) {
            const originalHTMLImage: ?*PlaynMutableImage = Inheritance.upcast(?*PlaynMutableImage, Inheritance.cast(?*PlaynMutableImage, originalImage));
            originalPlayNImage = Inheritance.upcast(@TypeOf(originalPlayNImage), Inheritance.cast(?*playn_core_Image, originalHTMLImage.?.getImage()));
        } else {
            const originalHTMLImage: ?*PlaynImmutableImage = Inheritance.upcast(?*PlaynImmutableImage, Inheritance.cast(?*PlaynImmutableImage, originalImage));
            originalPlayNImage = Inheritance.upcast(@TypeOf(originalPlayNImage), Inheritance.cast(?*playn_core_Image, originalHTMLImage.?.getImage()));
        }
        _ = Inheritance.call(canvasSurface.?, "drawImage", .{ originalPlayNImage, Inheritance.divide(-originalImage.?.getWidth(), 2), Inheritance.divide(-originalImage.?.getHeight(), 2) });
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

