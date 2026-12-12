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
const SWT = @import("org/eclipse/swt/SWT.zig").SWT;
const Canvas = @import("org/eclipse/swt/widgets/Canvas.zig").Canvas;
const Composite = @import("org/eclipse/swt/widgets/Composite.zig").Composite;
const GC = @import("org/eclipse/swt/graphics/GC.zig").GC;
const ImageData = @import("org/eclipse/swt/graphics/ImageData.zig").ImageData;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const PaintEvent = @import("org/eclipse/swt/events/PaintEvent.zig").PaintEvent;
const PaintListener = @import("org/eclipse/swt/events/PaintListener.zig").PaintListener;
const Transform = @import("org/eclipse/swt/graphics/Transform.zig").Transform;
const Display = @import("org/eclipse/swt/widgets/Display.zig").Display;
const BareMain = @import("org/microemu/app/BareMain.zig").BareMain;
const Image = @import("org/eclipse/swt/graphics/Image.zig").Image;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.ImageUtil";
    pub const java_numeric_methods = .{ .{ "createBufferedImage2", "createBufferedImage2" }, .{ "createBufferedImage3", "createBufferedImage3" }, .{ "createBufferedImage4", "createBufferedImage4" }, .{ "createBufferedImage5", "createBufferedImage5" }, .{ "createBufferedImage6", "createBufferedImage6" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    commonSeps: ?*CommonSeps = null,
    IIOIMAGE_POOL_NAME: ?*String = null,
    CREATE_BUFFERED_IMAGE: ?*String = null,
    var instance: ?*ImageUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ImageUtil.create();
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
        this.commonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        this.IIOIMAGE_POOL_NAME = String.literal("IIOIMAGE_POOL_NAME");
        this.CREATE_BUFFERED_IMAGE = String.literal("createBufferedImage");
    }
    

    pub fn getInstance() ?*ImageUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ImageUtil, Inheritance.upcast(?*ImageUtil, ImageUtil.instance));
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
        { // try
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(this.commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, e });
    }
    

    pub fn create_Method(self: *Self, width: i32, height: i32) ?*Image {
        _ = &self;
        const display: ?*Display = Inheritance.upcast(?*Display, Inheritance.call((jclinit_N66616: { Inheritance.clinit(BareMain); break :jclinit_N66616 BareMain.shell; }).?, "getDisplay", .{  }));
        return Inheritance.callStatic(Image, "create3", .{ display, width, height });
    }
    

    // throws Exception
    pub fn createBufferedImage(self: *Self, bufferedImageArray: []?*Image, percent: i32, scale: bool) []?*Image {
        const size: i32 = @as(i32, @intCast(bufferedImageArray.len));
        const scaledBufferedImageArray: []?*Image = array_N66829: { const array_N66829_array = Inheritance.allocateArray(?*Image, @intCast(size)) catch unreachable; @memset(array_N66829_array, null); break :array_N66829 array_N66829_array; };
        var bufferedImage: ?*Image = null;
        var imageData: ?*ImageData = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            bufferedImage = Inheritance.upcast(@TypeOf(bufferedImage), bufferedImageArray[@intCast(index)]);
            imageData = Inheritance.upcast(@TypeOf(imageData), Inheritance.call(bufferedImage.?, "getImageData", .{  }));
            const newWidth: i32 = Inheritance.number(i32, (Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(imageData.?, "width").*, percent), 100)));
            const newHeight: i32 = Inheritance.number(i32, (Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(imageData.?, "height").*, percent), 100)));
            scaledBufferedImageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(scaledBufferedImageArray[@intCast(index)]), Inheritance.call(self, "createBufferedImage5", .{ bufferedImage, newWidth, newHeight, scale }));
            }
        }
        return scaledBufferedImageArray;
    }
    

    // throws Exception
    pub fn createBufferedImage2(self: *Self, bufferedImageArray: []?*Image, percent: f32, scale: bool) []?*Image {
        const size: i32 = @as(i32, @intCast(bufferedImageArray.len));
        const scaledBufferedImageArray: []?*Image = array_N67504: { const array_N67504_array = Inheritance.allocateArray(?*Image, @intCast(size)) catch unreachable; @memset(array_N67504_array, null); break :array_N67504 array_N67504_array; };
        var bufferedImage: ?*Image = null;
        var imageData: ?*ImageData = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            bufferedImage = Inheritance.upcast(@TypeOf(bufferedImage), bufferedImageArray[@intCast(index)]);
            imageData = Inheritance.upcast(@TypeOf(imageData), Inheritance.call(bufferedImage.?, "getImageData", .{  }));
            const newWidth: i32 = Inheritance.number(i32, (Inheritance.number(f32, Inheritance.fieldPointer(imageData.?, "width").*) * percent));
            const newHeight: i32 = Inheritance.number(i32, (Inheritance.number(f32, Inheritance.fieldPointer(imageData.?, "height").*) * percent));
            scaledBufferedImageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(scaledBufferedImageArray[@intCast(index)]), Inheritance.call(self, "createBufferedImage5", .{ bufferedImage, newWidth, newHeight, scale }));
            }
        }
        return scaledBufferedImageArray;
    }
    

    // throws Exception
    pub fn createBufferedImage3(self: *Self, bufferedImageArray: []?*Image, width: i32, height: i32, scale: bool) []?*Image {
        const size: i32 = @as(i32, @intCast(bufferedImageArray.len));
        const scaledBufferedImageArray: []?*Image = array_N68161: { const array_N68161_array = Inheritance.allocateArray(?*Image, @intCast(size)) catch unreachable; @memset(array_N68161_array, null); break :array_N68161 array_N68161_array; };
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            scaledBufferedImageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(scaledBufferedImageArray[@intCast(index)]), Inheritance.call(self, "createBufferedImage5", .{ bufferedImageArray[@intCast(index)], width, height, scale }));
            }
        }
        return scaledBufferedImageArray;
    }
    

    // throws Exception
    pub fn createBufferedImage4(self: *Self, bufferedImage: ?*Image, newWidth: i32, newHeight: i32) ?*Image {
        return Inheritance.upcast(?*Image, Inheritance.call(self, "createBufferedImage5", .{ bufferedImage, newWidth, newHeight, true }));
    }
    

    // throws Exception
    pub fn createBufferedImage5(self: *Self, bufferedImage: ?*Image, newWidth: i32, newHeight: i32, scale: bool) ?*Image {
        return Inheritance.upcast(?*Image, Inheritance.call(self, "createBufferedImage6", .{ bufferedImage, newWidth, newHeight, scale, false }));
    }
    

    // throws Exception
    pub fn createBufferedImage6(self: *Self, bufferedImage: ?*Image, newWidth: i32, newHeight: i32, scale: bool, allowTranslate: bool) ?*Image {
        const imageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(bufferedImage.?, "getImageData", .{  }));
        const width: f32 = Inheritance.number(f32, Inheritance.fieldPointer(imageData.?, "width").*);
        const height: f32 = Inheritance.number(f32, Inheritance.fieldPointer(imageData.?, "height").*);
        const d_newWidth: f32 = @as(f32, @floatFromInt(newWidth));
        const d_newHeight: f32 = @as(f32, @floatFromInt(newHeight));
        const widthRatio: f32 = d_newWidth / width;
        const heightRatio: f32 = d_newHeight / height;
        var ratioX: f32 = 1.0;
        var ratioY: f32 = 1.0;
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "appendfloat", .{ width }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "FORWARD_SLASH").* }).?, "appendfloat", .{ height }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "COLON").* }).?, "appendint", .{ newWidth }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "FORWARD_SLASH").* }).?, "appendint", .{ newHeight }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "COLON").* }).?, "appendfloat", .{ widthRatio }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "FORWARD_SLASH").* }).?, "appendfloat", .{ heightRatio }))), self, self.CREATE_BUFFERED_IMAGE });
        var dx: f32 = 0.0;
        var dy: f32 = 0.0;
        if (!scale and allowTranslate) {
            dx = (Inheritance.number(f32, @as(f32, @floatFromInt(newWidth))) - width) / 2.0;
            dy = (Inheritance.number(f32, @as(f32, @floatFromInt(newHeight))) - height) / 2.0;
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Translate dx: ") }).?, "appendfloat", .{ dx }).?, "append", .{ String.literal(" dy: ") }).?, "appendfloat", .{ dy }))), self, self.CREATE_BUFFERED_IMAGE });
        }
        const newBufferedImage: ?*Image = Inheritance.callStatic(Image, "create3", .{ Inheritance.call((jclinit_N69968: { Inheritance.clinit(BareMain); break :jclinit_N69968 BareMain.shell; }).?, "getDisplay", .{  }), newWidth, newHeight });
        const gc: ?*GC = Inheritance.callStatic(GC, "create1", .{ newBufferedImage });
        const affineTransform: ?*Transform = Inheritance.callStatic(Transform, "create1", .{ Inheritance.call(gc.?, "getDevice", .{  }) });
        _ = Inheritance.call(affineTransform.?, "scale", .{ ratioX, ratioY });
        _ = Inheritance.call(affineTransform.?, "translate", .{ dx, dy });
        _ = Inheritance.call(gc.?, "setTransform", .{ affineTransform });
        _ = Inheritance.call(gc.?, "setAntialias", .{ (jclinit_N70278: { Inheritance.clinit(SWT); break :jclinit_N70278 Inheritance.Declaring(SWT, "ON").ON; }) });
        _ = Inheritance.call(gc.?, "setInterpolation", .{ (jclinit_N70317: { Inheritance.clinit(SWT); break :jclinit_N70317 Inheritance.Declaring(SWT, "HIGH").HIGH; }) });
        _ = Inheritance.call(gc.?, "drawImage", .{ bufferedImage, 0, 0, Inheritance.fieldPointer(Inheritance.call(bufferedImage.?, "getBounds", .{  }).?, "width").*, Inheritance.fieldPointer(Inheritance.call(bufferedImage.?, "getBounds", .{  }).?, "height").*, 0, 0, newWidth, newHeight });
        _ = Inheritance.call(gc.?, "dispose", .{  });
        return Inheritance.upcast(?*Image, newBufferedImage);
    }
    

    pub fn drawTransformedImage(self: *Self, image: ?*Image, parent: ?*Composite, dx: i32, dy: i32, width: i32, height: i32) ?*Canvas {
        _ = &self;
        const imageCanvas: ?*Canvas = Inheritance.callStatic(Canvas, "create2", .{ parent, (jclinit_N70663: { Inheritance.clinit(SWT); break :jclinit_N70663 Inheritance.Declaring(SWT, "NONE").NONE; }) });
        _ = Inheritance.call(imageCanvas.?, "addPaintListener", .{ Inheritance.upcast(?*PaintListener, Anonymous1.create(self, image, dx, dy, width, height)) });
        return Inheritance.upcast(?*Canvas, imageCanvas);
    }
    

    pub fn toString(self: *Self, bufferedImage: ?*Image) ?*String {
        _ = &self;
        const commonLabels: ?*CommonLabels = Inheritance.upcast(?*CommonLabels, CommonLabels.getInstance());
        const stringBuffer: ?*StringMaker = StringMaker.create();
        const imageData: ?*ImageData = Inheritance.upcast(?*ImageData, Inheritance.call(bufferedImage.?, "getImageData", .{  }));
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" org.eclipse.swt.graphics.Image: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "WIDTH_LABEL").* });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(imageData.?, "width").*) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "HEIGHT_LABEL").* });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(imageData.?, "height").*) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Type: ") });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.fieldPointer(imageData.?, "type").*) });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }

    // Java anonymous class body: new PaintListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.image.ImageUtil$1";
        pub const java_interfaces = .{ PaintListener };
        jouter: ?*Self = null,
        jcapture_image: ?*Image = undefined,
        jcapture_dx: i32 = undefined,
        jcapture_dy: i32 = undefined,
        jcapture_width: i32 = undefined,
        jcapture_height: i32 = undefined,

        pub fn create(jouter: ?*Self, jcapture_image: anytype, jcapture_dx: anytype, jcapture_dy: anytype, jcapture_width: anytype, jcapture_height: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_image = jcapture_image;
            this.jcapture_dx = jcapture_dx;
            this.jcapture_dy = jcapture_dy;
            this.jcapture_width = jcapture_width;
            this.jcapture_height = jcapture_height;
            return this;
        }
            

            pub fn paintControl(jself: *Self1, event: ?*PaintEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const image = jself.jcapture_image; _ = &image;
                const dx = jself.jcapture_dx; _ = &dx;
                const dy = jself.jcapture_dy; _ = &dy;
                const width = jself.jcapture_width; _ = &width;
                const height = jself.jcapture_height; _ = &height;
                _ = &self;
                const gc: ?*GC = Inheritance.upcast(?*GC, Inheritance.fieldPointer(event.?, "gc").*);
                const affineTransform: ?*Transform = Inheritance.callStatic(Transform, "create1", .{ Inheritance.call(gc.?, "getDevice", .{  }) });
                _ = Inheritance.call(affineTransform.?, "translate", .{ dx, dy });
                _ = Inheritance.call(gc.?, "setAntialias", .{ (jclinit_N70912: { Inheritance.clinit(SWT); break :jclinit_N70912 Inheritance.Declaring(SWT, "ON").ON; }) });
                _ = Inheritance.call(gc.?, "setInterpolation", .{ (jclinit_N70951: { Inheritance.clinit(SWT); break :jclinit_N70951 Inheritance.Declaring(SWT, "HIGH").HIGH; }) });
                _ = Inheritance.call(gc.?, "drawImage", .{ image, 0, 0, Inheritance.fieldPointer(Inheritance.call(image.?, "getBounds", .{  }).?, "width").*, Inheritance.fieldPointer(Inheritance.call(image.?, "getBounds", .{  }).?, "height").*, 0, 0, width, height });
            }
    };
};

