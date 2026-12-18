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
// package org.allbinary.game.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GameConfiguration = @import("org/allbinary/game/configuration/GameConfiguration.zig").GameConfiguration;

pub const GameConfigurationSingleton = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.GameConfigurationSingleton";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    list: ?*BasicArrayList = null,
    hashtable: ?*ABHashtable = null,
    var SINGLETON: ?*GameConfigurationSingleton = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = GameConfigurationSingleton.create();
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
        _ = this;
        
        
    }
    

    pub fn getInstance() ?*GameConfigurationSingleton {
        Self.jclinit();
        return Inheritance.upcast(?*GameConfigurationSingleton, Inheritance.upcast(?*GameConfigurationSingleton, GameConfigurationSingleton.SINGLETON));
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
        this.list = Inheritance.upcast(@TypeOf(this.list), BasicArrayListD.create());
        this.hashtable = Inheritance.upcast(@TypeOf(this.hashtable), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }));
    }
    

    pub fn getInstanceByName(self: *Self, name: ?*String) ?*GameConfiguration {
        return Inheritance.upcast(?*GameConfiguration, Inheritance.upcast(?*GameConfiguration, Inheritance.cast(?*GameConfiguration, Inheritance.call(self.hashtable.?, "get", .{ name }))));
    }
    

    pub fn getOptionsBasicArrayList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.list);
    }
    

    pub fn add(self: *Self, gameConfiguration: ?*GameConfiguration) void {
        _ = Inheritance.call(self.list.?, "add", .{ gameConfiguration });
    }
    

    pub fn getHashtable(self: *Self) ?*ABHashtable {
        return Inheritance.upcast(?*ABHashtable, self.hashtable);
    }
};

