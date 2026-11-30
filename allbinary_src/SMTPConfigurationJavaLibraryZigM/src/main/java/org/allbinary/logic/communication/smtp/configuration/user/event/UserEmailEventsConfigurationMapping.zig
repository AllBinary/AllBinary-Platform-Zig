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
// package org.allbinary.logic.communication.smtp.configuration.user.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TableMappingInterface = @import("org/allbinary/data/tables/TableMappingInterface.zig").TableMappingInterface;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const UserEmailEventsConfigurationData = @import("org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationData.zig").UserEmailEventsConfigurationData;
const UserEmailEventsConfigurationInterface = @import("org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface.zig").UserEmailEventsConfigurationInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UserEmailEventsConfigurationMapping = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping";
    userEmailEventsConfigurationInterface: ?*UserEmailEventsConfigurationInterface = null,
    // Implements TableMappingInterface

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(userEmailEventsConfigurationInterface: ?*UserEmailEventsConfigurationInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(userEmailEventsConfigurationInterface);
        return this;
    }

    pub fn jinit1(this: *Self, userEmailEventsConfigurationInterface: ?*UserEmailEventsConfigurationInterface) void {
        _ = &this;
        this.initFields();
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        _ = &self;
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        return Inheritance.upcast(?*HashMap, hashMap);
    }
    

    // throws Exception
    pub fn getKey(self: *Self) ?Object {
        _ = &self;
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, (jclinit_N65943: { Inheritance.clinit(UserEmailEventsConfigurationData); break :jclinit_N65943 Inheritance.Declaring(UserEmailEventsConfigurationData, "NAME").NAME; })));
    }
    

    // throws Exception
    pub fn toVector(self: *Self) ?*BasicArrayList {
        _ = &self;
        const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        return Inheritance.upcast(?*BasicArrayList, vector);
    }
};

