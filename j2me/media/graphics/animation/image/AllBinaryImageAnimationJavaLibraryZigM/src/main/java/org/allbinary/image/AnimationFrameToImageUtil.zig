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
// package org.allbinary.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const GameFeatureImageCacheFactory = @import("org/allbinary/image/GameFeatureImageCacheFactory.zig").GameFeatureImageCacheFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AnimationFrameToImageUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.AnimationFrameToImageUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*AnimationFrameToImageUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AnimationFrameToImageUtil.create();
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
    

    pub fn getInstance() ?*AnimationFrameToImageUtil {
        Self.jclinit();
        return Inheritance.upcast(?*AnimationFrameToImageUtil, Inheritance.upcast(?*AnimationFrameToImageUtil, AnimationFrameToImageUtil.instance));
    }
    

    // throws Exception
    pub fn getInstanceTranslate(self: *Self, width: i32, height: i32, animationInterface: ?*Animation) ?*Image {
        _ = &self;
        const image: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(GameFeatureImageCacheFactory.getInstance().?, "get", .{ String.fromBytes(@as(*const Object.Class, @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@constCast(Object.of(AnimationFrameToImageUtil.instance).?.class))).?))).name), ((width * 3) >> @intCast(1)), ((height * 3) >> @intCast(1)) }));
        const graphics: ?*Graphics = Inheritance.upcast(?*Graphics, Inheritance.call(image.?, "getGraphics", .{  }));
        const tranlateX: i32 = (width >> @intCast(2));
        const tranlateY: i32 = (height >> @intCast(2));
        _ = Inheritance.call(graphics.?, "translate", .{ tranlateX, tranlateY });
        _ = Inheritance.call(animationInterface.?, "paintXY", .{ graphics, 0, 0 });
        _ = Inheritance.call(graphics.?, "translate", .{ -tranlateX, -tranlateY });
        return Inheritance.upcast(?*Image, image);
    }
    

    // throws Exception
    pub fn getInstanceWH(self: *Self, width: i32, height: i32, animationInterface: ?*Animation) ?*Image {
        _ = &self;
        const image: ?*Image = Inheritance.upcast(?*Image, Inheritance.call(GameFeatureImageCacheFactory.getInstance().?, "get", .{ String.fromBytes(@as(*const Object.Class, @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@constCast(Object.of(AnimationFrameToImageUtil.instance).?.class))).?))).name), width, height }));
        const graphics: ?*Graphics = Inheritance.upcast(?*Graphics, Inheritance.call(image.?, "getGraphics", .{  }));
        _ = Inheritance.call(animationInterface.?, "paintXY", .{ graphics, 0, 0 });
        return Inheritance.upcast(?*Image, image);
    }
};

