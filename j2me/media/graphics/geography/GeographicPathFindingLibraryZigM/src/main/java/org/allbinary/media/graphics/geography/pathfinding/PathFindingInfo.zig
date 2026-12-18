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
// package org.allbinary.media.graphics.geography.pathfinding

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const GeographicPathFinderBase = @import("org/allbinary/media/graphics/geography/pathfinding/GeographicPathFinderBase.zig").GeographicPathFinderBase;
const PathFindingInfoInterface = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingInfoInterface.zig").PathFindingInfoInterface;
const PathFindingNode = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingNode.zig").PathFindingNode;
const PathFindingNodeCostInfoFactoryBase = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase.zig").PathFindingNodeCostInfoFactoryBase;

pub const PathFindingInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo";
    pub const java_virtual = true;
    pub const java_interfaces = .{ PathFindingInfoInterface };
    jdynamic: ?Object = null,
    pathFinder: ?*GeographicPathFinderBase = null,
    startPathFindingNodeList: ?*BasicArrayList = null,
    endPathFindingNodeList: ?*BasicArrayList = null,
    pathFindingNodeCostInfoFactoryInterface: ?*PathFindingNodeCostInfoFactoryBase = null,
    // Implements PathFindingInfoInterface
    pub var NULL_PATH_FINDING_INFO: ?*PathFindingInfo = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_PATH_FINDING_INFO = Inheritance.callStatic(PathFindingInfo, "create3", .{ (jclinit_N65690: { Inheritance.clinit(PathFindingNodeCostInfoFactoryBase); break :jclinit_N65690 Inheritance.Declaring(PathFindingNodeCostInfoFactoryBase, "NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE").NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE; }), Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }), Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }) });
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
        this.pathFinder = Inheritance.upcast(?*GeographicPathFinderBase, (jclinit_N65786: { Inheritance.clinit(GeographicPathFinderBase); break :jclinit_N65786 Inheritance.Declaring(GeographicPathFinderBase, "NULL_GEOGRAPHIC_PATH_FINDER_BASE").NULL_GEOGRAPHIC_PATH_FINDER_BASE; }));
        
        
        
    }
    

    pub fn create3(pathFindingNodeCostInfoFactoryInterface: ?*PathFindingNodeCostInfoFactoryBase, startPathFindingNodeList: ?*BasicArrayList, endPathFindingNodeList: ?*BasicArrayList) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList);
        return this;
    }

    pub fn jinit3(this: *Self, pathFindingNodeCostInfoFactoryInterface: ?*PathFindingNodeCostInfoFactoryBase, startPathFindingNodeList: ?*BasicArrayList, endPathFindingNodeList: ?*BasicArrayList) void {
        _ = &this;
        this.initFields();
        this.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface;
        this.startPathFindingNodeList = startPathFindingNodeList;
        this.endPathFindingNodeList = endPathFindingNodeList;
    }
    

    pub fn getStartPathFindingNodeList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.startPathFindingNodeList);
    }
    

    pub fn getEndPathFindingNodeList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.endPathFindingNodeList);
    }
    

    pub fn getPathFinder(self: *Self) ?*GeographicPathFinderBase {
        return Inheritance.upcast(?*GeographicPathFinderBase, self.pathFinder);
    }
    

    pub fn addStartPathFindingNode(self: *Self, startPathFindingNode: ?*PathFindingNode) void {
        _ = Inheritance.call(self.startPathFindingNodeList.?, "add", .{ startPathFindingNode });
    }
    

    pub fn addEndPathFindingNode(self: *Self, endPathFindingNode: ?*PathFindingNode) void {
        _ = Inheritance.call(self.endPathFindingNodeList.?, "add", .{ endPathFindingNode });
    }
    

    pub fn setPathFinder(self: *Self, pathFinder: ?*GeographicPathFinderBase) void {
        self.pathFinder = pathFinder;
    }
    

    pub fn getPathFindingNodeCostInfoFactoryInterface(self: *Self) ?*PathFindingNodeCostInfoFactoryBase {
        return Inheritance.upcast(?*PathFindingNodeCostInfoFactoryBase, self.pathFindingNodeCostInfoFactoryInterface);
    }
};

