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
// package org.allbinary.game.part

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CountedPickedUpLayerInterfaceFactory = @import("org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactory.zig").CountedPickedUpLayerInterfaceFactory;
const CountedPickedUpLayerInterfaceFactoryPool = @import("org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactoryPool.zig").CountedPickedUpLayerInterfaceFactoryPool;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const CountedLayerInterfaceFactoryPart = @import("org/allbinary/game/part/CountedLayerInterfaceFactoryPart.zig").CountedLayerInterfaceFactoryPart;
const PartInterface = @import("org/allbinary/game/part/PartInterface.zig").PartInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const MakeCountedPartsSingletonArrayFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.part.MakeCountedPartsSingletonArrayFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    list: ?*BasicArrayList = null,
    var instance: ?*MakeCountedPartsSingletonArrayFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = MakeCountedPartsSingletonArrayFactory.create();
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
        this.list = Inheritance.upcast(?*BasicArrayList, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }));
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
    

    pub fn getInstance() ?*MakeCountedPartsSingletonArrayFactory {
        Self.jclinit();
        return Inheritance.upcast(?*MakeCountedPartsSingletonArrayFactory, Inheritance.upcast(?*MakeCountedPartsSingletonArrayFactory, MakeCountedPartsSingletonArrayFactory.instance));
    }
    

    // throws Exception
    pub fn getUpdated(self: *Self, partInterfaceArray: []?*PartInterface) []?*PartInterface {
        self.list = Inheritance.upcast(@TypeOf(self.list), BasicArrayListD.create());
        {
            var index: i32 = 0;
            while (index < @as(i32, @intCast(partInterfaceArray.len))) : (index += 1) {
            _ = Inheritance.call(self.list.?, "add", .{ partInterfaceArray[@intCast(index)] });
            }
        }
        const countedBasicArrayList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(CountedPickedUpLayerInterfaceFactoryPool.getInstance().?, "getList", .{  }));
        var layerInterfaceFactoryInterface: ?*CountedPickedUpLayerInterfaceFactory = null;
        const size: i32 = Inheritance.call(countedBasicArrayList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            layerInterfaceFactoryInterface = Inheritance.upcast(@TypeOf(layerInterfaceFactoryInterface), Inheritance.cast(?*CountedPickedUpLayerInterfaceFactory, Inheritance.fieldPointer(countedBasicArrayList.?, "objectArray").*[@intCast(index)]));
            _ = Inheritance.call(self.list.?, "add", .{ Inheritance.callStatic(CountedLayerInterfaceFactoryPart, "create2", .{ 0, layerInterfaceFactoryInterface }) });
            }
        }
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Total Parts: ") });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.call(self.list.?, "size", .{  }) });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Counted: ") });
        _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.call(countedBasicArrayList.?, "size", .{  }) });
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").* });
        const newPartInterfaceArray: []?*PartInterface = array_N66812: { const array_N66812_array = Inheritance.allocateArray(?*PartInterface, @intCast(Inheritance.call(self.list.?, "size", .{  }))) catch unreachable; @memset(array_N66812_array, null); break :array_N66812 array_N66812_array; };
        const newSize: i32 = @as(i32, @intCast(newPartInterfaceArray.len));
        {
            var index: i32 = 0;
            while (index < newSize) : (index += 1) {
            newPartInterfaceArray[@intCast(index)] = Inheritance.upcast(@TypeOf(newPartInterfaceArray[@intCast(index)]), Inheritance.cast(?*PartInterface, Inheritance.call(self.list.?, "get", .{ index })));
            }
        }
        return newPartInterfaceArray;
    }
};

