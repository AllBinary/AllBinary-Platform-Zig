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
// package org.allbinary.logic.visual.transform.info

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const TableMappingInterface = @import("org/allbinary/data/tables/TableMappingInterface.zig").TableMappingInterface;
const AbPath = @import("org/allbinary/logic/io/path/AbPath.zig").AbPath;
const TransformInfoObjectConfigInterface = @import("org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface.zig").TransformInfoObjectConfigInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const TransformInfoInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.info.TransformInfoInterface";
    pointer: *anyopaque,
    object: Object,
    base: TableMappingInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    logFn: *const fn (interface_pointer: *anyopaque) ?*String,
    overrideFn: *const fn (interface_pointer: *anyopaque, hashMap: ?*HashMap) void,
    getNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    setStoreNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    getStoreNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getObjectFileFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getObjectFn: *const fn (interface_pointer: *anyopaque) ?Object,
    getTemplateFilePathFn: *const fn (interface_pointer: *anyopaque) ?*AbPath,
    getTemplateFileFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTemplateFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getDataFilePathFn: *const fn (interface_pointer: *anyopaque) ?*AbPath,
    getDataFileFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getDataDocumentFn: *const fn (interface_pointer: *anyopaque) ?*Document,
    setNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setObjectFileFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setObjectFn: *const fn (interface_pointer: *anyopaque, anyType: ?Object) void,
    setObjectConfigInterfaceFn: *const fn (interface_pointer: *anyopaque, transformInfoObjectConfigInterface: ?*TransformInfoObjectConfigInterface) void,
    getObjectConfigInterfaceFn: *const fn (interface_pointer: *anyopaque) ?*TransformInfoObjectConfigInterface,
    setTemplateFileFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setTemplateFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setDataFileFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setDataFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setChildFn: *const fn (interface_pointer: *anyopaque) void,
    isChildFn: *const fn (interface_pointer: *anyopaque) bool,

    pub fn log(self: *Self) ?*String {
        return self.logFn(self.pointer);
    }

    pub fn override(self: *Self, hashMap: ?*HashMap) void {
        return self.overrideFn(self.pointer, hashMap);
    }

    pub fn getName(self: *Self) ?*String {
        return self.getNameFn(self.pointer);
    }

    pub fn setStoreName(self: *Self, value: ?*String) void {
        return self.setStoreNameFn(self.pointer, value);
    }

    pub fn getStoreName(self: *Self) ?*String {
        return self.getStoreNameFn(self.pointer);
    }

    pub fn getObjectFile(self: *Self) ?*String {
        return self.getObjectFileFn(self.pointer);
    }

    pub fn getObject(self: *Self) ?Object {
        return self.getObjectFn(self.pointer);
    }

    pub fn getTemplateFilePath(self: *Self) ?*AbPath {
        return self.getTemplateFilePathFn(self.pointer);
    }

    pub fn getTemplateFile(self: *Self) ?*String {
        return self.getTemplateFileFn(self.pointer);
    }

    pub fn getTemplate(self: *Self) ?*String {
        return self.getTemplateFn(self.pointer);
    }

    pub fn getDataFilePath(self: *Self) ?*AbPath {
        return self.getDataFilePathFn(self.pointer);
    }

    pub fn getDataFile(self: *Self) ?*String {
        return self.getDataFileFn(self.pointer);
    }

    pub fn getDataDocument(self: *Self) ?*Document {
        return self.getDataDocumentFn(self.pointer);
    }

    pub fn setName(self: *Self, value: ?*String) void {
        return self.setNameFn(self.pointer, value);
    }

    pub fn setObjectFile(self: *Self, value: ?*String) void {
        return self.setObjectFileFn(self.pointer, value);
    }

    pub fn setObject(self: *Self, anyType: ?Object) void {
        return self.setObjectFn(self.pointer, anyType);
    }

    pub fn setObjectConfigInterface(self: *Self, transformInfoObjectConfigInterface: ?*TransformInfoObjectConfigInterface) void {
        return self.setObjectConfigInterfaceFn(self.pointer, transformInfoObjectConfigInterface);
    }

    pub fn getObjectConfigInterface(self: *Self) ?*TransformInfoObjectConfigInterface {
        return self.getObjectConfigInterfaceFn(self.pointer);
    }

    pub fn setTemplateFile(self: *Self, value: ?*String) void {
        return self.setTemplateFileFn(self.pointer, value);
    }

    pub fn setTemplate(self: *Self, value: ?*String) void {
        return self.setTemplateFn(self.pointer, value);
    }

    pub fn setDataFile(self: *Self, value: ?*String) void {
        return self.setDataFileFn(self.pointer, value);
    }

    pub fn setData(self: *Self, value: ?*String) void {
        return self.setDataFn(self.pointer, value);
    }

    pub fn setChild(self: *Self) void {
        return self.setChildFn(self.pointer);
    }

    pub fn isChild(self: *Self) bool {
        return self.isChildFn(self.pointer);
    }

    pub fn toString(self: *Self) ?*String {
        return self.toStringFn(self.pointer);
    }

    // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
    pub fn of(object: anytype) ?*Self {
        const ImplementationType = @TypeOf(object);
        if (comptime Inheritance.extendsInterface(ImplementationType, Self)) return Inheritance.interfaceBaseOf(Self, object);
        const Methods = struct {
            fn toString(pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(pointer));
                return String.valueOf(implementation);
            }
            fn log(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "log").log());
            }
            fn override(interface_pointer: *anyopaque, hashMap: ?*HashMap) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "override", .{ hashMap });
            }
            fn getName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getName").getName());
            }
            fn setStoreName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setStoreName", .{ value });
            }
            fn getStoreName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getStoreName").getStoreName());
            }
            fn getObjectFile(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getObjectFile").getObjectFile());
            }
            fn getObject(interface_pointer: *anyopaque) ?Object {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?Object, Inheritance.receiver(implementation, "getObject").getObject());
            }
            fn getTemplateFilePath(interface_pointer: *anyopaque) ?*AbPath {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*AbPath, Inheritance.receiver(implementation, "getTemplateFilePath").getTemplateFilePath());
            }
            fn getTemplateFile(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTemplateFile").getTemplateFile());
            }
            fn getTemplate(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTemplate").getTemplate());
            }
            fn getDataFilePath(interface_pointer: *anyopaque) ?*AbPath {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*AbPath, Inheritance.receiver(implementation, "getDataFilePath").getDataFilePath());
            }
            fn getDataFile(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getDataFile").getDataFile());
            }
            fn getDataDocument(interface_pointer: *anyopaque) ?*Document {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*Document, Inheritance.receiver(implementation, "getDataDocument").getDataDocument());
            }
            fn setName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setName", .{ value });
            }
            fn setObjectFile(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setObjectFile", .{ value });
            }
            fn setObject(interface_pointer: *anyopaque, anyType: ?Object) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setObject", .{ anyType });
            }
            fn setObjectConfigInterface(interface_pointer: *anyopaque, transformInfoObjectConfigInterface: ?*TransformInfoObjectConfigInterface) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setObjectConfigInterface", .{ transformInfoObjectConfigInterface });
            }
            fn getObjectConfigInterface(interface_pointer: *anyopaque) ?*TransformInfoObjectConfigInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*TransformInfoObjectConfigInterface, Inheritance.receiver(implementation, "getObjectConfigInterface").getObjectConfigInterface());
            }
            fn setTemplateFile(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTemplateFile", .{ value });
            }
            fn setTemplate(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTemplate", .{ value });
            }
            fn setDataFile(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setDataFile", .{ value });
            }
            fn setData(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setData", .{ value });
            }
            fn setChild(interface_pointer: *anyopaque) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "setChild").setChild();
            }
            fn isChild(interface_pointer: *anyopaque) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "isChild").isChild();
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = TableMappingInterface.of(object).?.*, .toStringFn = Methods.toString, .logFn = Methods.log, .overrideFn = Methods.override, .getNameFn = Methods.getName, .setStoreNameFn = Methods.setStoreName, .getStoreNameFn = Methods.getStoreName, .getObjectFileFn = Methods.getObjectFile, .getObjectFn = Methods.getObject, .getTemplateFilePathFn = Methods.getTemplateFilePath, .getTemplateFileFn = Methods.getTemplateFile, .getTemplateFn = Methods.getTemplate, .getDataFilePathFn = Methods.getDataFilePath, .getDataFileFn = Methods.getDataFile, .getDataDocumentFn = Methods.getDataDocument, .setNameFn = Methods.setName, .setObjectFileFn = Methods.setObjectFile, .setObjectFn = Methods.setObject, .setObjectConfigInterfaceFn = Methods.setObjectConfigInterface, .getObjectConfigInterfaceFn = Methods.getObjectConfigInterface, .setTemplateFileFn = Methods.setTemplateFile, .setTemplateFn = Methods.setTemplate, .setDataFileFn = Methods.setDataFile, .setDataFn = Methods.setData, .setChildFn = Methods.setChild, .isChildFn = Methods.isChild };
        return this;
    }
};

