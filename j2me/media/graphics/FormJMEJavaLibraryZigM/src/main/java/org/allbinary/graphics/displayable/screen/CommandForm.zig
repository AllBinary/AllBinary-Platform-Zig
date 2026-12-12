// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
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
// package org.allbinary.graphics.displayable.screen

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const Form = @import("javax/microedition/lcdui/Form.zig").Form;
const NullCommandListener = @import("javax/microedition/lcdui/NullCommandListener.zig").NullCommandListener;
const Processor = @import("org/allbinary/canvas/Processor.zig").Processor;
const MenuListener = @import("org/allbinary/game/displayable/canvas/MenuListener.zig").MenuListener;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const MyCommandInterface = @import("org/allbinary/graphics/displayable/command/MyCommandInterface.zig").MyCommandInterface;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABStack = @import("org/allbinary/util/ABStack.zig").ABStack;
const ScreenRepaintProcessorFactory = @import("org/allbinary/graphics/displayable/screen/ScreenRepaintProcessorFactory.zig").ScreenRepaintProcessorFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CommandForm = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.displayable.screen.CommandForm";
    pub const java_interfaces = .{ MyCommandInterface, MenuListener };
    base: Form = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    repaintProcessor: ?*Processor = null,
    commandStack: ?*ABStack = null,
    // Implements MyCommandInterface
    // Implements MenuListener
    var NULL_COMMAND_FORM: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_COMMAND_FORM = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
        Inheritance.clinit(Form);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.repaintProcessor = Inheritance.upcast(?*Processor, Inheritance.call(ScreenRepaintProcessorFactory.getInstance().?, "create_Method", .{ this }));
        
    }
    

    pub fn getNullCommandForm() ?*CommandForm {
        Self.jclinit();
        if (Object.same(CommandForm.NULL_COMMAND_FORM, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            CommandForm.NULL_COMMAND_FORM = Inheritance.upcast(@TypeOf(CommandForm.NULL_COMMAND_FORM), Inheritance.callStatic(CommandForm, "create4", .{ (jclinit_N66193: { Inheritance.clinit(NullCommandListener); break :jclinit_N66193 Inheritance.Declaring(NullCommandListener, "NULL_COMMAND_LISTENER").NULL_COMMAND_LISTENER; }), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "BLACK").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "WHITE").* }));
        }
        return Inheritance.upcast(?*CommandForm, Inheritance.upcast(?*CommandForm, Inheritance.cast(?*CommandForm, CommandForm.NULL_COMMAND_FORM)));
    }
    

    pub fn create4(commandListener: ?*CommandListener, formTitle: ?*String, backgrounBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(commandListener, formTitle, backgrounBasicColor, foregroundBasicColor);
        return this;
    }

    pub fn jinit4(this: *Self, commandListener: ?*CommandListener, formTitle: ?*String, backgrounBasicColor: ?*BasicColor, foregroundBasicColor: ?*BasicColor) void {
        _ = &this;
        _ = commandListener;
        _ = backgrounBasicColor;
        _ = foregroundBasicColor;
        Inheritance.construct(&this.base, "create1", .{ formTitle });
        this.initFields();
        this.commandStack = Inheritance.upcast(@TypeOf(this.commandStack), Inheritance.call(StdUtil.getInstance().?, "createStack", .{  }));
        { // try
            _ = Inheritance.call(this.repaintProcessor.?, "process", .{  });
        }
        // catch (Exception e):
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(this.commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }
    

    pub fn initCommands(self: *Self, cmdListener: ?*CommandListener) void {
        _ = cmdListener;
        _ = &self;
    }
    

    pub fn open(self: *Self) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("open") });
    }
    

    // throws Exception
    pub fn close(self: *Self) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, Inheritance.fieldPointer(self.commonStrings.?, "CLOSE").* });
    }
    

    // throws Exception
    pub fn update(self: *Self) void {
        _ = Inheritance.call(self.repaintProcessor.?, "process", .{  });
    }
    

    pub fn getSourceId(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn addCommand(self: *Self, command: ?*Command) void {
        _ = Inheritance.call(self.commandStack.?, "push", .{ command });
        _ = Inheritance.callSuper(&self.base, "addCommand", .{ command });
    }
    

    pub fn removeAllCommands(self: *Self) void {
        const size: i32 = Inheritance.call(self.commandStack.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.callSuper(&self.base, "removeCommand", .{ Inheritance.cast(?*Command, Inheritance.call(self.commandStack.?, "pop", .{  })) });
            }
        }
    }
};

