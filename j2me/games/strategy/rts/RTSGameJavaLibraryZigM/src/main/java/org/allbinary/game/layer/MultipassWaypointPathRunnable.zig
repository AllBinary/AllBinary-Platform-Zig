// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ARunnable = @import("org/allbinary/thread/ARunnable.zig").ARunnable;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const MultipassState = @import("org/allbinary/media/graphics/geography/pathfinding/MultipassState.zig").MultipassState;
const PathFindingInfo = @import("org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.zig").PathFindingInfo;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const WaypointBehaviorBase = @import("org/allbinary/game/layer/WaypointBehaviorBase.zig").WaypointBehaviorBase;
const WaypointPathRunnableBase = @import("org/allbinary/game/layer/WaypointPathRunnableBase.zig").WaypointPathRunnableBase;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const MultipassWaypointPathRunnable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.MultipassWaypointPathRunnable";
    pub const java_numeric_methods = .{ .{ "reset2", "reset2" }, };
    base: WaypointPathRunnableBase = undefined,
    logUtil: ?*LogUtil = null,
    basicArrayListUtil: ?*BasicArrayListUtil = null,
    multipassState: ?*MultipassState = null,
    done: bool = false,
    list: ?*BasicArrayList = null,
    pathFindingInfo: ?Object = null,
    FIRST_RUNNABLE: ?*Runnable = null,
    SECOND_RUNNABLE: ?*Runnable = null,
    END_RUNNABLE: ?*Runnable = null,
    ALREADY_ENDED_RUNNABLE: ?*Runnable = null,
    currentPassRunnable: ?*Runnable = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicArrayListUtil = Inheritance.upcast(?*BasicArrayListUtil, BasicArrayListUtil.getInstance());
        this.multipassState = MultipassState.create();
        this.done = false;
        this.list = Inheritance.upcast(?*BasicArrayList, Inheritance.call(this.basicArrayListUtil.?, "getImmutableInstance", .{  }));
        this.pathFindingInfo = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
        this.FIRST_RUNNABLE = Inheritance.upcast(?*Runnable, Inheritance.createInner(FirstRunnable, "create1", .{ this }, this));
        this.SECOND_RUNNABLE = Inheritance.upcast(?*Runnable, Inheritance.createInner(SecondRunnable, "create1", .{ this }, this));
        this.END_RUNNABLE = Inheritance.upcast(?*Runnable, Inheritance.createInner(EndRunnable, "create1", .{ this }, this));
        this.ALREADY_ENDED_RUNNABLE = Inheritance.upcast(?*Runnable, Inheritance.upcast(?*ARunnable, Anonymous1.create(this)));
        this.currentPassRunnable = this.FIRST_RUNNABLE;
    }
    

    pub fn create() *Self {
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
    

    pub fn setRunning(self: *Self, isRunning: bool) void {
        Inheritance.fieldPointer(self, "runningP").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "runningP").*), isRunning);
        if (Inheritance.fieldPointer(self, "runningP").*) {
            _ = Inheritance.call(self, "reset", .{  });
            self.done = false;
        }
    }
    

    pub fn run(self: *Self) void {
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
        { // try
            _ = Inheritance.call(self.currentPassRunnable.?, "run", .{  });
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "RUN").*, e });
//             _ = Inheritance.call(self, "setRunning", .{ false });
    }
    

    pub fn reset2(self: *Self) void {
        Inheritance.fieldPointer(self.multipassState.?, "step").* = 0;
        Inheritance.fieldPointer(self.multipassState.?, "iteration").* = 0;
        Inheritance.fieldPointer(self.multipassState.?, "iteration2").* = 0;
        self.pathFindingInfo = Inheritance.upcast(@TypeOf(self.pathFindingInfo), Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }
    

    pub fn finish(self: *Self) void {
        _ = Inheritance.call(self, "reset2", .{  });
        self.currentPassRunnable = self.ALREADY_ENDED_RUNNABLE;
        self.done = true;
    }
    

    pub fn isDone(self: *Self) bool {
        return self.done;
    }
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.call(self, "reset2", .{  });
        self.currentPassRunnable = self.FIRST_RUNNABLE;
        self.done = false;
    }
    

    pub fn processFirstRunnable(self: *Self) void {
        { // try
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "pathFindingLayer").*.?, "getWaypointRunnableLogHelper", .{  }).?, "start", .{ Inheritance.fieldPointer(self, "pathFindingLayer").* });
            _ = Inheritance.call(self, "reset2", .{  });
            const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.fieldPointer(self, "pathFindingLayer").*.?, "getCurrentGeographicMapCellPosition", .{  }));
            if (Object.isNull(geographicMapCellPosition)) {
                { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("Should never be running here"))}); return; }
            }
            self.pathFindingInfo = Inheritance.upcast(@TypeOf(self.pathFindingInfo), Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "targetPathFindingLayer").*.?, "getWaypointBehavior", .{  }).?, "getWaypoint", .{  }).?, "getPathFindingInfo", .{ geographicMapCellPosition }));
            const localPathFindingInfo: ?*PathFindingInfo = Inheritance.upcast(?*PathFindingInfo, Inheritance.cast(?*PathFindingInfo, self.pathFindingInfo));
            self.list = Inheritance.upcast(@TypeOf(self.list), Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "targetPathFindingLayer").*.?, "getWaypointBehavior", .{  }).?, "getWaypoint", .{  }).?, "getPathsList", .{ geographicMapCellPosition, localPathFindingInfo, self.multipassState }));
            if (!Object.same(self.list, Inheritance.call(self.basicArrayListUtil.?, "getImmutableInstance", .{  }))) {
                _ = Inheritance.call(self.END_RUNNABLE.?, "run", .{  });
            } else {
                self.currentPassRunnable = self.SECOND_RUNNABLE;
            }
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "RUN").*, e });
//             _ = Inheritance.call(self, "setRunning", .{ false });
//             _ = Inheritance.call(self, "finish", .{  });
    }
    

    pub fn processSecondRunnable(self: *Self) void {
        { // try
            const geographicMapCellPosition: ?*GeographicMapCellPosition = Inheritance.upcast(?*GeographicMapCellPosition, Inheritance.call(Inheritance.fieldPointer(self, "pathFindingLayer").*.?, "getCurrentGeographicMapCellPosition", .{  }));
            const localPathFindingInfo: ?*PathFindingInfo = Inheritance.upcast(?*PathFindingInfo, Inheritance.cast(?*PathFindingInfo, self.pathFindingInfo));
            self.list = Inheritance.upcast(@TypeOf(self.list), Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "targetPathFindingLayer").*.?, "getWaypointBehavior", .{  }).?, "getWaypoint", .{  }).?, "getPathsList", .{ geographicMapCellPosition, localPathFindingInfo, self.multipassState }));
            if (!Object.same(self.list, Inheritance.call(self.basicArrayListUtil.?, "getImmutableInstance", .{  }))) {
                _ = Inheritance.call(self.END_RUNNABLE.?, "run", .{  });
            }
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "RUN").*, e });
//             _ = Inheritance.call(self, "setRunning", .{ false });
//             _ = Inheritance.call(self, "finish", .{  });
    }
    

    pub fn processEndRunnable(self: *Self) void {
        { // try
            const waypointBehavior: ?*WaypointBehaviorBase = Inheritance.upcast(?*WaypointBehaviorBase, Inheritance.call(Inheritance.fieldPointer(self, "pathFindingLayer").*.?, "getWaypointBehavior", .{  }));
            _ = Inheritance.call(waypointBehavior.?, "setWaypointPathsList", .{ self.list });
            _ = Inheritance.call(Inheritance.call(Inheritance.fieldPointer(self, "pathFindingLayer").*.?, "getWaypointRunnableLogHelper", .{  }).?, "end", .{ Inheritance.fieldPointer(self, "pathFindingLayer").* });
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "RUN").*, e });
//             _ = Inheritance.call(self, "setRunning", .{ false });
        _ = Inheritance.call(self, "finish", .{  });
    }
    pub const FirstRunnable = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.FirstRunnable";
        base: ARunnable = undefined,
        jouter: ?*Self = null,
        multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(multipassWaypointPathRunnable);
            return this;
        }

        pub fn jinit1(this: *Self1, multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
            Inheritance.bindOverrides(this);
        }
        

        pub fn run(self: *Self1) void {
            _ = Inheritance.call(self.multipassWaypointPathRunnable.?, "processFirstRunnable", .{  });
        }
    };
    //    private boolean first = true;
    pub const SecondRunnable = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.SecondRunnable";
        base: ARunnable = undefined,
        jouter: ?*Self = null,
        multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(multipassWaypointPathRunnable);
            return this;
        }

        pub fn jinit1(this: *Self1, multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
            Inheritance.bindOverrides(this);
        }
        

        pub fn run(self: *Self1) void {
            _ = Inheritance.call(self.multipassWaypointPathRunnable.?, "processSecondRunnable", .{  });
        }
    };
    pub const EndRunnable = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.EndRunnable";
        base: ARunnable = undefined,
        jouter: ?*Self = null,
        multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(multipassWaypointPathRunnable);
            return this;
        }

        pub fn jinit1(this: *Self1, multipassWaypointPathRunnable: ?*MultipassWaypointPathRunnable) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
            Inheritance.bindOverrides(this);
        }
        

        pub fn run(self: *Self1) void {
            _ = Inheritance.call(self.multipassWaypointPathRunnable.?, "processEndRunnable", .{  });
        }
    };

    // Java anonymous class body: new ARunnable() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.MultipassWaypointPathRunnable$1";
        base: ARunnable = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
        

        pub fn run(jself: *Self1) void {
            const self = jself.jouter.?;
            _ = &self;
            _ = &jself;
            _ = &self;
            std.debug.panic("{any}", .{error.RuntimeException});
        }
    };
};

