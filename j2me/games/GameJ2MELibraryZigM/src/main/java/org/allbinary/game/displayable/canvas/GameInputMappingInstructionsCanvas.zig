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
// package org.allbinary.game.displayable.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Command = @import("javax/microedition/lcdui/Command.zig").Command;
const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const ColorFillBasePaintable = @import("org/allbinary/game/paint/ColorFillBasePaintable.zig").ColorFillBasePaintable;
const ColorFillPaintableFactory = @import("org/allbinary/game/paint/ColorFillPaintableFactory.zig").ColorFillPaintableFactory;
const Anchor = @import("org/allbinary/graphics/Anchor.zig").Anchor;
const DrawStringUtil = @import("org/allbinary/graphics/draw/DrawStringUtil.zig").DrawStringUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GameCommandCanvas = @import("org/allbinary/game/displayable/canvas/GameCommandCanvas.zig").GameCommandCanvas;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GameInputMappingInstructionsCanvas = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas";
    base: GameCommandCanvas = undefined,
    drawStringUtil: ?*DrawStringUtil = null,
    TITLE: ?*String = null,
    instructions: []?*String = &.{},
    colorFillPaintable: ?*ColorFillBasePaintable = null,
    anchor: i32 = 0,
    pub var DISPLAY: ?*Command = null;
    pub var CLOSE: ?*Command = null;
    pub const NAME: ?*String = String.literal("GameInputMappingInstructionsCanvas");

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        DISPLAY = Inheritance.callStatic(Command, "create4", .{ String.literal("Help"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N65913: { Inheritance.clinit(Command); break :jclinit_N65913 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
        CLOSE = Inheritance.callStatic(Command, "create4", .{ String.literal("Close"), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66014: { Inheritance.clinit(Command); break :jclinit_N66014 Inheritance.Declaring(Command, "SCREEN").SCREEN; }), 1 });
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
        Inheritance.clinit(GameCommandCanvas);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.drawStringUtil = Inheritance.upcast(?*DrawStringUtil, DrawStringUtil.getInstance());
        this.TITLE = String.literal("Input Instructions");
        this.instructions = (allocator.dupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("Add Input Mapping:")), Inheritance.upcast(?*String, String.literal("1. Select the desired action by generating a currently defined input for a given action.")), Inheritance.upcast(?*String, String.literal("(Example: Press the '1' key to select the Fire action)")), Inheritance.upcast(?*String, String.literal("2. Make the newly desired input for the selected action.")), Inheritance.upcast(?*String, String.literal("(Example: Press 'f' to add it to the selected action)")), Inheritance.upcast(?*String, String.literal("Note: If the input is already mapped to another action then it will not be added. You")), Inheritance.upcast(?*String, String.literal("will need to deleted from the other action before adding it to another.")), Inheritance.upcast(?*String, String.literal("Warning: Not all keys map for a given platform and show as Unknown.")), Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*), Inheritance.upcast(?*String, String.literal("Remove Input Mapping:")), Inheritance.upcast(?*String, String.literal("1. Select the desired action by generating a currently defined input for a given action.")), Inheritance.upcast(?*String, String.literal("(Example: Press the key '1' to select the Fire action)")), Inheritance.upcast(?*String, String.literal("2. Select a mapped input for the selected action.")), Inheritance.upcast(?*String, String.literal("(Example: Press the key '1' to select the '1' key input for the selected Fire action)")), Inheritance.upcast(?*String, String.literal("3. Press the Delete Key.")) }) catch unreachable);
        
        this.anchor = (jclinit_N66356: { Inheritance.clinit(Anchor); break :jclinit_N66356 Inheritance.Declaring(Anchor, "TOP_LEFT").TOP_LEFT; });
    }
    

    pub fn create2(commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(commandListener, allBinaryGameLayerManager);
        return this;
    }

    pub fn jinit2(this: *Self, commandListener: ?*CommandListener, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ commandListener, GameInputMappingInstructionsCanvas.NAME, Inheritance.call(allBinaryGameLayerManager.?, "getBackgroundBasicColor", .{  }), Inheritance.call(allBinaryGameLayerManager.?, "getForegroundBasicColor", .{  }) });
        this.initFields();
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        this.colorFillPaintable = Inheritance.upcast(@TypeOf(this.colorFillPaintable), Inheritance.call(ColorFillPaintableFactory.getInstance().?, "getInstance", .{ Inheritance.call(allBinaryGameLayerManager.?, "getBackgroundBasicColor", .{  }), false }));
        Inheritance.bindOverrides(this);
    }
    

    pub fn initCommands(self: *Self, cmdListener: ?*CommandListener) void {
        _ = Inheritance.call(self, "removeAllCommands", .{  });
        _ = Inheritance.call(self, "addCommand", .{ GameInputMappingInstructionsCanvas.CLOSE });
        _ = Inheritance.call(self, "setCommandListener", .{ cmdListener });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.call(Inheritance.fieldPointer(self, "myFontProcessor").*.?, "process", .{ graphics });
        _ = Inheritance.call(self.colorFillPaintable.?, "paint", .{ graphics });
        const halfWidth: i32 = Inheritance.call(Inheritance.fieldPointer(self, "displayInfo").*.?, "getLastHalfWidth", .{  });
        const beginWidth: i32 = (Inheritance.call(Inheritance.call(graphics.?, "getFont", .{  }).?, "stringWidth", .{ self.TITLE }) >> @intCast(1));
        _ = Inheritance.call(graphics.?, "setColor", .{ Inheritance.fieldPointer(self, "foregroundColor").* });
        _ = Inheritance.call(graphics.?, "drawString", .{ self.TITLE, halfWidth - beginWidth, Inheritance.fieldPointer(self, "fontHeight").*, self.anchor });
        _ = Inheritance.call(self.drawStringUtil.?, "drawCenterStrings", .{ graphics, self.instructions, Inheritance.call(Inheritance.fieldPointer(self, "displayInfo").*.?, "getLastWidth", .{  }), Inheritance.fieldPointer(self, "fontHeight").*, halfWidth, Inheritance.arithmetic(.multiply, 3, Inheritance.fieldPointer(self, "fontHeight").*) });
        _ = Inheritance.callSuper(&self.base, "paint", .{ graphics });
    }
};

