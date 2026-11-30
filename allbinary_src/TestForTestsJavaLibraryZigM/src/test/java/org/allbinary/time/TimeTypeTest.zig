// Generated Code Do Not Modify
// package org.allbinary.time

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Calendar = @import("java/util/Calendar.zig").Calendar;
const Assertions = @import("org/junit/jupiter/api/Assertions.zig").Assertions;
const DisplayName = @import("org/junit/jupiter/api/DisplayName.zig").DisplayName;
const Test = @import("org/junit/jupiter/api/Test.zig").Test;

pub const TimeTypeTest = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.time.TimeTypeTest";

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn millisForHourLocal(hour: i32) i64 {
        const cal: ?*Calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
        _ = Inheritance.call(cal.?, "set", .{ (jclinit_N65763: { Inheritance.clinit(Calendar); break :jclinit_N65763 Inheritance.Declaring(Calendar, "HOUR_OF_DAY").HOUR_OF_DAY; }), hour });
        _ = Inheritance.call(cal.?, "set", .{ (jclinit_N65810: { Inheritance.clinit(Calendar); break :jclinit_N65810 Inheritance.Declaring(Calendar, "MINUTE").MINUTE; }), 0 });
        _ = Inheritance.call(cal.?, "set", .{ (jclinit_N65853: { Inheritance.clinit(Calendar); break :jclinit_N65853 Inheritance.Declaring(Calendar, "SECOND").SECOND; }), 0 });
        _ = Inheritance.call(cal.?, "set", .{ (jclinit_N65896: { Inheritance.clinit(Calendar); break :jclinit_N65896 Inheritance.Declaring(Calendar, "MILLISECOND").MILLISECOND; }), 0 });
        return cal.?.getTimeInMillis();
    }
    

    pub fn isNight_returnsTrue_for_hours_less_than_6(self: *Self) void {
        _ = &self;
        for (Inheritance.forEachItems(i32, @constCast(&[_]i32{ 0, 1, 2, 3, 4, 5 })[0..])) |h| {
            const util: ?*TimeTypeUtil = Inheritance.upcast(?*TimeTypeUtil, Inheritance.callStatic(TestableTimeTypeUtil, "create1", .{ h }));
            _ = Inheritance.callStatic(Assertions, "assertTrue", .{ util.?.isNight(), String.plus(String.literal("Expected night for hour="), h) });
        }
    }
    

    pub fn isNight_returnsTrue_for_hours_greater_than_18(self: *Self) void {
        _ = &self;
        for (Inheritance.forEachItems(i32, @constCast(&[_]i32{ 19, 20, 21, 22, 23 })[0..])) |h| {
            const util: ?*TimeTypeUtil = Inheritance.upcast(?*TimeTypeUtil, Inheritance.callStatic(TestableTimeTypeUtil, "create1", .{ h }));
            _ = Inheritance.callStatic(Assertions, "assertTrue", .{ util.?.isNight(), String.plus(String.literal("Expected night for hour="), h) });
        }
    }
    

    pub fn isNight_returnsFalse_for_boundary_hours_6_and_18(self: *Self) void {
        _ = &self;
        for (Inheritance.forEachItems(i32, @constCast(&[_]i32{ 6, 18 })[0..])) |h| {
            const util: ?*TimeTypeUtil = Inheritance.upcast(?*TimeTypeUtil, Inheritance.callStatic(TestableTimeTypeUtil, "create1", .{ h }));
            _ = Inheritance.callStatic(Assertions, "assertFalse", .{ util.?.isNight(), String.plus(String.literal("Expected day for boundary hour="), h) });
        }
    }
    

    pub fn getNightOrDay_returns_expected_label(self: *Self) void {
        _ = &self;
        const nightUtil: ?*TimeTypeUtil = Inheritance.upcast(?*TimeTypeUtil, Inheritance.callStatic(TestableTimeTypeUtil, "create1", .{ 0 }));
        _ = Inheritance.callStatic(Assertions, "assertEquals", .{ Inheritance.fieldPointer(nightUtil.?, "NIGHT").*, nightUtil.?.getNightOrDay() });
        const dayUtil: ?*TimeTypeUtil = Inheritance.upcast(?*TimeTypeUtil, Inheritance.callStatic(TestableTimeTypeUtil, "create1", .{ 12 }));
        _ = Inheritance.callStatic(Assertions, "assertEquals", .{ Inheritance.fieldPointer(dayUtil.?, "DAY").*, dayUtil.?.getNightOrDay() });
    }
    

    pub fn getHourOfDay_long_converts_epoch_to_local_hour(self: *Self) void {
        _ = &self;
        const util: ?*TimeTypeUtil = TimeTypeUtil.create();
        for (Inheritance.forEachItems(i32, @constCast(&[_]i32{ 0, 6, 12, 18, 23 })[0..])) |h| {
            const millis: i64 = Inheritance.callStatic(TimeTypeTest, "millisForHourLocal", .{ h });
            _ = Inheritance.callStatic(Assertions, "assertEquals", .{ h, Inheritance.call(util.?, "getHourOfDay", .{ millis }), String.plus(String.literal("Hour mismatch for h="), h) });
        }
    }
    

    pub fn isNight_long_expected_ranges(self: *Self) void {
        _ = &self;
        const util: ?*TimeTypeUtil = TimeTypeUtil.create();
        for (Inheritance.forEachItems(i32, @constCast(&[_]i32{ 0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23 })[0..])) |h| {
            const millis: i64 = Inheritance.callStatic(TimeTypeTest, "millisForHourLocal", .{ h });
            _ = Inheritance.callStatic(Assertions, "assertTrue", .{ Inheritance.call(util.?, "isNight", .{ millis }), String.plus(String.literal("Expected night for hour="), h) });
        }
        for (Inheritance.forEachItems(i32, @constCast(&[_]i32{ 6, 7, 12, 18 })[0..])) |h| {
            const millis: i64 = Inheritance.callStatic(TimeTypeTest, "millisForHourLocal", .{ h });
            _ = Inheritance.callStatic(Assertions, "assertFalse", .{ Inheritance.call(util.?, "isNight", .{ millis }), String.plus(String.literal("Expected day for hour="), h) });
        }
    }
    

    pub fn getNightOrDay_long_consistency(self: *Self) void {
        _ = &self;
        const util: ?*TimeTypeUtil = TimeTypeUtil.create();
        const nightMillis: i64 = Inheritance.callStatic(TimeTypeTest, "millisForHourLocal", .{ 0 });
        const dayMillis: i64 = Inheritance.callStatic(TimeTypeTest, "millisForHourLocal", .{ 12 });
        _ = Inheritance.callStatic(Assertions, "assertEquals", .{ Inheritance.fieldPointer(util.?, "NIGHT").*, Inheritance.call(util.?, "getNightOrDay", .{ nightMillis }) });
        _ = Inheritance.callStatic(Assertions, "assertEquals", .{ Inheritance.fieldPointer(util.?, "DAY").*, Inheritance.call(util.?, "getNightOrDay", .{ dayMillis }) });
    }
    

    pub fn boundaries_day_for_long_based_api(self: *Self) void {
        _ = &self;
        const util: ?*TimeTypeUtil = TimeTypeUtil.create();
        for (Inheritance.forEachItems(i32, @constCast(&[_]i32{ 6, 18 })[0..])) |h| {
            const millis: i64 = Inheritance.callStatic(TimeTypeTest, "millisForHourLocal", .{ h });
            _ = Inheritance.callStatic(Assertions, "assertFalse", .{ Inheritance.call(util.?, "isNight", .{ millis }) });
            _ = Inheritance.callStatic(Assertions, "assertEquals", .{ Inheritance.fieldPointer(util.?, "DAY").*, Inheritance.call(util.?, "getNightOrDay", .{ millis }) });
        }
    }
    

    pub fn constants_accessible_and_stable(self: *Self) void {
        _ = &self;
        const util: ?*TimeTypeUtil = TimeTypeUtil.create();
        _ = Inheritance.callStatic(Assertions, "assertEquals", .{ String.literal("Night"), Inheritance.fieldPointer(util.?, "NIGHT").* });
        _ = Inheritance.callStatic(Assertions, "assertEquals", .{ String.literal("Day"), Inheritance.fieldPointer(util.?, "DAY").* });
    }
    

    pub fn getInstance_returns_same_singleton(self: *Self) void {
        _ = &self;
        const a: ?*TimeTypeUtil = Inheritance.upcast(?*TimeTypeUtil, TimeTypeUtil.getInstance());
        const b: ?*TimeTypeUtil = Inheritance.upcast(?*TimeTypeUtil, TimeTypeUtil.getInstance());
        _ = Inheritance.callStatic(Assertions, "assertSame", .{ a, b });
    }
    pub const TestableTimeTypeUtil = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.time.TestableTimeTypeUtil";
        base: TimeTypeUtil = undefined,
        hour: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(hour: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(hour);
            return this;
        }

        pub fn jinit1(this: *Self1, hour: i32) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.hour = hour;
            Inheritance.bindOverrides(this);
        }
        

        pub fn getHourOfDay(self: *Self1) i32 {
            return self.hour;
        }
    };
};

