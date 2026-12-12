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
// package org.allbinary.game.identification

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;

pub const BasicGroupFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.identification.BasicGroupFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    NAME: ?*String = null,
    NO_SUCH_GROUP: ?*String = null,
    GOOD: ?*Group = null,
    ENEMY: ?*Group = null,
    ENEMY_ON_LEVEL: ?*Group = null,
    NONE: ?*Group = null,
    GOOD_ARRAY: []?*Group = &.{},
    ENEMY_ARRAY: []?*Group = &.{},
    ENEMY_ON_LEVEL_ARRAY: []?*Group = &.{},
    NONE_ARRAY: []?*Group = &.{},
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        this.NAME = String.literal("GROUP_NAME");
        this.NO_SUCH_GROUP = String.literal("No Such Group: ");
        this.GOOD = Inheritance.callStatic(Group, "create2", .{ String.literal("Good Guys"), Inheritance.number(i16, 0) });
        this.ENEMY = Inheritance.callStatic(Group, "create2", .{ String.literal("Bad Guys"), Inheritance.number(i16, 1) });
        this.ENEMY_ON_LEVEL = Inheritance.callStatic(Group, "create2", .{ String.literal("Bad Guys on Level"), Inheritance.number(i16, 2) });
        this.NONE = Inheritance.callStatic(Group, "create2", .{ String.literal("Not On A Team"), Inheritance.number(i16, 3) });
        this.GOOD_ARRAY = (allocator.dupe(?*Group, &[_]?*Group{ Inheritance.upcast(?*Group, this.GOOD) }) catch unreachable);
        this.ENEMY_ARRAY = (allocator.dupe(?*Group, &[_]?*Group{ Inheritance.upcast(?*Group, this.ENEMY) }) catch unreachable);
        this.ENEMY_ON_LEVEL_ARRAY = (allocator.dupe(?*Group, &[_]?*Group{ Inheritance.upcast(?*Group, this.ENEMY), Inheritance.upcast(?*Group, this.ENEMY_ON_LEVEL) }) catch unreachable);
        this.NONE_ARRAY = (allocator.dupe(?*Group, &[_]?*Group{ Inheritance.upcast(?*Group, this.NONE) }) catch unreachable);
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
    

    pub fn getInstance() ?*BasicGroupFactory {
        Self.jclinit();
        if (Object.same(BasicGroupFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            BasicGroupFactory.instance = Inheritance.upcast(@TypeOf(BasicGroupFactory.instance), BasicGroupFactory.create());
        }
        return Inheritance.upcast(?*BasicGroupFactory, Inheritance.upcast(?*BasicGroupFactory, Inheritance.cast(?*BasicGroupFactory, BasicGroupFactory.instance)));
    }
};

