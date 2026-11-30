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
// package org.allbinary.graphics.j2me.dialog

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ARunnable = @import("org/allbinary/thread/ARunnable.zig").ARunnable;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const HashMapJDialogListenerInterface = @import("org/allbinary/gui/dialog/HashMapJDialogListenerInterface.zig").HashMapJDialogListenerInterface;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const EventQueue = @import("java/awt/EventQueue.zig").EventQueue;
// const Frame = @import("java/awt/Frame.zig").Frame;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const WindowAdapter = @import("java/awt/event/WindowAdapter.zig").WindowAdapter;
// const WindowEvent = @import("java/awt/event/WindowEvent.zig").WindowEvent;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JFrame = @import("javax/swing/JFrame.zig").JFrame;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
// const WindowConstants = @import("javax/swing/WindowConstants.zig").WindowConstants;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RotateJDialog = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.j2me.dialog.RotateJDialog";
    base: JDialog = undefined,
    logUtil: ?*LogUtil = null,
    hashMap: ?*HashMap = null,
    angleIncrementJTextField: ?*JTextField = null,
    jButton1: ?*JButton = null,
    jLabel1: ?*JLabel = null,
    jLabel2: ?*JLabel = null,
    jPanel1: ?*JPanel = null,
    totalRotationJTextField: ?*JTextField = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.hashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        this.angleIncrementJTextField = null;
        this.jButton1 = null;
        this.jLabel1 = null;
        this.jLabel2 = null;
        this.jPanel1 = null;
        this.totalRotationJTextField = null;
    }
    

    pub fn create2(parent: ?*Frame, modal: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(parent, modal);
        return this;
    }

    pub fn jinit2(this: *Self, parent: ?*Frame, modal: bool) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ parent, modal });
        this.initFields();
        _ = this.initComponents();
        Inheritance.bindOverrides(this);
    }
    

    pub fn initComponents(self: *Self) void {
        self.angleIncrementJTextField = JTextField.create();
        self.jLabel1 = JLabel.create();
        self.totalRotationJTextField = JTextField.create();
        self.jLabel2 = JLabel.create();
        self.jPanel1 = JPanel.create();
        self.jButton1 = JButton.create();
        _ = Inheritance.call(self, "setDefaultCloseOperation", .{ (jclinit_N66494: { Inheritance.clinit(WindowConstants); break :jclinit_N66494 Inheritance.Declaring(WindowConstants, "DISPOSE_ON_CLOSE").DISPOSE_ON_CLOSE; }) });
        _ = Inheritance.call(self.angleIncrementJTextField.?, "setText", .{ String.literal("36") });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Angle Increment:") });
        _ = Inheritance.call(self.totalRotationJTextField.?, "setText", .{ String.literal("360") });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Total Angular Rotation:") });
        _ = Inheritance.call(self.jButton1.?, "setText", .{ String.literal("OK") });
        _ = Inheritance.call(self.jButton1.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        const jPanel1Layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.jPanel1 });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ jPanel1Layout });
        _ = Inheritance.call(jPanel1Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N66910: { Inheritance.clinit(GroupLayout); break :jclinit_N66910 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addGap", .{ 62, 62, 62 }).?, "addComponent", .{ self.jButton1 }).?, "addContainerGap", .{ 62, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel1Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N67076: { Inheritance.clinit(GroupLayout); break :jclinit_N67076 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jButton1 }) });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ Inheritance.call(self, "getContentPane", .{  }) });
        _ = Inheritance.call(Inheritance.call(self, "getContentPane", .{  }).?, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67249: { Inheritance.clinit(GroupLayout); break :jclinit_N67249 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67362: { Inheritance.clinit(GroupLayout); break :jclinit_N67362 GroupLayout.Alignment; }).TRAILING }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.jLabel2 }) }).?, "addPreferredGap", .{ (jclinit_N67416: { Inheritance.clinit(LayoutStyle); break :jclinit_N67416 LayoutStyle.ComponentPlacement; }).UNRELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67475: { Inheritance.clinit(GroupLayout); break :jclinit_N67475 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.totalRotationJTextField, (jclinit_N67511: { Inheritance.clinit(GroupLayout); break :jclinit_N67511 GroupLayout.Alignment; }).TRAILING, (jclinit_N67528: { Inheritance.clinit(GroupLayout); break :jclinit_N67528 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 31, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.angleIncrementJTextField, (jclinit_N67583: { Inheritance.clinit(GroupLayout); break :jclinit_N67583 GroupLayout.Alignment; }).TRAILING, (jclinit_N67600: { Inheritance.clinit(GroupLayout); break :jclinit_N67600 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 31, (jclinit_N67620: { Inheritance.clinit(GroupLayout); break :jclinit_N67620 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addContainerGap").addContainerGap() }).?, "addComponent", .{ self.jPanel1, (jclinit_N67660: { Inheritance.clinit(GroupLayout); break :jclinit_N67660 GroupLayout.Alignment; }).TRAILING, (jclinit_N67677: { Inheritance.clinit(GroupLayout); break :jclinit_N67677 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N67693: { Inheritance.clinit(GroupLayout); break :jclinit_N67693 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67781: { Inheritance.clinit(GroupLayout); break :jclinit_N67781 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67908: { Inheritance.clinit(GroupLayout); break :jclinit_N67908 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.angleIncrementJTextField, (jclinit_N67937: { Inheritance.clinit(GroupLayout); break :jclinit_N67937 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N67953: { Inheritance.clinit(GroupLayout); break :jclinit_N67953 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N67969: { Inheritance.clinit(GroupLayout); break :jclinit_N67969 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel1 }) }).?, "addPreferredGap", .{ (jclinit_N68010: { Inheritance.clinit(LayoutStyle); break :jclinit_N68010 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N68069: { Inheritance.clinit(GroupLayout); break :jclinit_N68069 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.totalRotationJTextField, (jclinit_N68098: { Inheritance.clinit(GroupLayout); break :jclinit_N68098 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N68114: { Inheritance.clinit(GroupLayout); break :jclinit_N68114 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N68130: { Inheritance.clinit(GroupLayout); break :jclinit_N68130 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel2 }) }).?, "addPreferredGap", .{ (jclinit_N68171: { Inheritance.clinit(LayoutStyle); break :jclinit_N68171 LayoutStyle.ComponentPlacement; }).RELATED, 16, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jPanel1, (jclinit_N68220: { Inheritance.clinit(GroupLayout); break :jclinit_N68220 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N68236: { Inheritance.clinit(GroupLayout); break :jclinit_N68236 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N68252: { Inheritance.clinit(GroupLayout); break :jclinit_N68252 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(self, "pack", .{  });
    }
    

    pub fn jButton1ActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.hashMap.?, "put", .{ Inheritance.callStatic(Integer, "valueOf", .{ 0 }), Inheritance.callStatic(Integer, "valueOf", .{ self.angleIncrementJTextField.?.getText() }) });
            _ = Inheritance.call(self.hashMap.?, "put", .{ Inheritance.callStatic(Integer, "valueOf", .{ 1 }), Inheritance.callStatic(Integer, "valueOf", .{ self.totalRotationJTextField.?.getText() }) });
            _ = Inheritance.call((Inheritance.cast(?*HashMapJDialogListenerInterface, Inheritance.receiver(self, "getParent").getParent())).?, "onHashMap", .{ self.hashMap });
            _ = Inheritance.call(self, "setVisible", .{ false });
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, String.literal("jButton1ActionPerformed") });
    }
    

    pub fn main(args: []?*String) void {
        _ = args;
        _ = Inheritance.callStatic(EventQueue, "invokeLater", .{ Inheritance.upcast(?*ARunnable, Anonymous2.create()) });
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.dialog.RotateJDialog$1";
        base: ActionListener = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn actionPerformed(jself: *Self1, evt: ?*ActionEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "jButton1ActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ARunnable() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.dialog.RotateJDialog$2";
        base: ARunnable = undefined,

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn run(self: *Self1) void {
                _ = &self;
                const dialog: ?*RotateJDialog = Inheritance.callStatic(RotateJDialog, "create2", .{ JFrame.create(), true });
                _ = Inheritance.call(dialog.?, "addWindowListener", .{ Inheritance.upcast(?*WindowAdapter, Anonymous3.create()) });
                _ = Inheritance.call(dialog.?, "setVisible", .{ true });
            }
    };

    // Java anonymous class body: new WindowAdapter() { ... }
    pub const Anonymous3 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.graphics.j2me.dialog.RotateJDialog$3";
        base: WindowAdapter = undefined,

        pub fn create() *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
                    

                    pub fn windowClosing(self: *Self2, e: ?*WindowEvent) void {
                        _ = e;
                        _ = &self;
                        _ = std.process.exit(@intCast(0));
                    }
    };
};

