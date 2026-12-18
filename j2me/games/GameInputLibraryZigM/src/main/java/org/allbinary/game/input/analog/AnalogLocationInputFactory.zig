// Generated Code Do Not Modify
// package org.allbinary.game.input.analog

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const AnalogLocationInput = @import("org/allbinary/game/input/analog/AnalogLocationInput.zig").AnalogLocationInput;

pub const AnalogLocationInputFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.input.analog.AnalogLocationInputFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    list: ?*BasicArrayList = null,
    var instance: ?*AnalogLocationInputFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AnalogLocationInputFactory.create();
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
    }
    

    pub fn getInstance() ?*AnalogLocationInputFactory {
        Self.jclinit();
        return Inheritance.upcast(?*AnalogLocationInputFactory, Inheritance.upcast(?*AnalogLocationInputFactory, AnalogLocationInputFactory.instance));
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
    

    pub fn addPlayer(self: *Self, playerInputId: i32) void {
        var analogLocationInput: ?*AnalogLocationInput = Inheritance.upcast(?*AnalogLocationInput, (jclinit_N65821: { Inheritance.clinit(AnalogLocationInput); break :jclinit_N65821 Inheritance.Declaring(AnalogLocationInput, "NULL_ANALOG_LOCATION_INPUT").NULL_ANALOG_LOCATION_INPUT; }));
        if (playerInputId < Inheritance.call(self.list.?, "size", .{  })) {
            analogLocationInput = Inheritance.upcast(@TypeOf(analogLocationInput), Inheritance.cast(?*AnalogLocationInput, Inheritance.call(self.list.?, "get", .{ playerInputId })));
        }
        if (Object.same(analogLocationInput, (jclinit_N65970: { Inheritance.clinit(AnalogLocationInput); break :jclinit_N65970 Inheritance.Declaring(AnalogLocationInput, "NULL_ANALOG_LOCATION_INPUT").NULL_ANALOG_LOCATION_INPUT; }))) {
            analogLocationInput = Inheritance.callStatic(AnalogLocationInput, "create1", .{ playerInputId });
            _ = Inheritance.call(self.list.?, "add", .{ analogLocationInput });
        }
    }
    

    pub fn getInstanceForPlayer(self: *Self, playerInputId: i32) ?*AnalogLocationInput {
        return Inheritance.upcast(?*AnalogLocationInput, Inheritance.upcast(?*AnalogLocationInput, Inheritance.cast(?*AnalogLocationInput, Inheritance.call(self.list.?, "get", .{ playerInputId }))));
    }
    

    pub fn getList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.list);
    }
};

