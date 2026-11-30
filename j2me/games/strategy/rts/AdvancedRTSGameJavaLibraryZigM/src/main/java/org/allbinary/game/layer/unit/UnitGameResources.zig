// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.unit

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicGameResources = @import("org/allbinary/game/layer/resources/BasicGameResources.zig").BasicGameResources;
const GameGraphicsResourceUtil = @import("org/allbinary/game/layer/resources/GameGraphicsResourceUtil.zig").GameGraphicsResourceUtil;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UnitGameResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.unit.UnitGameResources";
    base: BasicGameResources = undefined,
    NAME: ?*String = null,
    RESOURCE_ICON_ANIMATION: ?*String = null,
    RESOURCE_ICON_BUILD: ?*String = null,
    RESOURCE_ICON: ?*String = null,
    ICON_SIZE: ?*String = null,
    const ICON: ?*String = String.literal("_icon");
    const BUILD: ?*String = String.literal("_build");
    const DESTROY: ?*String = String.literal("_destroy");
    var ICON_BUILD: ?*String = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        ICON_BUILD = Inheritance.upcast(?*String, String.plus(String.literal("_icon"), UnitGameResources.BUILD));
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(BasicGameResources);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.NAME = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.RESOURCE_ICON_ANIMATION = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.RESOURCE_ICON_BUILD = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.RESOURCE_ICON = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.ICON_SIZE = String.literal("_64_by_64.png");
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn append(self: *Self, ROOT: ?*String, sizeString: ?*String) void {
        _ = Inheritance.callSuper(&self.base, "append", .{ ROOT, sizeString });
        const string: ?*String = Inheritance.upcast(?*String, Inheritance.receiverOf(GameGraphicsResourceUtil.getInstance().?, "getName").getName());
        _ = Inheritance.call((jclinit_N66326: { Inheritance.clinit(BasicGameResources); break :jclinit_N66326 BasicGameResources.stringBuffer; }).?, "delete", .{ 0, Inheritance.receiverOf((jclinit_N66355: { Inheritance.clinit(BasicGameResources); break :jclinit_N66355 BasicGameResources.stringBuffer; }).?, "length").length() });
        _ = Inheritance.call((jclinit_N66385: { Inheritance.clinit(BasicGameResources); break :jclinit_N66385 BasicGameResources.stringBuffer; }).?, "append", .{ ROOT });
        _ = Inheritance.call((jclinit_N66424: { Inheritance.clinit(BasicGameResources); break :jclinit_N66424 BasicGameResources.stringBuffer; }).?, "append", .{ UnitGameResources.DESTROY });
        _ = Inheritance.call((jclinit_N66471: { Inheritance.clinit(BasicGameResources); break :jclinit_N66471 BasicGameResources.stringBuffer; }).?, "append", .{ string });
        _ = Inheritance.call((jclinit_N66510: { Inheritance.clinit(BasicGameResources); break :jclinit_N66510 BasicGameResources.stringBuffer; }).?, "append", .{ sizeString });
        Inheritance.fieldPointer(self, "RESOURCE_DESTROY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "RESOURCE_DESTROY").*), Object.toString(Object.of((jclinit_N66564: { Inheritance.clinit(BasicGameResources); break :jclinit_N66564 BasicGameResources.stringBuffer; }))));
        _ = Inheritance.call((jclinit_N66593: { Inheritance.clinit(BasicGameResources); break :jclinit_N66593 BasicGameResources.stringBuffer; }).?, "delete", .{ 0, Inheritance.receiverOf((jclinit_N66622: { Inheritance.clinit(BasicGameResources); break :jclinit_N66622 BasicGameResources.stringBuffer; }).?, "length").length() });
        _ = Inheritance.call((jclinit_N66652: { Inheritance.clinit(BasicGameResources); break :jclinit_N66652 BasicGameResources.stringBuffer; }).?, "append", .{ UnitGameResources.ICON });
        _ = Inheritance.call((jclinit_N66699: { Inheritance.clinit(BasicGameResources); break :jclinit_N66699 BasicGameResources.stringBuffer; }).?, "append", .{ ROOT });
        self.RESOURCE_ICON_ANIMATION = Inheritance.upcast(@TypeOf(self.RESOURCE_ICON_ANIMATION), Object.toString(Object.of((jclinit_N66753: { Inheritance.clinit(BasicGameResources); break :jclinit_N66753 BasicGameResources.stringBuffer; }))));
        _ = Inheritance.call((jclinit_N66782: { Inheritance.clinit(BasicGameResources); break :jclinit_N66782 BasicGameResources.stringBuffer; }).?, "delete", .{ 0, Inheritance.receiverOf((jclinit_N66811: { Inheritance.clinit(BasicGameResources); break :jclinit_N66811 BasicGameResources.stringBuffer; }).?, "length").length() });
        _ = Inheritance.call((jclinit_N66841: { Inheritance.clinit(BasicGameResources); break :jclinit_N66841 BasicGameResources.stringBuffer; }).?, "append", .{ ROOT });
        _ = Inheritance.call((jclinit_N66880: { Inheritance.clinit(BasicGameResources); break :jclinit_N66880 BasicGameResources.stringBuffer; }).?, "append", .{ UnitGameResources.ICON });
        _ = Inheritance.call((jclinit_N66927: { Inheritance.clinit(BasicGameResources); break :jclinit_N66927 BasicGameResources.stringBuffer; }).?, "append", .{ string });
        _ = Inheritance.call((jclinit_N66966: { Inheritance.clinit(BasicGameResources); break :jclinit_N66966 BasicGameResources.stringBuffer; }).?, "append", .{ self.ICON_SIZE });
        self.RESOURCE_ICON = Inheritance.upcast(@TypeOf(self.RESOURCE_ICON), Object.toString(Object.of((jclinit_N67023: { Inheritance.clinit(BasicGameResources); break :jclinit_N67023 BasicGameResources.stringBuffer; }))));
        _ = Inheritance.call((jclinit_N67052: { Inheritance.clinit(BasicGameResources); break :jclinit_N67052 BasicGameResources.stringBuffer; }).?, "delete", .{ 0, Inheritance.receiverOf((jclinit_N67081: { Inheritance.clinit(BasicGameResources); break :jclinit_N67081 BasicGameResources.stringBuffer; }).?, "length").length() });
        _ = Inheritance.call((jclinit_N67111: { Inheritance.clinit(BasicGameResources); break :jclinit_N67111 BasicGameResources.stringBuffer; }).?, "append", .{ ROOT });
        _ = Inheritance.call((jclinit_N67150: { Inheritance.clinit(BasicGameResources); break :jclinit_N67150 BasicGameResources.stringBuffer; }).?, "append", .{ UnitGameResources.ICON_BUILD });
        _ = Inheritance.call((jclinit_N67197: { Inheritance.clinit(BasicGameResources); break :jclinit_N67197 BasicGameResources.stringBuffer; }).?, "append", .{ string });
        _ = Inheritance.call((jclinit_N67236: { Inheritance.clinit(BasicGameResources); break :jclinit_N67236 BasicGameResources.stringBuffer; }).?, "append", .{ self.ICON_SIZE });
        self.RESOURCE_ICON_BUILD = Inheritance.upcast(@TypeOf(self.RESOURCE_ICON_BUILD), Object.toString(Object.of((jclinit_N67293: { Inheritance.clinit(BasicGameResources); break :jclinit_N67293 BasicGameResources.stringBuffer; }))));
    }
    

    // throws Exception
    pub fn getString(self: *Self) ?*String {
        if (AndroidUtil.isAndroid()) {
            return Inheritance.upcast(?*String, Inheritance.call(GameGraphicsResourceUtil.getInstance().?, "getStringForFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "SPRITE_QUARTER_ROTATION_GRAPHICS").* }));
        } else {
            return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "getString").getString());
        }
    }
};

