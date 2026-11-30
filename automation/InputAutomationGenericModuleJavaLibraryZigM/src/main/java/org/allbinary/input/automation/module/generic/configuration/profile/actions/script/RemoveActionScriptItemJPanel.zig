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
const ProfileActionScriptConditionInterface = @import("org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface.zig").ProfileActionScriptConditionInterface;
const GenericProfileAction = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction.zig").GenericProfileAction;
const GenericProfileActionJPanel = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel.zig").GenericProfileActionJPanel;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
// const GridLayout = @import("java/awt/GridLayout.zig").GridLayout;
// const Panel = @import("java/awt/Panel.zig").Panel;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const JButton = @import("javax/swing/JButton.zig").JButton;

pub const RemoveActionScriptItemJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel";
    base: Panel = undefined,
    logUtil: ?*LogUtil = null,
    genericProfileActionJPanel: ?*GenericProfileActionJPanel = null,
    profileActionScriptConditionInterface: ?*ProfileActionScriptConditionInterface = null,
    removeJButton: ?*JButton = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        this.removeJButton = null;
    }
    

    pub fn create2(genericProfileActionJPanel: ?*GenericProfileActionJPanel, profileActionScriptConditionInterface: ?*ProfileActionScriptConditionInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(genericProfileActionJPanel, profileActionScriptConditionInterface);
        return this;
    }

    pub fn jinit2(this: *Self, genericProfileActionJPanel: ?*GenericProfileActionJPanel, profileActionScriptConditionInterface: ?*ProfileActionScriptConditionInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = this.initComponents();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.profileActionScriptConditionInterface = profileActionScriptConditionInterface;
        Inheritance.bindOverrides(this);
    }
    

    pub fn initComponents(self: *Self) void {
        self.removeJButton = JButton.create();
        _ = Inheritance.call(self, "setLayout", .{ GridLayout.create() });
        _ = Inheritance.call(self.removeJButton.?, "setText", .{ String.literal("Remove") });
        _ = Inheritance.call(self.removeJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        _ = Inheritance.call(self, "add", .{ self.removeJButton });
    }
    

    pub fn removeJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        const genericProfileAction: ?*GenericProfileAction = Inheritance.upcast(?*GenericProfileAction, Inheritance.receiver(self.genericProfileActionJPanel.?, "getGenericProfileAction").getGenericProfileAction());
        if (Object.isNull(genericProfileAction)) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("GenericProfileAction was null"), self, String.literal("removeJButtonActionPerformed") });
            return;
        }
        _ = Inheritance.call(genericProfileAction.?.getGenericProfileActionScript().?, "removeCondition", .{ self.profileActionScriptConditionInterface });
        _ = Inheritance.receiver(self.genericProfileActionJPanel.?, "updateProfileActionUI").updateProfileActionUI();
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel$1";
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
                _ = Inheritance.call(self, "removeJButtonActionPerformed", .{ evt });
            }
    };
};

