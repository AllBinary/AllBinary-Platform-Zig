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
// package org.allbinary.game.configuration.feature

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;

pub const InGameFeatureChoiceGroups = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    hashtable: ?*ABHashtable = null,
    var gameFeatureChoiceGroupsExclusive: ?*InGameFeatureChoiceGroups = null;
    var gameFeatureChoiceGroupsMultiple: ?*InGameFeatureChoiceGroups = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        gameFeatureChoiceGroupsExclusive = InGameFeatureChoiceGroups.create();
        gameFeatureChoiceGroupsMultiple = InGameFeatureChoiceGroups.create();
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
        this.hashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }));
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
    

    pub fn getExclusiveInstance() ?*InGameFeatureChoiceGroups {
        Self.jclinit();
        return Inheritance.upcast(?*InGameFeatureChoiceGroups, Inheritance.upcast(?*InGameFeatureChoiceGroups, InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive));
    }
    

    pub fn getMultipleInstance() ?*InGameFeatureChoiceGroups {
        Self.jclinit();
        return Inheritance.upcast(?*InGameFeatureChoiceGroups, Inheritance.upcast(?*InGameFeatureChoiceGroups, InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple));
    }
    

    pub fn get(self: *Self) ?*ABHashtable {
        return Inheritance.upcast(?*ABHashtable, self.hashtable);
    }
    

    pub fn add(self: *Self, name: ?*String, list: ?*BasicArrayList) void {
        _ = Inheritance.call(self.hashtable.?, "put", .{ name, list });
    }
};

