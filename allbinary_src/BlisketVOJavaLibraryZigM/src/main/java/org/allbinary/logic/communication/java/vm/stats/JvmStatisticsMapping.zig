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
// package org.allbinary.logic.communication.java.vm.stats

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
const JvmStatistics = @import("org/allbinary/logic/communication/java/vm/stats/JvmStatistics.zig").JvmStatistics;
const JvmStatisticsData = @import("org/allbinary/logic/communication/java/vm/stats/JvmStatisticsData.zig").JvmStatisticsData;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const JvmStatisticsMapping = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsMapping";
    base: JvmStatistics = undefined,
    // Implements TableMappingInterface
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{  });
        Inheritance.bindOverrides(this);
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N65850: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N65850 Inheritance.Declaring(JvmStatisticsData, "FREE_MEMORY_BYTES").FREE_MEMORY_BYTES; }), Inheritance.receiver(self, "getFreeMemoryBytesString").getFreeMemoryBytesString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N65900: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N65900 Inheritance.Declaring(JvmStatisticsData, "FREE_MEMORY_KILOBYTES").FREE_MEMORY_KILOBYTES; }), Inheritance.receiver(self, "getFreeMemoryKilobytesString").getFreeMemoryKilobytesString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N65950: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N65950 Inheritance.Declaring(JvmStatisticsData, "FREE_MEMORY_MEGABYTES").FREE_MEMORY_MEGABYTES; }), Inheritance.receiver(self, "getFreeMemoryMegabytesString").getFreeMemoryMegabytesString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66000: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N66000 Inheritance.Declaring(JvmStatisticsData, "MAX_MEMORY_BYTES").MAX_MEMORY_BYTES; }), Inheritance.receiver(self, "getMaxMemoryBytesString").getMaxMemoryBytesString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66050: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N66050 Inheritance.Declaring(JvmStatisticsData, "MAX_MEMORY_KILOBYTES").MAX_MEMORY_KILOBYTES; }), Inheritance.receiver(self, "getMaxMemoryKilobytesString").getMaxMemoryKilobytesString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66100: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N66100 Inheritance.Declaring(JvmStatisticsData, "MAX_MEMORY_MEGABYTES").MAX_MEMORY_MEGABYTES; }), Inheritance.receiver(self, "getMaxMemoryMegabytesString").getMaxMemoryMegabytesString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66150: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N66150 Inheritance.Declaring(JvmStatisticsData, "NUMBER_OF_THREADS").NUMBER_OF_THREADS; }), Inheritance.receiver(self, "getNumberOfThreadsString").getNumberOfThreadsString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66200: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N66200 Inheritance.Declaring(JvmStatisticsData, "TOTAL_MEMORY_BYTES").TOTAL_MEMORY_BYTES; }), Inheritance.receiver(self, "getTotalMemoryBytesString").getTotalMemoryBytesString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66250: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N66250 Inheritance.Declaring(JvmStatisticsData, "TOTAL_MEMORY_KILOBYTES").TOTAL_MEMORY_KILOBYTES; }), Inheritance.receiver(self, "getTotalMemoryKilobytesString").getTotalMemoryKilobytesString() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N66300: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N66300 Inheritance.Declaring(JvmStatisticsData, "TOTAL_MEMORY_MEGABYTES").TOTAL_MEMORY_MEGABYTES; }), Inheritance.receiver(self, "getTotalMemoryMegabytesString").getTotalMemoryMegabytesString() });
        return Inheritance.upcast(?*HashMap, hashMap);
    }
    

    // throws Exception
    pub fn getKey(self: *Self) ?Object {
        _ = &self;
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, (jclinit_N66375: { Inheritance.clinit(JvmStatisticsData); break :jclinit_N66375 Inheritance.Declaring(JvmStatisticsData, "NAME").NAME; })));
    }
    

    // throws Exception
    pub fn toVector(self: *Self) ?*BasicArrayList {
        const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getFreeMemoryBytesString").getFreeMemoryBytesString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getFreeMemoryKilobytesString").getFreeMemoryKilobytesString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getFreeMemoryMegabytesString").getFreeMemoryMegabytesString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getMaxMemoryBytesString").getMaxMemoryBytesString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getMaxMemoryKilobytesString").getMaxMemoryKilobytesString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getMaxMemoryMegabytesString").getMaxMemoryMegabytesString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getNumberOfThreadsString").getNumberOfThreadsString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getTotalMemoryBytesString").getTotalMemoryBytesString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getTotalMemoryKilobytesString").getTotalMemoryKilobytesString() });
        _ = Inheritance.call(vector.?, "add", .{ Inheritance.receiver(self, "getTotalMemoryMegabytesString").getTotalMemoryMegabytesString() });
        return Inheritance.upcast(?*BasicArrayList, vector);
    }
};

