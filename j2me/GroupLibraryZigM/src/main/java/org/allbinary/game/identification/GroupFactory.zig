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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;

pub const GroupFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.identification.GroupFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    NULL_GROUP_ARRAY: []?*Group = &.{},
    list: ?*BasicArrayList = null,
    index: i32 = 0,
    var instance: ?*GroupFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GroupFactory.create();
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
        this.NULL_GROUP_ARRAY = array_N65901: { const array_N65901_array = Inheritance.allocateArray(?*Group, @intCast(0)) catch unreachable; @memset(array_N65901_array, null); break :array_N65901 array_N65901_array; };
        this.list = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.index = 0;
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
    

    pub fn getInstance() ?*GroupFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GroupFactory, Inheritance.upcast(?*GroupFactory, GroupFactory.instance));
    }
    

    pub fn getNextGroup(self: *Self) ?*Group {
        const group: ?*Group = Inheritance.upcast(?*Group, Inheritance.cast(?*Group, Inheritance.fieldPointer(self.list.?, "objectArray").*[@intCast(self.index)]));
        self.index += 1;
        return Inheritance.upcast(?*Group, group);
    }
    

    pub fn getNextGroupByName(self: *Self, name: ?*String) ?*Group {
        const group: ?*Group = Inheritance.upcast(?*Group, Inheritance.call(self, "getNextGroup", .{  }));
        _ = Inheritance.call(group.?, "setName", .{ name });
        return Inheritance.upcast(?*Group, group);
    }
    

    pub fn init(self: *Self, groups: i16, nameArray: []?*String) void {
        const stringMaker: ?*StringMaker = StringMaker.create();
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        const TEAM: ?*String = String.literal("Team ");
        _ = Inheritance.call(self.list.?, "clear", .{  });
        self.index = 0;
        var size: i32 = Inheritance.call(self.list.?, "size", .{  });
        var name: ?*String = null;
        while (size < Inheritance.number(i32, groups)) {
            name = Inheritance.upcast(@TypeOf(name), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
            if (size < @as(i32, @intCast(nameArray.len))) {
                name = Inheritance.upcast(@TypeOf(name), nameArray[@intCast(size)]);
            } else {
                _ = Inheritance.call(stringMaker.?, "delete", .{ 0, Inheritance.call(stringMaker.?, "length", .{  }) });
                name = Inheritance.upcast(@TypeOf(name), Object.toString(Object.of(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ TEAM }).?, "appendint", .{ size }))));
            }
            _ = Inheritance.call(self.list.?, "add", .{ Inheritance.callStatic(Group, "create2", .{ name, Inheritance.number(i16, (size + 3)) }) });
            size += 1;
        }
    }
};

