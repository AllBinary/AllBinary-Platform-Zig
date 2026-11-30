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
// package org.allbinary.game.layer.waypoint

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicGameResources = @import("org/allbinary/game/layer/resources/BasicGameResources.zig").BasicGameResources;
const GameGraphicsResourceUtil = @import("org/allbinary/game/layer/resources/GameGraphicsResourceUtil.zig").GameGraphicsResourceUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const FlagGameResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.waypoint.FlagGameResources";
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
        ICON_BUILD = Inheritance.upcast(?*String, String.plus(String.literal("_icon"), FlagGameResources.BUILD));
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
        _ = Inheritance.call((jclinit_N66271: { Inheritance.clinit(BasicGameResources); break :jclinit_N66271 BasicGameResources.stringBuffer; }).?, "delete", .{ 0, Inheritance.receiverOf((jclinit_N66300: { Inheritance.clinit(BasicGameResources); break :jclinit_N66300 BasicGameResources.stringBuffer; }).?, "length").length() });
        _ = Inheritance.call((jclinit_N66330: { Inheritance.clinit(BasicGameResources); break :jclinit_N66330 BasicGameResources.stringBuffer; }).?, "append", .{ ROOT });
        _ = Inheritance.call((jclinit_N66369: { Inheritance.clinit(BasicGameResources); break :jclinit_N66369 BasicGameResources.stringBuffer; }).?, "append", .{ FlagGameResources.DESTROY });
        _ = Inheritance.call((jclinit_N66416: { Inheritance.clinit(BasicGameResources); break :jclinit_N66416 BasicGameResources.stringBuffer; }).?, "append", .{ string });
        _ = Inheritance.call((jclinit_N66455: { Inheritance.clinit(BasicGameResources); break :jclinit_N66455 BasicGameResources.stringBuffer; }).?, "append", .{ sizeString });
        Inheritance.fieldPointer(self, "RESOURCE_DESTROY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "RESOURCE_DESTROY").*), Object.toString(Object.of((jclinit_N66509: { Inheritance.clinit(BasicGameResources); break :jclinit_N66509 BasicGameResources.stringBuffer; }))));
        _ = Inheritance.call((jclinit_N66538: { Inheritance.clinit(BasicGameResources); break :jclinit_N66538 BasicGameResources.stringBuffer; }).?, "delete", .{ 0, Inheritance.receiverOf((jclinit_N66567: { Inheritance.clinit(BasicGameResources); break :jclinit_N66567 BasicGameResources.stringBuffer; }).?, "length").length() });
        _ = Inheritance.call((jclinit_N66597: { Inheritance.clinit(BasicGameResources); break :jclinit_N66597 BasicGameResources.stringBuffer; }).?, "append", .{ FlagGameResources.ICON });
        _ = Inheritance.call((jclinit_N66644: { Inheritance.clinit(BasicGameResources); break :jclinit_N66644 BasicGameResources.stringBuffer; }).?, "append", .{ ROOT });
        self.RESOURCE_ICON_ANIMATION = Inheritance.upcast(@TypeOf(self.RESOURCE_ICON_ANIMATION), Object.toString(Object.of((jclinit_N66698: { Inheritance.clinit(BasicGameResources); break :jclinit_N66698 BasicGameResources.stringBuffer; }))));
        _ = Inheritance.call((jclinit_N66727: { Inheritance.clinit(BasicGameResources); break :jclinit_N66727 BasicGameResources.stringBuffer; }).?, "delete", .{ 0, Inheritance.receiverOf((jclinit_N66756: { Inheritance.clinit(BasicGameResources); break :jclinit_N66756 BasicGameResources.stringBuffer; }).?, "length").length() });
        _ = Inheritance.call((jclinit_N66786: { Inheritance.clinit(BasicGameResources); break :jclinit_N66786 BasicGameResources.stringBuffer; }).?, "append", .{ ROOT });
        _ = Inheritance.call((jclinit_N66825: { Inheritance.clinit(BasicGameResources); break :jclinit_N66825 BasicGameResources.stringBuffer; }).?, "append", .{ FlagGameResources.ICON });
        _ = Inheritance.call((jclinit_N66872: { Inheritance.clinit(BasicGameResources); break :jclinit_N66872 BasicGameResources.stringBuffer; }).?, "append", .{ string });
        _ = Inheritance.call((jclinit_N66911: { Inheritance.clinit(BasicGameResources); break :jclinit_N66911 BasicGameResources.stringBuffer; }).?, "append", .{ self.ICON_SIZE });
        self.RESOURCE_ICON = Inheritance.upcast(@TypeOf(self.RESOURCE_ICON), Object.toString(Object.of((jclinit_N66968: { Inheritance.clinit(BasicGameResources); break :jclinit_N66968 BasicGameResources.stringBuffer; }))));
        _ = Inheritance.call((jclinit_N66997: { Inheritance.clinit(BasicGameResources); break :jclinit_N66997 BasicGameResources.stringBuffer; }).?, "delete", .{ 0, Inheritance.receiverOf((jclinit_N67026: { Inheritance.clinit(BasicGameResources); break :jclinit_N67026 BasicGameResources.stringBuffer; }).?, "length").length() });
        _ = Inheritance.call((jclinit_N67056: { Inheritance.clinit(BasicGameResources); break :jclinit_N67056 BasicGameResources.stringBuffer; }).?, "append", .{ ROOT });
        _ = Inheritance.call((jclinit_N67095: { Inheritance.clinit(BasicGameResources); break :jclinit_N67095 BasicGameResources.stringBuffer; }).?, "append", .{ FlagGameResources.ICON_BUILD });
        _ = Inheritance.call((jclinit_N67142: { Inheritance.clinit(BasicGameResources); break :jclinit_N67142 BasicGameResources.stringBuffer; }).?, "append", .{ string });
        _ = Inheritance.call((jclinit_N67181: { Inheritance.clinit(BasicGameResources); break :jclinit_N67181 BasicGameResources.stringBuffer; }).?, "append", .{ self.ICON_SIZE });
        self.RESOURCE_ICON_BUILD = Inheritance.upcast(@TypeOf(self.RESOURCE_ICON_BUILD), Object.toString(Object.of((jclinit_N67238: { Inheritance.clinit(BasicGameResources); break :jclinit_N67238 BasicGameResources.stringBuffer; }))));
    }
};

