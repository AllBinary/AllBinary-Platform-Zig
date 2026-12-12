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
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const OpenGLESImage = @import("org/allbinary/image/opengles/OpenGLESImage.zig").OpenGLESImage;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const GC = @import("org/eclipse/swt/graphics/GC.zig").GC;
const SwtImmutableImage = @import("org/microemu/device/swt/SwtImmutableImage.zig").SwtImmutableImage;
const SwtMutableImage = @import("org/microemu/device/swt/SwtMutableImage.zig").SwtMutableImage;
const org_eclipse_swt_graphics_Image = @import("org/eclipse/swt/graphics/Image.zig").Image;
const ImageSwtRotationUtil = @import("org/allbinary/media/image/ImageSwtRotationUtil.zig").ImageSwtRotationUtil;
const SwtOpenGLESImageBridge = @import("org/allbinary/media/image/SwtOpenGLESImageBridge.zig").SwtOpenGLESImageBridge;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageRotationUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.ImageRotationUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    imageSwtRotationUtil: ?*ImageSwtRotationUtil = null,
    features: ?*Features = null,
    var instance: ?*ImageRotationUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ImageRotationUtil.create();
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
        this.imageSwtRotationUtil = Inheritance.upcast(?*ImageSwtRotationUtil, ImageSwtRotationUtil.getInstance());
        this.features = Inheritance.upcast(?*Features, Features.getInstance());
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
    

    pub fn rotateImage(self: *Self, originalImage: ?*Image, image: ?*Image, totalAngle: i32) void {
        const originalImage2: ?*Image = originalImage;
        if (Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
            if (Inheritance.arithmetic(.greater_equal, Inheritance.call(image.?, "getType", .{  }), (jclinit_N66174: { Inheritance.clinit(OpenGLESImage); break :jclinit_N66174 Inheritance.Declaring(OpenGLESImage, "TYPE").TYPE; }))) {
                const openGLESImage: ?*OpenGLESImage = Inheritance.upcast(?*OpenGLESImage, Inheritance.callStatic(SwtOpenGLESImageBridge, "getOpenGLESImage", .{ image }));
                Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "angle").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*.?, "angle").*), totalAngle);
                return;
            } else {
                _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.plus(String.plus(String.plus(String.literal("OpenGL but image is: "), image), String.literal(" type: ")), Inheritance.call(image.?, "getType", .{  })), self, String.literal("rotateImage") });
            }
        }
        const originalSwtImage: ?*org_eclipse_swt_graphics_Image = Inheritance.upcast(?*org_eclipse_swt_graphics_Image, (Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(originalImage2.?, "getImage", .{  }))));
        var gc: ?*GC = null;
        var copySwtImage: ?*org_eclipse_swt_graphics_Image = null;
        if (Inheritance.call(image.?, "isMutable", .{  })) {
            const swtImage: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, image));
            copySwtImage = Inheritance.upcast(@TypeOf(copySwtImage), Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(swtImage.?, "getImage", .{  })));
            gc = Inheritance.upcast(@TypeOf(gc), Inheritance.call(swtImage.?, "getGc", .{  }));
            _ = Inheritance.call(self.imageSwtRotationUtil.?, "rotateImage", .{ originalSwtImage, copySwtImage, gc, totalAngle });
        } else {
            _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.plus(String.literal("No rotation for: "), Object.toString(Object.of(image))), self, String.literal("rotateImage") });
        }
    }
    

    // throws Exception
    pub fn createRotatedImage(self: *Self, originalImage: ?*Image, rotationInDegrees: i32) ?*Image {
        _ = rotationInDegrees;
        _ = &self;
        return Inheritance.upcast(?*Image, originalImage);
    }
};

