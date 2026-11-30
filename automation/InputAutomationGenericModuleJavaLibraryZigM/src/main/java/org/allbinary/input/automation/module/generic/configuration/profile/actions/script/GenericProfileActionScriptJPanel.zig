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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const MouseEvent = @import("java/awt/event/MouseEvent.zig").MouseEvent;
// const DefaultMutableTreeNode = @import("javax/swing/tree/DefaultMutableTreeNode.zig").DefaultMutableTreeNode;
// const DefaultTreeModel = @import("javax/swing/tree/DefaultTreeModel.zig").DefaultTreeModel;
// const TreePath = @import("javax/swing/tree/TreePath.zig").TreePath;
const JTreeInterface = @import("org/allbinary/input/automation/actions/script/JTreeInterface.zig").JTreeInterface;
const CustomTreeNodeInterface = @import("org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface.zig").CustomTreeNodeInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const GridLayout = @import("java/awt/GridLayout.zig").GridLayout;
// const MouseAdapter = @import("java/awt/event/MouseAdapter.zig").MouseAdapter;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JScrollPane = @import("javax/swing/JScrollPane.zig").JScrollPane;
// const JTree = @import("javax/swing/JTree.zig").JTree;
const JPopupMenu = JPanel.JPopupMenu;
const JComponent = JPanel.JComponent;
const GenericProfileActionScript = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScript.zig").GenericProfileActionScript;

pub const GenericProfileActionScriptJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    defaultMutableTreeNode: ?*DefaultMutableTreeNode = null,
    genericProfileActionScript: ?*GenericProfileActionScript = null,
    actionScriptJTree: ?*JTree = null,
    jScrollPane1: ?*JScrollPane = null,
    // Implements JTreeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.defaultMutableTreeNode = Inheritance.callStatic(DefaultMutableTreeNode, "create1", .{ String.literal("Root") });
        this.genericProfileActionScript = null;
        this.actionScriptJTree = null;
        this.jScrollPane1 = null;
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        _ = this.initComponents();
        Inheritance.bindOverrides(this);
    }
    

    pub fn updateJTree(self: *Self) void {
        const defaultTreeModel: ?*DefaultTreeModel = Inheritance.callStatic(DefaultTreeModel, "create1", .{ self.getGenericProfileActionScript() });
        _ = Inheritance.call(self.getActionScriptJTree().?, "setModel", .{ defaultTreeModel });
        _ = Inheritance.receiver(self, "repaint").repaint();
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Updated UI"), self, String.literal("updateJTree") });
    }
    

    pub fn getGenericProfileActionScript(self: *Self) ?*GenericProfileActionScript {
        return Inheritance.upcast(?*GenericProfileActionScript, self.genericProfileActionScript);
    }
    

    pub fn setGenericProfileActionScript(self: *Self, genericProfileActionScript: ?*GenericProfileActionScript) void {
        self.genericProfileActionScript = genericProfileActionScript;
    }
    

    pub fn getActionScriptJTree(self: *Self) ?*JTree {
        return Inheritance.upcast(?*JTree, self.actionScriptJTree);
    }
    

    pub fn setActionScriptJTree(self: *Self, actionScriptJTree: ?*JTree) void {
        self.actionScriptJTree = actionScriptJTree;
    }
    

    pub fn initComponents(self: *Self) void {
        self.jScrollPane1 = JScrollPane.create();
        self.actionScriptJTree = JTree.create();
        _ = Inheritance.call(self, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 0 }) });
        _ = Inheritance.call(self.actionScriptJTree.?, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 500, 500 }) });
        _ = Inheritance.call(self.actionScriptJTree.?, "addMouseListener", .{ Inheritance.upcast(?*MouseAdapter, Anonymous1.create(self)) });
        _ = Inheritance.call(self.jScrollPane1.?, "setViewportView", .{ self.actionScriptJTree });
        _ = Inheritance.call(self, "add", .{ self.jScrollPane1 });
    }
    

    pub fn actionScriptJTreeMouseReleased(self: *Self, evt: ?*MouseEvent) void {
        const button: i32 = evt.?.getButton();
        if (button == (jclinit_N67197: { Inheritance.clinit(MouseEvent); break :jclinit_N67197 Inheritance.Declaring(MouseEvent, "BUTTON3").BUTTON3; })) {
            const treePath: ?*TreePath = Inheritance.upcast(?*TreePath, Inheritance.receiverOf(self.getActionScriptJTree().?, "getSelectionPath").getSelectionPath());
            if (!Object.isNull(treePath)) {
                const anyType: ?Object = Inheritance.upcast(?Object, treePath.?.getLastPathComponent());
                if (Object.instanceOf(Object.of(anyType), CustomTreeNodeInterface)) {
                    const customTreeNodeInterface: ?*CustomTreeNodeInterface = Inheritance.upcast(?*CustomTreeNodeInterface, Inheritance.cast(?*CustomTreeNodeInterface, anyType));
                    const jPopupMenu: ?*JPopupMenu = Inheritance.upcast(?*JPopupMenu, Inheritance.receiver(customTreeNodeInterface.?, "getJPopupMenu").getJPopupMenu());
                    _ = Inheritance.call(jPopupMenu.?, "show", .{ Inheritance.cast(?*JComponent, evt.?.getSource()), evt.?.getX(), evt.?.getY() });
                }
            }
        }
    }
    

    pub fn actionScriptJTreeMouseClicked(self: *Self, evt: ?*MouseEvent) void {
        _ = evt;
        _ = &self;
    }

    // Java anonymous class body: new MouseAdapter() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel$1";
        base: MouseAdapter = undefined,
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
            

            pub fn mouseClicked(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "actionScriptJTreeMouseClicked", .{ evt });
            }
            

            pub fn mouseReleased(jself: *Self1, evt: ?*MouseEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "actionScriptJTreeMouseReleased", .{ evt });
            }
    };
};

