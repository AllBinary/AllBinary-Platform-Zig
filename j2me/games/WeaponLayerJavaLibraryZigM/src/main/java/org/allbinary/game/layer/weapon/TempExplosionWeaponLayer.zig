// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const WeaponProperties = @import("org/allbinary/game/combat/weapon/WeaponProperties.zig").WeaponProperties;
const RemoteInfo = @import("org/allbinary/game/multiplayer/layer/RemoteInfo.zig").RemoteInfo;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const Movement = @import("org/allbinary/physics/movement/Movement.zig").Movement;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;
const SimpleWeaponLayer = @import("org/allbinary/game/layer/weapon/SimpleWeaponLayer.zig").SimpleWeaponLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TempExplosionWeaponLayer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.weapon.TempExplosionWeaponLayer";
    base: SimpleWeaponLayer = undefined,
    weaponProperties: ?*WeaponProperties = null,
    timeDelayHelper: ?*TimeDelayHelper = null,

    fn initFields(this: *Self) void {
        this.weaponProperties = Inheritance.callStatic(WeaponProperties, "create5", .{ -1, -1, 0, 1000, Inheritance.number(i16, 0) });
        this.timeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 0 });
    }
    

    pub fn create6(name: ?*String, movement: ?*Movement, animationInterface: ?*Animation, rectangle: ?*Rectangle, viewPosition: ?*ViewPositionBase, timeDelay: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit6(name, movement, animationInterface, rectangle, viewPosition, timeDelay);
        return this;
    }

    pub fn jinit6(this: *Self, name: ?*String, movement: ?*Movement, animationInterface: ?*Animation, rectangle: ?*Rectangle, viewPosition: ?*ViewPositionBase, timeDelay: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create8", .{ name, (jclinit_N66011: { Inheritance.clinit(RemoteInfo); break :jclinit_N66011 Inheritance.Declaring(RemoteInfo, "REMOTE_INFO").REMOTE_INFO; }), -1, movement, animationInterface, SimpleWeaponLayer.createDestroyed(), rectangle, viewPosition });
        this.initFields();
        Inheritance.fieldPointer(this.timeDelayHelper.?, "delay").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.timeDelayHelper.?, "delay").*), timeDelay);
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processTick(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        if (Inheritance.call(self.timeDelayHelper.?, "isTime", .{ Inheritance.fieldPointer(GameTickTimeDelayHelperFactory.getInstance().?, "startTime").* })) {
            _ = Inheritance.call(Inheritance.receiver(self, "getCollidableInferface").getCollidableInferface().?, "collide", .{ self, self });
            Inheritance.fieldPointer(self, "totalDamage").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "totalDamage").*), Inheritance.receiver(self, "getInitDamage").getInitDamage() + 1);
        }
        _ = Inheritance.callSuper(&self.base, "processTick", .{ allBinaryLayerManager });
    }
};

