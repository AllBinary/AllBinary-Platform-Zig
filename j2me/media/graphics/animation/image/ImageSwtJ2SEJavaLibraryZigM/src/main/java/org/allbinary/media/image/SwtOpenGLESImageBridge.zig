// Generated Code Do Not Modify
// package org.allbinary.media.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const OpenGLUtil = @import("org/allbinary/graphics/opengles/OpenGLUtil.zig").OpenGLUtil;
const OpenGLESImage = @import("org/allbinary/image/opengles/OpenGLESImage.zig").OpenGLESImage;
const OpenGLESImageExclusionUtil = @import("org/allbinary/image/opengles/OpenGLESImageExclusionUtil.zig").OpenGLESImageExclusionUtil;

// Shares image operations between the SWT and OpenGL implementations. 
pub const SwtOpenGLESImageBridge = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.SwtOpenGLESImageBridge";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn addImage(util: ?*OpenGLUtil, image: ?*Image) ?*Image {
        return Inheritance.upcast(?*Image, Inheritance.call(util.?, "addImage", .{ image }));
    }
    

    pub fn isCustomScaling(util: ?*OpenGLESImageExclusionUtil, image: ?*Image) bool {
        return Inheritance.call(util.?, "isCustomScaling", .{ image });
    }
    

    pub fn getOpenGLESImage(image: ?*Image) ?*OpenGLESImage {
        return Inheritance.upcast(?*OpenGLESImage, Inheritance.upcast(?*OpenGLESImage, Inheritance.cast(?*OpenGLESImage, image)));
    }
    

    pub fn getBitmapImage(image: ?*OpenGLESImage) ?*Image {
        return Inheritance.upcast(?*Image, Inheritance.call(Inheritance.fieldPointer(image.?, "openGLBitmap").*.?, "getImage", .{  }));
    }
    

    pub fn asImage(image: ?*OpenGLESImage) ?*Image {
        return Inheritance.upcast(?*Image, Inheritance.upcast(?*Image, image));
    }
};

