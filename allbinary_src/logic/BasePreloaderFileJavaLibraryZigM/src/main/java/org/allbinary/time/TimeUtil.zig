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
// package org.allbinary.time

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Calendar = @import("java/util/Calendar.zig").Calendar;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const TimeUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.time.TimeUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*TimeUtil = null;
    var calendar: ?*Calendar = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TimeUtil.create();
        calendar = Inheritance.upcast(?*Calendar, Calendar.getInstance());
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
    }
    

    pub fn getInstance() ?*TimeUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TimeUtil, Inheritance.upcast(?*TimeUtil, TimeUtil.instance));
    }
    

    pub fn setCalendar(self: *Self, calendar_: ?*Calendar, yearString: ?*String, monthString: ?*String, dayString: ?*String, hourString: ?*String) void {
        _ = &self;
        const year: i32 = Inheritance.callStatic(Integer, "create1", .{ yearString }).intValue();
        const month: i32 = Inheritance.callStatic(Integer, "create1", .{ monthString }).intValue();
        const day: i32 = Inheritance.callStatic(Integer, "create1", .{ dayString }).intValue();
        const hour: i32 = Inheritance.callStatic(Integer, "create1", .{ hourString }).intValue();
        _ = Inheritance.call(calendar_.?, "set", .{ year, month, day, hour, 0 });
    }
    

    pub fn setCalendarWithTime(self: *Self, calendar_: ?*Calendar, yearString: ?*String, monthString: ?*String, dayString: ?*String, hourString: ?*String, minuteString: ?*String, secondString: ?*String) void {
        _ = &self;
        const year: i32 = Inheritance.callStatic(Integer, "create1", .{ yearString }).intValue();
        const month: i32 = Inheritance.callStatic(Integer, "create1", .{ monthString }).intValue();
        const day: i32 = Inheritance.callStatic(Integer, "create1", .{ dayString }).intValue();
        const hour: i32 = Inheritance.callStatic(Integer, "create1", .{ hourString }).intValue();
        const minute: i32 = Inheritance.callStatic(Integer, "create1", .{ minuteString }).intValue();
        const second: i32 = Inheritance.callStatic(Integer, "create1", .{ secondString }).intValue();
        _ = Inheritance.call(calendar_.?, "set", .{ year, month, day, hour, minute, second });
    }
    

    pub fn setExpirationCalendar(self: *Self, calendar_: ?*Calendar, yearsString: ?*String, monthsString: ?*String, daysString: ?*String, hoursString: ?*String, minutesString: ?*String, secondsString: ?*String) void {
        _ = &self;
        const year: i32 = Inheritance.plus(Inheritance.call(calendar_.?, "get", .{ (jclinit_N66672: { Inheritance.clinit(Calendar); break :jclinit_N66672 Inheritance.Declaring(Calendar, "YEAR").YEAR; }) }), Inheritance.callStatic(Integer, "create1", .{ yearsString }).intValue());
        const month: i32 = Inheritance.plus(Inheritance.call(calendar_.?, "get", .{ (jclinit_N66766: { Inheritance.clinit(Calendar); break :jclinit_N66766 Inheritance.Declaring(Calendar, "MONTH").MONTH; }) }), Inheritance.callStatic(Integer, "create1", .{ monthsString }).intValue());
        const day: i32 = Inheritance.plus(Inheritance.call(calendar_.?, "get", .{ (jclinit_N66860: { Inheritance.clinit(Calendar); break :jclinit_N66860 Inheritance.Declaring(Calendar, "DAY_OF_MONTH").DAY_OF_MONTH; }) }), Inheritance.callStatic(Integer, "create1", .{ daysString }).intValue());
        const hour: i32 = Inheritance.plus(Inheritance.call(calendar_.?, "get", .{ (jclinit_N66954: { Inheritance.clinit(Calendar); break :jclinit_N66954 Inheritance.Declaring(Calendar, "HOUR").HOUR; }) }), Inheritance.callStatic(Integer, "create1", .{ hoursString }).intValue());
        const minute: i32 = Inheritance.plus(Inheritance.call(calendar_.?, "get", .{ (jclinit_N67048: { Inheritance.clinit(Calendar); break :jclinit_N67048 Inheritance.Declaring(Calendar, "MINUTE").MINUTE; }) }), Inheritance.callStatic(Integer, "create1", .{ minutesString }).intValue());
        const second: i32 = Inheritance.plus(Inheritance.call(calendar_.?, "get", .{ (jclinit_N67142: { Inheritance.clinit(Calendar); break :jclinit_N67142 Inheritance.Declaring(Calendar, "SECOND").SECOND; }) }), Inheritance.callStatic(Integer, "create1", .{ secondsString }).intValue());
        _ = Inheritance.call(calendar_.?, "set", .{ year, month, day, hour, minute, second });
    }
    

    pub fn getTotalTime(self: *Self, yearString: ?*String, monthString: ?*String, dayString: ?*String, hourString: ?*String, minuteString: ?*String, secondString: ?*String) i64 {
        const time: i64 = Inheritance.call(TimeUtil.calendar.?, "getTimeInMillis", .{  });
        _ = Inheritance.call(self, "setExpirationCalendar", .{ TimeUtil.calendar, yearString, monthString, dayString, hourString, minuteString, secondString });
        const timeDelta: i64 = Inheritance.call(TimeUtil.calendar.?, "getTimeInMillis", .{  });
        return timeDelta - time;
    }
};

