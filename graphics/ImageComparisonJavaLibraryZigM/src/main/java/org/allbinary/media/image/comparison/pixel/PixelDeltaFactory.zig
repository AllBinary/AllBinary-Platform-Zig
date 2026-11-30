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
// package org.allbinary.media.image.comparison.pixel

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AutomaticCacheInterface = @import("org/allbinary/logic/util/cache/AutomaticCacheInterface.zig").AutomaticCacheInterface;
const CacheInterfaceFactory = @import("org/allbinary/logic/util/cache/CacheInterfaceFactory.zig").CacheInterfaceFactory;
const CachePolicyFactory = @import("org/allbinary/logic/util/cache/CachePolicyFactory.zig").CachePolicyFactory;
const CacheTypeFactory = @import("org/allbinary/logic/util/cache/CacheTypeFactory.zig").CacheTypeFactory;
const ColorDelta = @import("org/allbinary/media/image/comparison/color/ColorDelta.zig").ColorDelta;
const ColorDeltaFactory = @import("org/allbinary/media/image/comparison/color/ColorDeltaFactory.zig").ColorDeltaFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PixelDelta = @import("org/allbinary/media/image/comparison/pixel/PixelDelta.zig").PixelDelta;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PixelDeltaFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.comparison.pixel.PixelDeltaFactory";
    logUtil: ?*LogUtil = null,
    var cacheInterface: ?*AutomaticCacheInterface = null;

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInitializer();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    // Java static initializer: call this once at startup
    pub fn staticInitializer() void {
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        const STATIC_BLOCK: ?*String = String.literal("Static Block");
        const instance: ?*String = String.literal("PixelDeltaFactory");
        { // try
            _ = Inheritance.call(logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, instance, STATIC_BLOCK });
            PixelDeltaFactory.cacheInterface = Inheritance.upcast(@TypeOf(PixelDeltaFactory.cacheInterface), Inheritance.cast(?*AutomaticCacheInterface, Inheritance.callStatic(CacheInterfaceFactory, "getInstance", .{ Inheritance.fieldPointer(CacheTypeFactory.getInstance().?, "CACHE").*, Inheritance.fieldPointer(CachePolicyFactory.getInstance().?, "THIRTY_MINUTES_TEN_THOUSAND_MAX").* })));
            _ = Inheritance.call(logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "END").*, instance, STATIC_BLOCK });
        }
        // catch (Exception e):
//             _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, instance, STATIC_BLOCK, e });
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
    pub fn getInstance(x: i32, y: i32, rgb1: i32, rgb2: i32) ?*PixelDelta {
        Self.jclinit();
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(PointFactory.getInstance().?, "createXY", .{ x, y }));
        const colorDelta: ?*ColorDelta = Inheritance.upcast(?*ColorDelta, Inheritance.callStatic(ColorDeltaFactory, "getInstance", .{ rgb1, rgb2 }));
        var pixelDelta: ?*PixelDelta = Inheritance.upcast(?*PixelDelta, Inheritance.cast(?*PixelDelta, Inheritance.call(PixelDeltaFactory.cacheInterface.?, "get", .{ Inheritance.callStatic(PixelDelta, "getKey", .{ point, colorDelta }) })));
        if (Object.isNull(pixelDelta)) {
            pixelDelta = Inheritance.callStatic(PixelDelta, "create2", .{ point, colorDelta });
        }
        return Inheritance.upcast(?*PixelDelta, pixelDelta);
    }
};

