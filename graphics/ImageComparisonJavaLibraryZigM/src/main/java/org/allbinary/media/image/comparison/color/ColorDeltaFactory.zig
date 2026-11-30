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
// package org.allbinary.media.image.comparison.color

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AutomaticCacheInterface = @import("org/allbinary/logic/util/cache/AutomaticCacheInterface.zig").AutomaticCacheInterface;
const CacheInterfaceFactory = @import("org/allbinary/logic/util/cache/CacheInterfaceFactory.zig").CacheInterfaceFactory;
const CachePolicyFactory = @import("org/allbinary/logic/util/cache/CachePolicyFactory.zig").CachePolicyFactory;
const CacheTypeFactory = @import("org/allbinary/logic/util/cache/CacheTypeFactory.zig").CacheTypeFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const ColorDelta = @import("org/allbinary/media/image/comparison/color/ColorDelta.zig").ColorDelta;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ColorDeltaFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.comparison.color.ColorDeltaFactory";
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
        const instance: ?*String = String.literal("ColorDeltaFactory");
        { // try
            _ = Inheritance.call(logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "START").*, instance, STATIC_BLOCK });
            ColorDeltaFactory.cacheInterface = Inheritance.upcast(@TypeOf(ColorDeltaFactory.cacheInterface), Inheritance.cast(?*AutomaticCacheInterface, Inheritance.callStatic(CacheInterfaceFactory, "getInstance", .{ Inheritance.fieldPointer(CacheTypeFactory.getInstance().?, "CACHE").*, Inheritance.fieldPointer(CachePolicyFactory.getInstance().?, "THIRTY_MINUTES_TEN_THOUSAND_MAX").* })));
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
    pub fn getInstance(rgb1: i32, rgb2: i32) ?*ColorDelta {
        Self.jclinit();
        var colorDelta: ?*ColorDelta = Inheritance.upcast(?*ColorDelta, Inheritance.cast(?*ColorDelta, Inheritance.call(ColorDeltaFactory.cacheInterface.?, "get", .{ Inheritance.callStatic(ColorDelta, "getKey", .{ rgb1, rgb2 }) })));
        if (Object.isNull(colorDelta)) {
            colorDelta = Inheritance.callStatic(ColorDelta, "create2", .{ rgb1, rgb2 });
        }
        return Inheritance.upcast(?*ColorDelta, colorDelta);
    }
};

