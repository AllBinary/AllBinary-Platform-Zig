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
// package org.allbinary.media.image.comparison.motion

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Rectangle = @import("java/awt/Rectangle.zig").Rectangle;
// const InputEvent = @import("java/awt/event/InputEvent.zig").InputEvent;
const KeyEvent = @import("java/awt/event/KeyEvent.zig").KeyEvent;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const InputRobotFactory = @import("org/allbinary/input/automation/robot/InputRobotFactory.zig").InputRobotFactory;
const InputRobotInterface = @import("org/allbinary/input/automation/robot/InputRobotInterface.zig").InputRobotInterface;
const TempInputRobotNames = @import("org/allbinary/input/automation/robot/TempInputRobotNames.zig").TempInputRobotNames;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const MotionRectangles = @import("org/allbinary/media/image/comparison/motion/MotionRectangles.zig").MotionRectangles;
const MotionRectanglesResultsEvent = @import("org/allbinary/media/image/comparison/motion/MotionRectanglesResultsEvent.zig").MotionRectanglesResultsEvent;
const MotionRectanglesResultsListener = @import("org/allbinary/media/image/comparison/motion/MotionRectanglesResultsListener.zig").MotionRectanglesResultsListener;
const Thread = @import("java/lang/Thread.zig").Thread;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TestInputForMotionRectanglesResultsWorker = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker";
    pub const java_interfaces = .{ MotionRectanglesResultsListener };
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    index: i64 = 0,
    running: bool = false,
    motionRectanglesVector: ?*BasicArrayList = null,
    // Implements MotionRectanglesResultsListener

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.index = 0;
        this.running = false;
        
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
        this.initFields();
        this.motionRectanglesVector = Inheritance.upcast(@TypeOf(this.motionRectanglesVector), BasicArrayListD.create());
    }
    

    pub fn getMotionRectanglesVector(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.motionRectanglesVector);
    }
    

    pub fn onMotionRectanglesImageComparisonResultsEvent(self: *Self, motionRectanglesImageComparisonResultsEvent: ?*MotionRectanglesResultsEvent) void {
        _ = Inheritance.call(self.getMotionRectanglesVector().?, "add", .{ Inheritance.receiver(motionRectanglesImageComparisonResultsEvent.?, "getMotionRectangles").getMotionRectangles() });
        _ = self.run();
    }
    

    pub fn onEvent(self: *Self, allBinaryEventObject: ?*AllBinaryEventObject) void {
        _ = Inheritance.call(self, "onMotionRectanglesImageComparisonResultsEvent", .{ Inheritance.cast(?*MotionRectanglesResultsEvent, allBinaryEventObject) });
    }
    

    pub fn isRunning(self: *Self) bool {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        return self.running;
    }
    

    pub fn setRunning(self: *Self, running: bool) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        self.running = running;
    }
    

    pub fn run(self: *Self) void {
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
            _ = Inheritance.call(self, "setRunning", .{ true });
            const timeHelper: ?*TimeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ 1000 });
            _ = timeHelper.?.setStartTimeTNT();
            const motionRectangles: ?*MotionRectangles = Inheritance.upcast(?*MotionRectangles, Inheritance.cast(?*MotionRectangles, Inheritance.call(self.getMotionRectanglesVector().?, "get", .{ 0 })));
            const motionRectangleVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, motionRectangles.?.getVector());
            if (motionRectangleVector.?.size() > 0) {
                const rectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.cast(?*Rectangle, Inheritance.call(motionRectangleVector.?, "get", .{ 0 })));
                const robotHashtable: ?*ABHashtable = Inheritance.upcast(?*ABHashtable, Inheritance.receiverOf(InputRobotFactory.getInstance().?, "get").get());
                const inputTypeNameArray: []?Object = Inheritance.receiverOf(Inheritance.receiver(robotHashtable.?, "keySet").keySet().?, "toArray").toArray();
                const size: i32 = @as(i32, @intCast(inputTypeNameArray.len));
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    const inputTypeNameString: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, inputTypeNameArray[@intCast(index)]));
                    const inputRobotInterface: ?*InputRobotInterface = Inheritance.upcast(?*InputRobotInterface, Inheritance.cast(?*InputRobotInterface, Inheritance.call(robotHashtable.?, "get", .{ inputTypeNameString })));
                    _ = Inheritance.call(inputRobotInterface.?, "mouseMoveToTarget", .{ rectangle });
                    if (Inheritance.call(inputRobotInterface.?.getName().?, "compareTo", .{ (jclinit_N67357: { Inheritance.clinit(TempInputRobotNames); break :jclinit_N67357 Inheritance.Declaring(TempInputRobotNames, "DX_NAME").DX_NAME; }) }) == 0) {
                        _ = Inheritance.call(inputRobotInterface.?, "mousePress", .{ (jclinit_N67405: { Inheritance.clinit(InputEvent); break :jclinit_N67405 Inheritance.Declaring(InputEvent, "BUTTON1_MASK").BUTTON1_MASK; }) });
                        _ = (std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(300), .awake) catch {});
                        _ = Inheritance.call(inputRobotInterface.?, "mouseRelease", .{ (jclinit_N67471: { Inheritance.clinit(InputEvent); break :jclinit_N67471 Inheritance.Declaring(InputEvent, "BUTTON1_MASK").BUTTON1_MASK; }) });
                        _ = Inheritance.call(inputRobotInterface.?, "mousePress", .{ (jclinit_N67510: { Inheritance.clinit(InputEvent); break :jclinit_N67510 Inheritance.Declaring(InputEvent, "BUTTON2_MASK").BUTTON2_MASK; }) });
                        _ = (std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(300), .awake) catch {});
                        _ = Inheritance.call(inputRobotInterface.?, "mouseRelease", .{ (jclinit_N67576: { Inheritance.clinit(InputEvent); break :jclinit_N67576 Inheritance.Declaring(InputEvent, "BUTTON2_MASK").BUTTON2_MASK; }) });
                        _ = Inheritance.call(inputRobotInterface.?, "mousePress", .{ (jclinit_N67615: { Inheritance.clinit(InputEvent); break :jclinit_N67615 Inheritance.Declaring(InputEvent, "BUTTON3_MASK").BUTTON3_MASK; }) });
                        _ = (std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(300), .awake) catch {});
                        _ = Inheritance.call(inputRobotInterface.?, "mouseRelease", .{ (jclinit_N67681: { Inheritance.clinit(InputEvent); break :jclinit_N67681 Inheritance.Declaring(InputEvent, "BUTTON3_MASK").BUTTON3_MASK; }) });
                        _ = Inheritance.call(inputRobotInterface.?, "keyPress", .{ (jclinit_N67720: { Inheritance.clinit(KeyEvent); break :jclinit_N67720 Inheritance.Declaring(KeyEvent, "VK_1").VK_1; }) });
                        _ = (std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(300), .awake) catch {});
                        _ = Inheritance.call(inputRobotInterface.?, "keyRelease", .{ (jclinit_N67786: { Inheritance.clinit(KeyEvent); break :jclinit_N67786 Inheritance.Declaring(KeyEvent, "VK_1").VK_1; }) });
                        _ = Inheritance.call(inputRobotInterface.?, "keyPress", .{ (jclinit_N67825: { Inheritance.clinit(KeyEvent); break :jclinit_N67825 Inheritance.Declaring(KeyEvent, "VK_2").VK_2; }) });
                        _ = (std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(300), .awake) catch {});
                        _ = Inheritance.call(inputRobotInterface.?, "keyRelease", .{ (jclinit_N67891: { Inheritance.clinit(KeyEvent); break :jclinit_N67891 Inheritance.Declaring(KeyEvent, "VK_2").VK_2; }) });
                        _ = Inheritance.call(inputRobotInterface.?, "keyPress", .{ (jclinit_N67930: { Inheritance.clinit(KeyEvent); break :jclinit_N67930 Inheritance.Declaring(KeyEvent, "VK_3").VK_3; }) });
                        _ = (std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(300), .awake) catch {});
                        _ = Inheritance.call(inputRobotInterface.?, "keyRelease", .{ (jclinit_N67996: { Inheritance.clinit(KeyEvent); break :jclinit_N67996 Inheritance.Declaring(KeyEvent, "VK_3").VK_3; }) });
                        _ = Inheritance.call(inputRobotInterface.?, "keyPress", .{ (jclinit_N68035: { Inheritance.clinit(KeyEvent); break :jclinit_N68035 Inheritance.Declaring(KeyEvent, "VK_4").VK_4; }) });
                        _ = (std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(300), .awake) catch {});
                        _ = Inheritance.call(inputRobotInterface.?, "keyRelease", .{ (jclinit_N68101: { Inheritance.clinit(KeyEvent); break :jclinit_N68101 Inheritance.Declaring(KeyEvent, "VK_4").VK_4; }) });
                        _ = Inheritance.call(inputRobotInterface.?, "keyPress", .{ (jclinit_N68140: { Inheritance.clinit(KeyEvent); break :jclinit_N68140 Inheritance.Declaring(KeyEvent, "VK_F1").VK_F1; }) });
                        _ = (std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(300), .awake) catch {});
                        _ = Inheritance.call(inputRobotInterface.?, "keyRelease", .{ (jclinit_N68206: { Inheritance.clinit(KeyEvent); break :jclinit_N68206 Inheritance.Declaring(KeyEvent, "VK_F1").VK_F1; }) });
                    }
                    }
                }
            }
            self.index += 1;
            _ = Inheritance.call(self.getMotionRectanglesVector().?, "remove", .{ motionRectangles });
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.plus(Inheritance.fieldPointer(CommonLabels.getInstance().?, "ELAPSED").*, timeHelper.?.getElapsedTNT()), self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "END").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
    }
};

