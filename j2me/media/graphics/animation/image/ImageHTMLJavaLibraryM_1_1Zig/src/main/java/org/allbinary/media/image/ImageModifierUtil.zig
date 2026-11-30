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
// package org.allbinary.media.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const Anchor = @import("org/allbinary/graphics/Anchor.zig").Anchor;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const PlaynImage = @import("org/microemu/device/playn/PlaynImage.zig").PlaynImage;
const ResourceCallbackStrings = @import("org/microemu/device/ResourceCallbackStrings.zig").ResourceCallbackStrings;
const Canvas = @import("playn/core/Canvas.zig").Canvas;
const CanvasImage = @import("playn/core/CanvasImage.zig").CanvasImage;
const Callback = @import("playn/core/util/Callback.zig").Callback;
const playn_core_Image = @import("playn/core/Image.zig").Image;
const Throwable = @import("java/lang/Throwable.zig").Throwable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageModifierUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.ImageModifierUtil";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    resourceCallbackStrings: ?*ResourceCallbackStrings = null,
    alphaArray: []bool = &.{},

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.resourceCallbackStrings = Inheritance.upcast(?*ResourceCallbackStrings, ResourceCallbackStrings.getInstance());
        this.alphaArray = &.{};
    }

    pub fn create() *Self {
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
    

    pub fn getInstanceOrCreate() ?*ImageModifierUtil {
        return ImageModifierUtil.create();
    }
    

    pub fn setColor(self: *Self, unusedOriginalImage: ?*Image, image: ?*Image, imageIndex: i32, basicColor: ?*BasicColor) void {
        _ = unusedOriginalImage;
        _ = image;
        _ = imageIndex;
        _ = basicColor;
        _ = &self;
    }
    

    pub fn changeColor(self: *Self, unusedOriginalImage: ?*Image, image: ?*Image, imageIndex: i32, basicColor: ?*BasicColor) void {
        _ = unusedOriginalImage;
        _ = image;
        _ = imageIndex;
        _ = basicColor;
        _ = &self;
    }
    

    pub fn setAlpha(self: *Self, originalImage: ?*Image, image: ?*Image, imageIndex: i32, alpha: i32) void {
        const alphaF: f32 = @as(f32, @floatFromInt(alpha));
        const alphaFloat: f32 = alphaF / 255.0;
        _ = Inheritance.call(self, "setAlphaF", .{ originalImage, image, imageIndex, alphaFloat });
    }
    

    pub fn setAlphaF(self: *Self, originalImage: ?*Image, image: ?*Image, imageIndex: i32, alpha: f32) void {
        if (self.alphaArray[@intCast(imageIndex)]) {
            self.alphaArray[@intCast(imageIndex)] = false;
            _ = Inheritance.call(self, "setAlpha2", .{ originalImage, image, imageIndex, alpha });
        }
    }
    

    pub fn setAlpha2(self: *Self, originalImage: ?*Image, image: ?*Image, imageIndex: i32, alpha: f32) void {
        _ = imageIndex;
        _ = &self;
        const htmlImage: ?*PlaynImage = Inheritance.upcast(?*PlaynImage, Inheritance.cast(?*PlaynImage, image));
        const canvasImage: ?*CanvasImage = Inheritance.upcast(?*CanvasImage, Inheritance.cast(?*CanvasImage, htmlImage.?.getImage()));
        const originalPlaynImage: ?*playn_core_Image = Inheritance.upcast(?*playn_core_Image, Inheritance.cast(?*playn_core_Image, Inheritance.receiverOf((Inheritance.cast(?*PlaynImage, originalImage)).?, "getImage").getImage()));
        const canvas: ?*Canvas = Inheritance.upcast(?*Canvas, canvasImage.?.canvas());
        _ = Inheritance.receiver(canvas.?, "clear").clear();
        _ = Inheritance.call(canvas.?, "setAlpha", .{ alpha });
        _ = Inheritance.call(canvas.?, "drawImage", .{ originalPlaynImage, 0, 0 });
    }
    

    pub fn setAlpha3(self: *Self, image: ?*Image, alpha: f32) void {
        _ = &self;
        const alphaF: f32 = alpha;
        const alphaFloat: f32 = alphaF / 255.0;
        const htmlImage: ?*PlaynImage = Inheritance.upcast(?*PlaynImage, Inheritance.cast(?*PlaynImage, image));
        const canvasImage: ?*CanvasImage = Inheritance.upcast(?*CanvasImage, Inheritance.cast(?*CanvasImage, htmlImage.?.getImage()));
        const canvas: ?*Canvas = Inheritance.upcast(?*Canvas, canvasImage.?.canvas());
        _ = Inheritance.call(canvas.?, "setAlpha", .{ alphaFloat });
    }
    

    pub fn getImageArray(self: *Self, originalImageArray: []?*Image) []?*Image {
        const size: i32 = @as(i32, @intCast(originalImageArray.len));
        self.alphaArray = Inheritance.upcast(@TypeOf(self.alphaArray), array_N67780: { const array_N67780_array = allocator.alloc(bool, @intCast(size)) catch unreachable; @memset(array_N67780_array, false); break :array_N67780 array_N67780_array; });
        const imageArray: []?*Image = array_N67823: { const array_N67823_array = allocator.alloc(?*Image, @intCast(size)) catch unreachable; @memset(array_N67823_array, null); break :array_N67823 array_N67823_array; };
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            imageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(imageArray[@intCast(index)]), originalImageArray[@intCast(index)]);
            _ = Inheritance.call(self, "handleImage", .{ imageArray, index, originalImageArray[@intCast(index)] });
            }
        }
        return imageArray;
    }
    

    pub fn handleImage(self: *Self, imageArray: []?*Image, index: i32, image: ?*Image) void {
        const image3: ?*playn_core_Image = Inheritance.upcast(?*playn_core_Image, Inheritance.cast(?*playn_core_Image, Inheritance.receiverOf((Inheritance.cast(?*PlaynImage, image)).?, "getImage").getImage()));
        if (!Object.isNull(image3)) {
            if (image3.?.isReady() or Inheritance.arithmetic(.less_equal, Inheritance.plus(image3.?.width(), image3.?.height()), 0) or Object.same(image.?.getName(), Inheritance.fieldPointer(self.resourceCallbackStrings.?, "FROM_DATA").*)) {
                _ = Inheritance.call(self, "copy", .{ imageArray, index, image, image3 });
            } else {
                const callback: ?*Callback = Inheritance.upcast(?*Callback, Anonymous1.create(self, image3, imageArray, index, image));
                _ = Inheritance.call(image3.?, "addCallback", .{ callback });
            }
        } else {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.plus(Inheritance.fieldPointer(self.resourceCallbackStrings.?, "NULL").*, image.?.isMutable()), self, Inheritance.fieldPointer(self.resourceCallbackStrings.?, "HANDLE_IMAGE").* });
        }
    }
    

    pub fn copy(self: *Self, imageArray: []?*Image, index: i32, image: ?*Image, image3: ?*playn_core_Image) void {
        _ = &self;
        { // try
            const image2: ?*Image = Inheritance.upcast(?*Image, Inheritance.callStatic(Image, "createImage", .{ image3.?.width(), image3.?.height() }));
            const graphics: ?*Graphics = Inheritance.upcast(?*Graphics, image2.?.getGraphics());
            _ = Inheritance.call(graphics.?, "drawImage", .{ image, 0, 0, (jclinit_N69384: { Inheritance.clinit(Anchor); break :jclinit_N69384 Inheritance.Declaring(Anchor, "TOP_LEFT").TOP_LEFT; }) });
            imageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(imageArray[@intCast(index)]), image2);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.plus(Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION_LABEL").*, Inheritance.fieldPointer(self.resourceCallbackStrings.?, "DONE").*), self, Inheritance.fieldPointer(self.resourceCallbackStrings.?, "HANDLE_IMAGE").* });
    }
    

    pub fn reset(self: *Self) void {
        const size: i32 = @as(i32, @intCast(self.alphaArray.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            self.alphaArray[@intCast(index)] = true;
            }
        }
    }

    // Java anonymous class body: new Callback() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.image.ImageModifierUtil$1";
        base: Callback = undefined,
        jouter: ?*Self = null,
        jcapture_image3: ?*playn_core_Image = undefined,
        jcapture_imageArray: []?*Image = undefined,
        jcapture_index: i32 = undefined,
        jcapture_image: ?*Image = undefined,

        pub fn create(jouter: ?*Self, jcapture_image3: anytype, jcapture_imageArray: anytype, jcapture_index: anytype, jcapture_image: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_image3 = jcapture_image3;
            this.jcapture_imageArray = jcapture_imageArray;
            this.jcapture_index = jcapture_index;
            this.jcapture_image = jcapture_image;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
                    

                    pub fn onSuccess(jself: *Self1, resource: ?Object) void {
                        const self = jself.jouter.?;
                        _ = &self;
                        _ = &jself;
                        const image3 = jself.jcapture_image3; _ = &image3;
                        const imageArray = jself.jcapture_imageArray; _ = &imageArray;
                        const index = jself.jcapture_index; _ = &index;
                        const image = jself.jcapture_image; _ = &image;
                        _ = resource;
                        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
                        _ = Inheritance.call(logUtil.?, "putF", .{ String.plus(Inheritance.fieldPointer(self.resourceCallbackStrings.?, "DONE").*, image.?.getName()), self, Inheritance.fieldPointer(self.resourceCallbackStrings.?, "HANDLE_IMAGE").* });
                        _ = Inheritance.call(self, "copy", .{ imageArray, index, image, image3 });
                    }
                    

                    pub fn onFailure(jself: *Self1, e: ?anyerror) void {
                        const self = jself.jouter.?;
                        _ = &self;
                        _ = &jself;
                        const image = jself.jcapture_image; _ = &image;
                        _ = e;
                        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
                        _ = Inheritance.call(logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION_LABEL").* }).?, "append", .{ Inheritance.fieldPointer(self.resourceCallbackStrings.?, "ERROR").* }).?, "append", .{ image.?.getName() }))), self, Inheritance.fieldPointer(self.resourceCallbackStrings.?, "HANDLE_IMAGE").* });
                    }
    };
};

