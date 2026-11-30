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
// package org.allbinary.input.automation.actions.script.condition.processors.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const InputEvent = @import("java/awt/event/InputEvent.zig").InputEvent;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const DomNodeHelper = @import("org/allbinary/data/tree/dom/DomNodeHelper.zig").DomNodeHelper;
const DomSearchHelper = @import("org/allbinary/data/tree/dom/DomSearchHelper.zig").DomSearchHelper;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BooleanFactory = @import("org/allbinary/logic/java/bool/BooleanFactory.zig").BooleanFactory;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const NodeList = @import("org/w3c/dom/NodeList.zig").NodeList;
const Point = BasicProfileActionScriptInput.Point;
const BasicProfileActionScriptInput = @import("org/allbinary/input/automation/actions/script/condition/processors/input/BasicProfileActionScriptInput.zig").BasicProfileActionScriptInput;
const MouseActionScriptInputData = @import("org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputData.zig").MouseActionScriptInputData;
const MouseActionScriptInputInterface = @import("org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputInterface.zig").MouseActionScriptInputInterface;
const MouseActionScriptInputJPanel = @import("org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputJPanel.zig").MouseActionScriptInputJPanel;
const MouseInputAutomationProcessor = @import("org/allbinary/input/automation/actions/script/condition/processors/input/MouseInputAutomationProcessor.zig").MouseInputAutomationProcessor;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const MouseActionScriptInput = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput";
    pub const java_interfaces = .{ MouseActionScriptInputInterface };
    base: BasicProfileActionScriptInput = undefined,
    logUtil: ?*LogUtil = null,
    point: ?*Point = null,
    buttons: i32 = 0,
    mouseActionScriptInputJPanel: ?*MouseActionScriptInputJPanel = null,
    // Implements MouseActionScriptInputInterface
    const NAME: ?*String = String.literal("Mouse");

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        this.buttons = 0;
        
    }
    

    pub fn create1(node: ?*Node) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(node);
        return this;
    }

    pub fn jinit1(this: *Self, node: ?*Node) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ MouseActionScriptInput.NAME, node });
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        this.point = Point.create();
        const actionNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N66332: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N66332 Inheritance.Declaring(MouseActionScriptInputData, "NAME").NAME; }), node.?.getChildNodes() }));
        if (!Object.isNull(actionNode)) {
            const nodeList: ?*NodeList = Inheritance.upcast(?*NodeList, actionNode.?.getChildNodes());
            {
                var index: i32 = 0;
                while (Inheritance.arithmetic(.less, index, nodeList.?.getLength())) : (index += 1) {
                const childNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(nodeList.?, "item", .{ index }));
                if (Inheritance.call(childNode.?.getNodeName().?, "compareTo", .{ (jclinit_N66573: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N66573 Inheritance.Declaring(MouseActionScriptInputData, "BUTTONS").BUTTONS; }) }) == 0) {
                    const buttons: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ childNode }));
                    _ = Inheritance.call(this, "setButtonClicks", .{ Inheritance.receiverOf(Inheritance.callStatic(Integer, "valueOf", .{ buttons }).?, "intValue").intValue() });
                } else if (Inheritance.call(childNode.?.getNodeName().?, "compareTo", .{ (jclinit_N66628: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N66628 Inheritance.Declaring(MouseActionScriptInputData, "MOVE").MOVE; }) }) == 0) {
                    const mouseXNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N66714: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N66714 Inheritance.Declaring(MouseActionScriptInputData, "MOVE_X").MOVE_X; }), childNode.?.getChildNodes() }));
                    const mouseXString: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ mouseXNode }));
                    const mouseXInteger: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ mouseXString }));
                    const mouseYNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ (jclinit_N66900: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N66900 Inheritance.Declaring(MouseActionScriptInputData, "MOVE_Y").MOVE_Y; }), childNode.?.getChildNodes() }));
                    const mouseYString: ?*String = Inheritance.upcast(?*String, Inheritance.callStatic(DomNodeHelper, "getTextNodeValue", .{ mouseYNode }));
                    const mouseYInteger: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ mouseYString }));
                    const newPoint: ?*Point = Inheritance.callStatic(Point, "create2", .{ mouseXInteger.?.intValue(), mouseYInteger.?.intValue() });
                    _ = Inheritance.call(this, "setPoint", .{ newPoint });
                } else {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Action Script Input Unknown Node") }; break :exception error.Exception; }});
                }
                }
            }
        } else {
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Action Script Input Node Null") }; break :exception error.Exception; }});
        }
        _ = Inheritance.call(this, "setAllowsChildren", .{ false });
        this.mouseActionScriptInputJPanel = Inheritance.callStatic(MouseActionScriptInputJPanel, "create1", .{ this });
        Inheritance.bindOverrides(this);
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
        Inheritance.construct(&this.base, "create1", .{ MouseActionScriptInput.NAME });
        this.initFields();
        this.point = Point.create();
        _ = Inheritance.call(this, "setAllowsChildren", .{ false });
        this.mouseActionScriptInputJPanel = Inheritance.callStatic(MouseActionScriptInputJPanel, "create1", .{ this });
        Inheritance.bindOverrides(this);
    }
    

    pub fn setPoint(self: *Self, point: ?*Point) void {
        self.point = point;
    }
    

    pub fn getPoint(self: *Self) ?*Point {
        return Inheritance.upcast(?*Point, self.point);
    }
    

    pub fn getButtonClicks(self: *Self) i32 {
        return self.buttons;
    }
    

    pub fn setButtonClicks(self: *Self, buttons: i32) void {
        self.buttons = buttons;
    }
    

    pub fn showDialog(self: *Self) void {
        _ = Inheritance.call(Inheritance.receiver(self.mouseActionScriptInputJPanel.?, "getMouseActionJDialog").getMouseActionJDialog().?, "setVisible", .{ true });
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N67969: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N67969 Inheritance.Declaring(MouseActionScriptInputData, "BUTTONS").BUTTONS; }), String.valueOf(self.getButtonClicks()) });
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("HashMap: "), Object.toString(Object.of(hashMap))), self, String.literal("toHashMap()") });
        return Inheritance.upcast(?*HashMap, hashMap);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callSuper(&self.base, "toXmlNode", .{ document }));
        const mouseNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(ModDomHelper, "createNodeWithValueNodes", .{ document, (jclinit_N68207: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N68207 Inheritance.Declaring(MouseActionScriptInputData, "NAME").NAME; }), self.toHashMap() }));
        _ = Inheritance.call(node.?, "appendChild", .{ mouseNode });
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N68354: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N68354 Inheritance.Declaring(MouseActionScriptInputData, "MOVE_X").MOVE_X; }), String.valueOf(Inheritance.fieldPointer(self.getPoint().?, "x").*) });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N68431: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N68431 Inheritance.Declaring(MouseActionScriptInputData, "MOVE_Y").MOVE_Y; }), String.valueOf(Inheritance.fieldPointer(self.getPoint().?, "y").*) });
        _ = Inheritance.call(mouseNode.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNodeWithValueNodes", .{ document, (jclinit_N68533: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N68533 Inheritance.Declaring(MouseActionScriptInputData, "MOVE").MOVE; }), hashMap }) });
        return Inheritance.upcast(?*Node, node);
    }
    

    // throws Exception
    pub fn process(self: *Self, frame: ?*Long) void {
        _ = frame;
        _ = Inheritance.callStatic(MouseInputAutomationProcessor, "process", .{ self });
    }
    

    pub fn log(self: *Self) void {
        const buttonStringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(buttonStringBuffer.?, "append", .{ String.literal("1: ") });
        const booleanFactory: ?*BooleanFactory = Inheritance.upcast(?*BooleanFactory, BooleanFactory.getInstance());
        if ((self.getButtonClicks() & (jclinit_N68858: { Inheritance.clinit(InputEvent); break :jclinit_N68858 Inheritance.Declaring(InputEvent, "BUTTON1_MASK").BUTTON1_MASK; })) != 0) {
            _ = Inheritance.call(buttonStringBuffer.?, "append", .{ Inheritance.fieldPointer(booleanFactory.?, "TRUE_STRING").* });
        } else {
            _ = Inheritance.call(buttonStringBuffer.?, "append", .{ Inheritance.fieldPointer(booleanFactory.?, "FALSE_STRING").* });
        }
        _ = Inheritance.call(buttonStringBuffer.?, "append", .{ String.literal(" 2: ") });
        if ((self.getButtonClicks() & (jclinit_N69026: { Inheritance.clinit(InputEvent); break :jclinit_N69026 Inheritance.Declaring(InputEvent, "BUTTON2_MASK").BUTTON2_MASK; })) != 0) {
            _ = Inheritance.call(buttonStringBuffer.?, "append", .{ Inheritance.fieldPointer(booleanFactory.?, "TRUE_STRING").* });
        } else {
            _ = Inheritance.call(buttonStringBuffer.?, "append", .{ Inheritance.fieldPointer(booleanFactory.?, "FALSE_STRING").* });
        }
        _ = Inheritance.call(buttonStringBuffer.?, "append", .{ String.literal(" 3: ") });
        if ((self.getButtonClicks() & (jclinit_N69194: { Inheritance.clinit(InputEvent); break :jclinit_N69194 Inheritance.Declaring(InputEvent, "BUTTON3_MASK").BUTTON3_MASK; })) != 0) {
            _ = Inheritance.call(buttonStringBuffer.?, "append", .{ Inheritance.fieldPointer(booleanFactory.?, "TRUE_STRING").* });
        } else {
            _ = Inheritance.call(buttonStringBuffer.?, "append", .{ Inheritance.fieldPointer(booleanFactory.?, "FALSE_STRING").* });
        }
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.plus(String.plus(String.plus(String.literal("Input Type: "), Inheritance.receiverOf(Inheritance.receiver(self, "getInputRobotInterface").getInputRobotInterface().?, "getName").getName()), String.literal(" Point: ")), self.getPoint()), String.literal(" Buttons Clicked: ")), Object.toString(Object.of(buttonStringBuffer))), self, String.literal("log") });
    }
};

