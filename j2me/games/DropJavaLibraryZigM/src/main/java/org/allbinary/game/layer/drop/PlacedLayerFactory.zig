// Generated Code Do Not Modify
// package org.allbinary.game.layer.drop

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AllBinaryLayerFactoryInterface = @import("org/allbinary/layer/AllBinaryLayerFactoryInterface.zig").AllBinaryLayerFactoryInterface;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;

pub const PlacedLayerFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.drop.PlacedLayerFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    list: ?*BasicArrayList = null,
    basicArrayListUtil: ?*BasicArrayListUtil = null,
    var instance: ?*PlacedLayerFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PlacedLayerFactory.create();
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
        this.list = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.basicArrayListUtil = Inheritance.upcast(?*BasicArrayListUtil, BasicArrayListUtil.getInstance());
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
    

    pub fn clear(self: *Self) void {
        _ = Inheritance.call(self.list.?, "clear", .{  });
    }
    

    pub fn getInstance() ?*PlacedLayerFactory {
        Self.jclinit();
        return Inheritance.upcast(?*PlacedLayerFactory, Inheritance.upcast(?*PlacedLayerFactory, PlacedLayerFactory.instance));
    }
    

    pub fn getSize(self: *Self) i32 {
        return Inheritance.call(self.list.?, "size", .{  });
    }
    

    pub fn getRandomInstance(self: *Self) ?*AllBinaryLayerFactoryInterface {
        return Inheritance.upcast(?*AllBinaryLayerFactoryInterface, Inheritance.upcast(?*AllBinaryLayerFactoryInterface, Inheritance.cast(?*AllBinaryLayerFactoryInterface, Inheritance.call(self.basicArrayListUtil.?, "getRandom", .{ self.list }))));
    }
    

    pub fn add(self: *Self, layerInterfaceFactoryInterface: ?*AllBinaryLayerFactoryInterface) void {
        _ = Inheritance.call(self.list.?, "add", .{ layerInterfaceFactoryInterface });
    }
};

