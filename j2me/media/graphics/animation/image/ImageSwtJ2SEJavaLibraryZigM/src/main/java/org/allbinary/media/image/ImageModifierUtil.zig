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
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const ModifierOpenGLESImageProcessor = @import("org/allbinary/image/opengles/ModifierOpenGLESImageProcessor.zig").ModifierOpenGLESImageProcessor;
const OpenGLESImage = @import("org/allbinary/image/opengles/OpenGLESImage.zig").OpenGLESImage;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const ImageData = @import("org/eclipse/swt/graphics/ImageData.zig").ImageData;
const SwtImmutableImage = @import("org/microemu/device/swt/SwtImmutableImage.zig").SwtImmutableImage;
const SwtMutableImage = @import("org/microemu/device/swt/SwtMutableImage.zig").SwtMutableImage;
const org_eclipse_swt_graphics_Image = @import("org/eclipse/swt/graphics/Image.zig").Image;
const ImageCopyUtil = @import("org/allbinary/media/image/ImageCopyUtil.zig").ImageCopyUtil;
const SwtOpenGLESImageBridge = @import("org/allbinary/media/image/SwtOpenGLESImageBridge.zig").SwtOpenGLESImageBridge;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageModifierUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.ImageModifierUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    imageCopyUtil: ?*ImageCopyUtil = null,
    features: ?*Features = null,
    var instance: ?*ImageModifierUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ImageModifierUtil.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.imageCopyUtil = Inheritance.upcast(?*ImageCopyUtil, ImageCopyUtil.getInstance());
        this.features = Inheritance.upcast(?*Features, Features.getInstance());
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
    

    pub fn getInstanceOrCreate() ?*ImageModifierUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ImageModifierUtil, Inheritance.upcast(?*ImageModifierUtil, ImageModifierUtil.instance));
    }
    

    pub fn setBasicColorP(self: *Self, basicColor: ?*BasicColor) void {
        _ = basicColor;
        _ = &self;
    }
    

    pub fn setColor(self: *Self, unusedOriginalImage: ?*Image, image: ?*Image, imageIndex: i32, basicColor: ?*BasicColor) void {
        _ = unusedOriginalImage;
        _ = imageIndex;
        _ = &self;
        var newBufferedImage: ?*org_eclipse_swt_graphics_Image = null;
        if (Inheritance.call(image.?, "isMutable", .{  })) {
            const swtImage: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, image));
            newBufferedImage = Inheritance.upcast(@TypeOf(newBufferedImage), Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(swtImage.?, "getImage", .{  })));
        } else {
            const swtImage: ?*SwtImmutableImage = Inheritance.upcast(?*SwtImmutableImage, Inheritance.cast(?*SwtImmutableImage, image));
            newBufferedImage = Inheritance.upcast(@TypeOf(newBufferedImage), Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(swtImage.?, "getImage", .{  })));
        }
        const r: i16 = Inheritance.fieldPointer(basicColor.?, "red").*;
        const g: i16 = Inheritance.fieldPointer(basicColor.?, "green").*;
        const b: i16 = Inheritance.fieldPointer(basicColor.?, "blue").*;
        const width: i32 = Inheritance.call(image.?, "getWidth", .{  });
        const height: i32 = Inheritance.call(image.?, "getHeight", .{  });
        const imageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(newBufferedImage.?, "getImageData", .{  }));
        if (Inheritance.fieldPointer(imageData.?, "depth").* == 24) {
            var rx: i32 = 0;
            var gx: i32 = 0;
            var bx: i32 = 0;
            var index3: i32 = 0;
            {
                var index: i32 = 0;
                while (index < width) : (index += 1) {
                {
                    var index2: i32 = 0;
                    while (index2 < height) : (index2 += 1) {
                    index3 = (Inheritance.arithmetic(.multiply, index2, Inheritance.fieldPointer(imageData.?, "bytesPerLine").*)) + (index * 4);
                    rx = (Inheritance.promote(Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index3)]) & 0xFF) << @intCast(16);
                    gx = (Inheritance.promote(Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index3 + 1)]) & 0xFF) << @intCast(8);
                    bx = (Inheritance.promote(Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index3 + 2)]) & 0xFF);
                    if (rx != 0 or gx != 0 or bx != 0) {
                        Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index3)] = Inheritance.number(i8, r);
                        Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index3 + 1)] = Inheritance.number(i8, g);
                        Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index3 + 2)] = Inheritance.number(i8, b);
                    }
                    }
                }
                }
            }
        }
    }
    

    pub fn changeColor(self: *Self, unusedOriginalImage: ?*Image, image: ?*Image, imageIndex: i32, basicColor: ?*BasicColor) void {
        _ = unusedOriginalImage;
        _ = imageIndex;
        if (Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
            if (Inheritance.arithmetic(.greater_equal, Inheritance.call(image.?, "getType", .{  }), (jclinit_N67929: { Inheritance.clinit(OpenGLESImage); break :jclinit_N67929 Inheritance.Declaring(OpenGLESImage, "TYPE").TYPE; }))) {
                const openGLESImage: ?*OpenGLESImage = Inheritance.upcast(?*OpenGLESImage, Inheritance.callStatic(SwtOpenGLESImageBridge, "getOpenGLESImage", .{ image }));
                Inheritance.fieldPointer(openGLESImage.?, "imageProcessor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImage.?, "imageProcessor").*), ModifierOpenGLESImageProcessor.getInstance());
                Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "redf").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "redf").*), Inheritance.call(basicColor.?, "getRedComponent", .{  }));
                Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "greenf").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "greenf").*), Inheritance.call(basicColor.?, "getGreenComponent", .{  }));
                Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "bluef").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "bluef").*), Inheritance.call(basicColor.?, "getBlueComponent", .{  }));
                return;
            }
        }
        var newBufferedImage: ?*org_eclipse_swt_graphics_Image = null;
        if (Inheritance.call(image.?, "isMutable", .{  })) {
            const swtImage: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, image));
            newBufferedImage = Inheritance.upcast(@TypeOf(newBufferedImage), Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(swtImage.?, "getImage", .{  })));
        } else {
            const swtImage: ?*SwtImmutableImage = Inheritance.upcast(?*SwtImmutableImage, Inheritance.cast(?*SwtImmutableImage, image));
            newBufferedImage = Inheritance.upcast(@TypeOf(newBufferedImage), Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(swtImage.?, "getImage", .{  })));
        }
        const MAX: f32 = 255.0;
        const r: f32 = (Inheritance.number(f32, Inheritance.fieldPointer(basicColor.?, "red").*)) / MAX;
        const g: f32 = (Inheritance.number(f32, Inheritance.fieldPointer(basicColor.?, "green").*)) / MAX;
        const b: f32 = (Inheritance.number(f32, Inheritance.fieldPointer(basicColor.?, "blue").*)) / MAX;
        var rx: i32 = 0;
        var gx: i32 = 0;
        var bx: i32 = 0;
        const imageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(newBufferedImage.?, "getImageData", .{  }));
        if (Inheritance.fieldPointer(imageData.?, "depth").* == 24) {
            const size: i32 = @as(i32, @intCast(Inheritance.fieldPointer(imageData.?, "data").*.len));
            {
                var index: i32 = 0;
                while (index < size) : (index += 4) {
                rx = (Inheritance.promote(Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index)]) & 0xFF) << @intCast(16);
                gx = (Inheritance.promote(Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index + 1)]) & 0xFF) << @intCast(8);
                bx = (Inheritance.promote(Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index + 2)]) & 0xFF);
                rx = @as(i32, @intFromFloat(@as(f32, @floatFromInt(rx)) * r));
                gx = @as(i32, @intFromFloat(@as(f32, @floatFromInt(gx)) * g));
                bx = @as(i32, @intFromFloat(@as(f32, @floatFromInt(bx)) * b));
                Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index)] = Inheritance.number(i8, rx);
                Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index + 1)] = Inheritance.number(i8, gx);
                Inheritance.fieldPointer(imageData.?, "data").*[@intCast(index + 2)] = Inheritance.number(i8, bx);
                }
            }
        }
    }
    

    pub fn setAlpha(self: *Self, unusedOriginalImage: ?*Image, image: ?*Image, imageIndex: i32, alphaInt: i32) void {
        _ = unusedOriginalImage;
        _ = imageIndex;
        if (Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
            if (Inheritance.arithmetic(.greater_equal, Inheritance.call(image.?, "getType", .{  }), (jclinit_N69781: { Inheritance.clinit(OpenGLESImage); break :jclinit_N69781 Inheritance.Declaring(OpenGLESImage, "TYPE").TYPE; }))) {
                const openGLESImage: ?*OpenGLESImage = Inheritance.upcast(?*OpenGLESImage, Inheritance.callStatic(SwtOpenGLESImageBridge, "getOpenGLESImage", .{ image }));
                Inheritance.fieldPointer(openGLESImage.?, "imageProcessor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImage.?, "imageProcessor").*), ModifierOpenGLESImageProcessor.getInstance());
                Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "alphaf").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "alphaf").*), (@as(f32, @floatFromInt(alphaInt))) / 255.0);
                return;
            }
        }
        _ = Inheritance.call(self, "setAlphaSWT", .{ image, alphaInt });
    }
    

    pub fn setAlphaSWT(self: *Self, image: ?*Image, alphaInt: i32) void {
        _ = &self;
        const alpha: i8 = Inheritance.number(i8, alphaInt);
        var newBufferedImage: ?*org_eclipse_swt_graphics_Image = null;
        if (Inheritance.call(image.?, "isMutable", .{  })) {
            const swtImage: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, image));
            newBufferedImage = Inheritance.upcast(@TypeOf(newBufferedImage), Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(swtImage.?, "getImage", .{  })));
        } else {
            const swtImage: ?*SwtImmutableImage = Inheritance.upcast(?*SwtImmutableImage, Inheritance.cast(?*SwtImmutableImage, image));
            newBufferedImage = Inheritance.upcast(@TypeOf(newBufferedImage), Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(swtImage.?, "getImage", .{  })));
        }
        Inheritance.fieldPointer(Inheritance.call(newBufferedImage.?, "getImageData", .{  }).?, "alpha").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.call(newBufferedImage.?, "getImageData", .{  }).?, "alpha").*), alpha);
    }
    

    pub fn getImageArray(self: *Self, originalImageArray: []?*Image) []?*Image {
        { // try
            const newImageArray: []?*Image = array_N70667: { const array_N70667_array = Inheritance.allocateArray(?*Image, @intCast(@as(i32, @intCast(originalImageArray.len)))) catch unreachable; @memset(array_N70667_array, null); break :array_N70667 array_N70667_array; };
            const size: i32 = @as(i32, @intCast(newImageArray.len));
            var originalImage: ?*Image = null;
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                originalImage = Inheritance.upcast(@TypeOf(originalImage), originalImageArray[@intCast(index)]);
                const image: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(self.imageCopyUtil.?, "createImage", .{ originalImage }));
                newImageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(newImageArray[@intCast(index)]), image);
                }
            }
            return newImageArray;
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, String.literal("getImageArray"), e });
//             return originalImageArray;
    }
    

    pub fn handleImage(self: *Self, imageArray: []?*Image, index: i32, image: ?*Image) void {
        _ = imageArray;
        _ = index;
        _ = image;
        _ = &self;
    }
    

    pub fn reset(self: *Self) void {
        _ = &self;
    }
};

