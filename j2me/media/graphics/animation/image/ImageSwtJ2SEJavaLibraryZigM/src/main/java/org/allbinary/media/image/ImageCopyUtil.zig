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
const GameFeatureFactory = @import("org/allbinary/game/configuration/feature/GameFeatureFactory.zig").GameFeatureFactory;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const OpenGLUtil = @import("org/allbinary/graphics/opengles/OpenGLUtil.zig").OpenGLUtil;
const OpenGLESDeviceImageTranslate = @import("org/allbinary/image/opengles/OpenGLESDeviceImageTranslate.zig").OpenGLESDeviceImageTranslate;
const OpenGLESImage = @import("org/allbinary/image/opengles/OpenGLESImage.zig").OpenGLESImage;
const OpenGLESImageExclusionUtil = @import("org/allbinary/image/opengles/OpenGLESImageExclusionUtil.zig").OpenGLESImageExclusionUtil;
const OpenGLESImageProperties = @import("org/allbinary/image/opengles/OpenGLESImageProperties.zig").OpenGLESImageProperties;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const ImageData = @import("org/eclipse/swt/graphics/ImageData.zig").ImageData;
const SwtDeviceComponent = @import("org/microemu/app/ui/swt/SwtDeviceComponent.zig").SwtDeviceComponent;
const PostLoadSwtImmutableImageProcessor = @import("org/microemu/device/swt/PostLoadSwtImmutableImageProcessor.zig").PostLoadSwtImmutableImageProcessor;
const PostLoadSwtMutableImageProcessor = @import("org/microemu/device/swt/PostLoadSwtMutableImageProcessor.zig").PostLoadSwtMutableImageProcessor;
const SwtImmutableImage = @import("org/microemu/device/swt/SwtImmutableImage.zig").SwtImmutableImage;
const SwtMutableImage = @import("org/microemu/device/swt/SwtMutableImage.zig").SwtMutableImage;
const org_eclipse_swt_graphics_Image = @import("org/eclipse/swt/graphics/Image.zig").Image;
const SwtOpenGLESImageBridge = @import("org/allbinary/media/image/SwtOpenGLESImageBridge.zig").SwtOpenGLESImageBridge;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageCopyUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.ImageCopyUtil";
    pub const java_numeric_methods = .{ .{ "createImage2", "createImage2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    gameFeatureFactory: ?*GameFeatureFactory = null,
    features: ?*Features = null,
    openGLFeatureFactory: ?*OpenGLFeatureFactory = null,
    openGLUtil: ?*OpenGLUtil = null,
    openGLESImageExclusionUtil: ?*OpenGLESImageExclusionUtil = null,
    NO_COPY: ?*String = null,
    UNABLE: ?*String = null,
    INFORMATION: ?*String = null,
    LEADERBOARD: ?*String = null,
    var instance: ?*ImageCopyUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ImageCopyUtil.create();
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
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.gameFeatureFactory = Inheritance.upcast(?*GameFeatureFactory, GameFeatureFactory.getInstance());
        this.features = Inheritance.upcast(?*Features, Features.getInstance());
        this.openGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        this.openGLUtil = Inheritance.upcast(?*OpenGLUtil, OpenGLUtil.getInstance());
        this.openGLESImageExclusionUtil = Inheritance.upcast(?*OpenGLESImageExclusionUtil, OpenGLESImageExclusionUtil.getInstance());
        this.NO_COPY = String.literal("SWT should not copy images after initial loading as the alpha is not honored");
        this.UNABLE = String.literal("Unable to scale image without dimensions");
        this.INFORMATION = String.literal("about_");
        this.LEADERBOARD = String.literal("leaderboard");
    }
    

    pub fn getInstance() ?*ImageCopyUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ImageCopyUtil, Inheritance.upcast(?*ImageCopyUtil, ImageCopyUtil.instance));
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
    

    // throws Exception
    pub fn createImageForRotation(self: *Self, originalImage: ?*Image) ?*Image {
        if (Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(self.openGLFeatureFactory.?, "OPENGL").* })) {
            var image: ?*Image = originalImage;
            image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtOpenGLESImageBridge, "addImage", .{ self.openGLUtil, image }));
            return Inheritance.upcast(?*Image, image);
        } else {
            return Inheritance.upcast(?*Image, Inheritance.call(self, "createImage", .{ originalImage }));
        }
    }
    

    // throws Exception
    pub fn createImage(self: *Self, originalImage: ?*Image) ?*Image {
        if (!Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(self.gameFeatureFactory.?, "POST_IMAGE_LOADING_MODIFICATION").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ self.NO_COPY, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
            return Inheritance.upcast(?*Image, originalImage);
        }
        var originalImage2: ?*Image = originalImage;
        if (Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(self.openGLFeatureFactory.?, "OPENGL").* })) {
            if (Inheritance.arithmetic(.greater_equal, Inheritance.call(originalImage.?, "getType", .{  }), (jclinit_N67195: { Inheritance.clinit(OpenGLESImage); break :jclinit_N67195 Inheritance.Declaring(OpenGLESImage, "TYPE").TYPE; }))) {
                const openGLESImage: ?*OpenGLESImage = Inheritance.upcast(?*OpenGLESImage, Inheritance.callStatic(SwtOpenGLESImageBridge, "getOpenGLESImage", .{ originalImage }));
                originalImage2 = Inheritance.upcast(@TypeOf(originalImage2), Inheritance.callStatic(SwtOpenGLESImageBridge, "getBitmapImage", .{ openGLESImage }));
            }
        }
        var image: ?*Image = null;
        if (Inheritance.call(originalImage2.?, "isMutable", .{  })) {
            const originalMutableImage: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, originalImage2));
            image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtMutableImage, "create1", .{ Inheritance.callStatic(SwtDeviceComponent, "createImage", .{ Inheritance.call(Inheritance.fieldPointer(originalMutableImage.?, "image").*.?, "getImageData", .{  }) }) }));
        } else {
            const originalImmutableImage: ?*SwtImmutableImage = Inheritance.upcast(?*SwtImmutableImage, Inheritance.cast(?*SwtImmutableImage, originalImage2));
            image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtMutableImage, "create1", .{ Inheritance.callStatic(SwtDeviceComponent, "createImage", .{ Inheritance.call(Inheritance.fieldPointer(originalImmutableImage.?, "image").*.?, "getImageData", .{  }) }) }));
        }
        image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtOpenGLESImageBridge, "addImage", .{ self.openGLUtil, image }));
        return Inheritance.upcast(?*Image, image);
    }
    

    // throws Exception
    pub fn createImageWH(self: *Self, originalImage: ?*Image, width: i32, height: i32, mutable: bool) ?*Image {
        var originalImage2: ?*Image = originalImage;
        if (!Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(self.gameFeatureFactory.?, "POST_IMAGE_LOADING_MODIFICATION").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ self.NO_COPY, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
            return Inheritance.upcast(?*Image, originalImage);
        }
        if (Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(self.openGLFeatureFactory.?, "OPENGL").* })) {
            if (Inheritance.callStatic(SwtOpenGLESImageBridge, "isCustomScaling", .{ self.openGLESImageExclusionUtil, originalImage })) {
                return Inheritance.upcast(?*Image, Inheritance.call(self, "createImage2", .{ originalImage, width, height, mutable }));
            }
            if (Inheritance.arithmetic(.greater_equal, Inheritance.call(originalImage.?, "getType", .{  }), (jclinit_N68147: { Inheritance.clinit(OpenGLESImage); break :jclinit_N68147 Inheritance.Declaring(OpenGLESImage, "TYPE").TYPE; }))) {
                const openGLESImage: ?*OpenGLESImage = Inheritance.upcast(?*OpenGLESImage, Inheritance.callStatic(SwtOpenGLESImageBridge, "getOpenGLESImage", .{ originalImage }));
                originalImage2 = Inheritance.upcast(@TypeOf(originalImage2), Inheritance.callStatic(SwtOpenGLESImageBridge, "getBitmapImage", .{ openGLESImage }));
            }
        }
        var image: ?*Image = null;
        if (Inheritance.call(originalImage2.?, "isMutable", .{  }) and mutable) {
            const originalMutableImage: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, originalImage2));
            if (!Object.isNull(Inheritance.call(originalMutableImage.?, "getImage", .{  }))) {
                const imageData2: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(Inheritance.fieldPointer(originalMutableImage.?, "image").*.?, "getImageData", .{  }));
                const imageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(imageData2.?, "scaledTo", .{ width, height }));
                image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtMutableImage, "create1", .{ Inheritance.callStatic(SwtDeviceComponent, "createImage", .{ imageData }) }));
            } else {
                image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtMutableImage, "create2", .{ Inheritance.call(originalMutableImage.?, "getName", .{  }), Inheritance.callStatic(PostLoadSwtMutableImageProcessor, "create1", .{ originalMutableImage }) }));
            }
        } else {
            const originalImmutableImage: ?*SwtImmutableImage = Inheritance.upcast(?*SwtImmutableImage, Inheritance.cast(?*SwtImmutableImage, originalImage2));
            if (!Object.isNull(Inheritance.call(originalImmutableImage.?, "getImage", .{  }))) {
                const imageData2: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(Inheritance.fieldPointer(originalImmutableImage.?, "image").*.?, "getImageData", .{  }));
                if (width > 0 and height > 0) {
                    const imageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(imageData2.?, "scaledTo", .{ width, height }));
                    image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtImmutableImage, "create2", .{ Inheritance.call(originalImage.?, "getName", .{  }), Inheritance.callStatic(SwtDeviceComponent, "createImage", .{ imageData }) }));
                } else {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ self.UNABLE, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
                    image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtImmutableImage, "create2", .{ Inheritance.call(originalImmutableImage.?, "getName", .{  }), Inheritance.callStatic(PostLoadSwtImmutableImageProcessor, "create1", .{ originalImmutableImage }) }));
                }
            } else {
                image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtImmutableImage, "create2", .{ Inheritance.call(originalImmutableImage.?, "getName", .{  }), Inheritance.callStatic(PostLoadSwtImmutableImageProcessor, "create1", .{ originalImmutableImage }) }));
            }
        }
        image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtOpenGLESImageBridge, "addImage", .{ self.openGLUtil, image }));
        return Inheritance.upcast(?*Image, image);
    }
    

    // throws Exception
    pub fn createImage2(self: *Self, originalImage: ?*Image, width: i32, height: i32, mutable: bool) ?*Image {
        const originalImage2: ?*Image = originalImage;
        if (!Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(self.gameFeatureFactory.?, "POST_IMAGE_LOADING_MODIFICATION").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ self.NO_COPY, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
            return Inheritance.upcast(?*Image, originalImage);
        }
        var image: ?*Image = null;
        if (Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(self.openGLFeatureFactory.?, "OPENGL").* })) {
            const displayInfoSingleton: ?*DisplayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
            if (Inheritance.arithmetic(.greater_equal, Inheritance.call(originalImage.?, "getType", .{  }), (jclinit_N70708: { Inheritance.clinit(OpenGLESImage); break :jclinit_N70708 Inheritance.Declaring(OpenGLESImage, "TYPE").TYPE; }))) {
                const openGLESImage: ?*OpenGLESImage = Inheritance.upcast(?*OpenGLESImage, Inheritance.callStatic(SwtOpenGLESImageBridge, "getOpenGLESImage", .{ originalImage }));
                const openGLESImageProperties: ?*OpenGLESImageProperties = Inheritance.upcast(?*OpenGLESImageProperties, Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*);
                const openGLWidth: i32 = Inheritance.call(Inheritance.fieldPointer(openGLESImage.?, "openGLBitmap").*.?, "getWidth", .{  });
                const openGLHeight: i32 = Inheritance.call(Inheritance.fieldPointer(openGLESImage.?, "openGLBitmap").*.?, "getHeight", .{  });
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX2").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX2").*), ((@as(f32, @floatFromInt(width))) / Inheritance.number(f32, @as(f32, @floatFromInt(openGLWidth)))));
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").* = Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX2").*;
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY2").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY2").*), ((@as(f32, @floatFromInt(height))) / Inheritance.number(f32, @as(f32, @floatFromInt(openGLHeight)))));
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").* = Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY2").*;
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").*), Inheritance.number(f32, Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").*) * 0.75);
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").*), Inheritance.number(f32, Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").*) * 0.75);
                if (@rem(Inheritance.call(originalImage.?, "getHeight", .{  }), 2) != 0) {
                    Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX2").* += 1.0 / Inheritance.number(f32, @as(f32, @floatFromInt(openGLWidth)));
                    Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY2").* += 1.0 / Inheritance.number(f32, @as(f32, @floatFromInt(openGLHeight)));
                }
                image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtOpenGLESImageBridge, "asImage", .{ openGLESImage }));
            } else {
                image = originalImage;
                const openGLESImage: ?*OpenGLESImage = Inheritance.upcast(?*OpenGLESImage, Inheritance.callStatic(SwtOpenGLESImageBridge, "getOpenGLESImage", .{ Inheritance.callStatic(SwtOpenGLESImageBridge, "addImage", .{ self.openGLUtil, image }) }));
                const openGLESImageProperties: ?*OpenGLESImageProperties = Inheritance.upcast(?*OpenGLESImageProperties, Inheritance.fieldPointer(openGLESImage.?, "openGLESImageProperties").*);
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX2").* = Inheritance.number(f32, ((@as(f32, @floatFromInt(width))) / Inheritance.number(f32, Inheritance.call(openGLESImage.?, "getWidth", .{  }))));
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").* = Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX2").*;
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY2").* = Inheritance.number(f32, ((@as(f32, @floatFromInt(height))) / Inheritance.number(f32, Inheritance.call(openGLESImage.?, "getHeight", .{  }))));
                Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").* = Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY2").*;
                if (Inheritance.call(Inheritance.call(image.?, "getName", .{  }).?, "startsWith", .{ self.INFORMATION })) {
                    Inheritance.fieldPointer(openGLESImage.?, "openGLESImageTranslate").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageTranslate").*), OpenGLESDeviceImageTranslate.create());
                    const openGLESDeviceImageTranslate: ?*OpenGLESDeviceImageTranslate = Inheritance.upcast(?*OpenGLESDeviceImageTranslate, Inheritance.cast(?*OpenGLESDeviceImageTranslate, Inheritance.fieldPointer(openGLESImage.?, "openGLESImageTranslate").*));
                    Inheritance.fieldPointer(openGLESDeviceImageTranslate.?, "translateX").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESDeviceImageTranslate.?, "translateX").*), Inheritance.divide(Inheritance.divide(Inheritance.number(f32, Inheritance.call(displayInfoSingleton.?, "getLastWidth", .{  })), 1.4), Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").*));
                    Inheritance.fieldPointer(openGLESDeviceImageTranslate.?, "translateY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESDeviceImageTranslate.?, "translateY").*), Inheritance.divide(Inheritance.divide(Inheritance.call(displayInfoSingleton.?, "getLastHeight", .{  }), 4), Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").*));
                    Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").*), Inheritance.number(f32, Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").*) * 0.25);
                    Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").*), Inheritance.number(f32, Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").*) * 0.25);
                } else {
                    Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").*), Inheritance.number(f32, Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").*) * 0.75);
                    Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").*), Inheritance.number(f32, Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").*) * 0.75);
                    if (Inheritance.call(Inheritance.call(image.?, "getName", .{  }).?, "startsWith", .{ self.LEADERBOARD })) {
                        Inheritance.fieldPointer(openGLESImage.?, "openGLESImageTranslate").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESImage.?, "openGLESImageTranslate").*), OpenGLESDeviceImageTranslate.create());
                        const openGLESDeviceImageTranslate: ?*OpenGLESDeviceImageTranslate = Inheritance.upcast(?*OpenGLESDeviceImageTranslate, Inheritance.cast(?*OpenGLESDeviceImageTranslate, Inheritance.fieldPointer(openGLESImage.?, "openGLESImageTranslate").*));
                        Inheritance.fieldPointer(openGLESDeviceImageTranslate.?, "translateX").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(openGLESDeviceImageTranslate.?, "translateX").*), Inheritance.divide(Inheritance.divide(-Inheritance.call(displayInfoSingleton.?, "getLastWidth", .{  }), 40), Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").*));
                    }
                    if (Inheritance.call(Inheritance.call(image.?, "getName", .{  }).?, "startsWith", .{ self.LEADERBOARD })) {
                    } else {
                        Inheritance.fieldPointer(openGLESImageProperties.?, "scaleX").* = 1.0;
                        Inheritance.fieldPointer(openGLESImageProperties.?, "scaleY").* = 1.0;
                    }
                }
                image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtOpenGLESImageBridge, "asImage", .{ openGLESImage }));
            }
        } else {
            if (Inheritance.call(originalImage2.?, "isMutable", .{  }) and mutable) {
                const originalMutableImage: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, originalImage2));
                if (!Object.isNull(Inheritance.call(originalMutableImage.?, "getImage", .{  }))) {
                    const imageData2: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(Inheritance.fieldPointer(originalMutableImage.?, "image").*.?, "getImageData", .{  }));
                    const imageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(imageData2.?, "scaledTo", .{ width, height }));
                    image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtMutableImage, "create1", .{ Inheritance.callStatic(SwtDeviceComponent, "createImage", .{ imageData }) }));
                } else {
                    image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtMutableImage, "create2", .{ Inheritance.call(originalMutableImage.?, "getName", .{  }), Inheritance.callStatic(PostLoadSwtMutableImageProcessor, "create1", .{ originalMutableImage }) }));
                }
            } else {
                const originalImmutableImage: ?*SwtImmutableImage = Inheritance.upcast(?*SwtImmutableImage, Inheritance.cast(?*SwtImmutableImage, originalImage2));
                if (!Object.isNull(Inheritance.call(originalImmutableImage.?, "getImage", .{  }))) {
                    const imageData2: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(Inheritance.fieldPointer(originalImmutableImage.?, "image").*.?, "getImageData", .{  }));
                    const imageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(imageData2.?, "scaledTo", .{ width, height }));
                    image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtImmutableImage, "create2", .{ Inheritance.call(originalImage.?, "getName", .{  }), Inheritance.callStatic(SwtDeviceComponent, "createImage", .{ imageData }) }));
                } else {
                    image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtImmutableImage, "create2", .{ Inheritance.call(originalImmutableImage.?, "getName", .{  }), Inheritance.callStatic(PostLoadSwtImmutableImageProcessor, "create1", .{ originalImmutableImage }) }));
                }
            }
            image = Inheritance.upcast(@TypeOf(image), Inheritance.callStatic(SwtOpenGLESImageBridge, "addImage", .{ self.openGLUtil, image }));
        }
        return Inheritance.upcast(?*Image, image);
    }
    

    // throws Exception
    pub fn createImageScale(self: *Self, originalImage: ?*Image, canvasScale: f32, resize: bool) ?*Image {
        if (!Inheritance.call(self.features.?, "isFeature", .{ Inheritance.fieldPointer(self.gameFeatureFactory.?, "POST_IMAGE_LOADING_MODIFICATION").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ self.NO_COPY, self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
            return Inheritance.upcast(?*Image, originalImage);
        }
        var newWidth: i32 = Inheritance.number(i32, (Inheritance.number(f32, Inheritance.call(originalImage.?, "getWidth", .{  })) * canvasScale));
        var newHeight: i32 = Inheritance.number(i32, (Inheritance.number(f32, Inheritance.call(originalImage.?, "getHeight", .{  })) * canvasScale));
        if (resize) {
            if (newWidth < newHeight) {
                newWidth = newHeight;
            }
            if (newHeight < newWidth) {
                newHeight = newWidth;
            }
        }
        const image: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(self, "createImageWH", .{ originalImage, newWidth, newHeight, true }));
        if (Inheritance.call(image.?, "isMutable", .{  })) {
            const originalImageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call((Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(originalImage.?, "getImage", .{  }))).?, "getImageData", .{  }));
            const mutableImage2: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, Inheritance.cast(?*SwtMutableImage, image));
            const halfWidthDelta: i32 = Inheritance.divide((Inheritance.arithmetic(.subtract, newWidth, Inheritance.call(originalImage.?, "getWidth", .{  }))), 2);
            const halfHeightDelta: i32 = Inheritance.divide((Inheritance.arithmetic(.subtract, newHeight, Inheritance.call(originalImage.?, "getHeight", .{  }))), 2);
            const originalPixelArray: []i32 = array_N74790: { const array_N74790_array = Inheritance.allocateArray(i32, @intCast(Inheritance.arithmetic(.multiply, Inheritance.call(originalImage.?, "getWidth", .{  }), Inheritance.call(originalImage.?, "getHeight", .{  })))) catch unreachable; @memset(array_N74790_array, 0); break :array_N74790 array_N74790_array; };
            const newPixelArray: []i32 = array_N74877: { const array_N74877_array = Inheritance.allocateArray(i32, @intCast(Inheritance.arithmetic(.multiply, Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  })))) catch unreachable; @memset(array_N74877_array, 0); break :array_N74877 array_N74877_array; };
            const width: i32 = Inheritance.call(originalImage.?, "getWidth", .{  });
            const height: i32 = Inheritance.call(originalImage.?, "getHeight", .{  });
            {
                var i: i32 = 0;
                while (i < height) : (i += 1) {
                _ = Inheritance.call(originalImageData.?, "getPixels", .{ 0, i, width, originalPixelArray, (i * width) });
                }
            }
            {
                var index: i32 = halfWidthDelta;
                while (index < width) : (index += 1) {
                {
                    var index2: i32 = halfHeightDelta;
                    while (index2 < height) : (index2 += 1) {
                    newPixelArray[@intCast(index + (index2 * width))] = originalPixelArray[@intCast((index - halfWidthDelta) + ((index2 - halfHeightDelta) * width))];
                    }
                }
                }
            }
            _ = Inheritance.call(Inheritance.call((Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(mutableImage2.?, "getImage", .{  }))).?, "getImageData", .{  }).?, "setPixels", .{ 0, 0, Inheritance.call(image.?, "getWidth", .{  }), newPixelArray, 0 });
            return Inheritance.upcast(?*Image, image);
        } else {
            const originalImmutableImage: ?*SwtImmutableImage = Inheritance.upcast(?*SwtImmutableImage, Inheritance.cast(?*SwtImmutableImage, image));
            const originalImageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call((Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(originalImage.?, "getImage", .{  }))).?, "getImageData", .{  }));
            const halfWidthDelta: i32 = Inheritance.divide((Inheritance.arithmetic(.subtract, newWidth, Inheritance.call(originalImage.?, "getWidth", .{  }))), 2);
            const halfHeightDelta: i32 = Inheritance.divide((Inheritance.arithmetic(.subtract, newHeight, Inheritance.call(originalImage.?, "getHeight", .{  }))), 2);
            const originalPixelArray: []i32 = array_N73636: { const array_N73636_array = Inheritance.allocateArray(i32, @intCast(Inheritance.arithmetic(.multiply, Inheritance.call(originalImage.?, "getWidth", .{  }), Inheritance.call(originalImage.?, "getHeight", .{  })))) catch unreachable; @memset(array_N73636_array, 0); break :array_N73636 array_N73636_array; };
            const newPixelArray: []i32 = array_N73723: { const array_N73723_array = Inheritance.allocateArray(i32, @intCast(Inheritance.arithmetic(.multiply, Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  })))) catch unreachable; @memset(array_N73723_array, 0); break :array_N73723 array_N73723_array; };
            const width: i32 = Inheritance.call(originalImage.?, "getWidth", .{  });
            const height: i32 = Inheritance.call(originalImage.?, "getHeight", .{  });
            {
                var i: i32 = 0;
                while (i < height) : (i += 1) {
                _ = Inheritance.call(originalImageData.?, "getPixels", .{ 0, i, width, originalPixelArray, (i * width) });
                }
            }
            {
                var index: i32 = halfWidthDelta;
                while (index < width) : (index += 1) {
                {
                    var index2: i32 = halfHeightDelta;
                    while (index2 < height) : (index2 += 1) {
                    newPixelArray[@intCast(index + (index2 * width))] = originalPixelArray[@intCast((index - halfWidthDelta) + ((index2 - halfHeightDelta) * width))];
                    }
                }
                }
            }
            _ = Inheritance.call(Inheritance.call((Inheritance.cast(?*org_eclipse_swt_graphics_Image, Inheritance.call(originalImmutableImage.?, "getImage", .{  }))).?, "getImageData", .{  }).?, "setPixels", .{ 0, 0, Inheritance.call(image.?, "getWidth", .{  }), newPixelArray, 0 });
            return Inheritance.upcast(?*Image, image);
        }
    }
};

