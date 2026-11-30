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
// package org.allbinary.business.context.modules.storefronts

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const BasicStoreFrontInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getTestHtmlPathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getCurrentHostNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getCurrentHostNamePathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getCurrentHomeHostNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getCurrentHomeHostNamePathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getUserNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getBasketNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getHomeHostNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getHomeHostNamePathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getHostNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getHostNamePathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestHomeHostNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestHomeHostNamePathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestHostNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestHostNamePathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getStaticPathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getCategoryPathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSubStoresFn: *const fn (interface_pointer: *anyopaque) ?*BasicArrayList,
    getTagLocationFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getPackageLocationFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getInventoryControlFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getFtpFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getFtpPathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getFtpUserNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getFtpPasswordFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestFtpFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestFtpPathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestFtpUserNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestFtpPasswordFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTimeCreatedFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getLastModifiedFn: *const fn (interface_pointer: *anyopaque) ?*String,

    pub fn getTestHtmlPath(self: *Self) ?*String {
        return self.getTestHtmlPathFn(self.pointer);
    }

    pub fn getCurrentHostName(self: *Self) ?*String {
        return self.getCurrentHostNameFn(self.pointer);
    }

    pub fn getCurrentHostNamePath(self: *Self) ?*String {
        return self.getCurrentHostNamePathFn(self.pointer);
    }

    pub fn getCurrentHomeHostName(self: *Self) ?*String {
        return self.getCurrentHomeHostNameFn(self.pointer);
    }

    pub fn getCurrentHomeHostNamePath(self: *Self) ?*String {
        return self.getCurrentHomeHostNamePathFn(self.pointer);
    }

    pub fn getName(self: *Self) ?*String {
        return self.getNameFn(self.pointer);
    }

    pub fn getUserName(self: *Self) ?*String {
        return self.getUserNameFn(self.pointer);
    }

    pub fn getBasketName(self: *Self) ?*String {
        return self.getBasketNameFn(self.pointer);
    }

    pub fn getHomeHostName(self: *Self) ?*String {
        return self.getHomeHostNameFn(self.pointer);
    }

    pub fn getHomeHostNamePath(self: *Self) ?*String {
        return self.getHomeHostNamePathFn(self.pointer);
    }

    pub fn getHostName(self: *Self) ?*String {
        return self.getHostNameFn(self.pointer);
    }

    pub fn getHostNamePath(self: *Self) ?*String {
        return self.getHostNamePathFn(self.pointer);
    }

    pub fn getTestHomeHostName(self: *Self) ?*String {
        return self.getTestHomeHostNameFn(self.pointer);
    }

    pub fn getTestHomeHostNamePath(self: *Self) ?*String {
        return self.getTestHomeHostNamePathFn(self.pointer);
    }

    pub fn getTestHostName(self: *Self) ?*String {
        return self.getTestHostNameFn(self.pointer);
    }

    pub fn getTestHostNamePath(self: *Self) ?*String {
        return self.getTestHostNamePathFn(self.pointer);
    }

    pub fn getStaticPath(self: *Self) ?*String {
        return self.getStaticPathFn(self.pointer);
    }

    pub fn getCategoryPath(self: *Self) ?*String {
        return self.getCategoryPathFn(self.pointer);
    }

    pub fn getSubStores(self: *Self) ?*BasicArrayList {
        return self.getSubStoresFn(self.pointer);
    }

    pub fn getTagLocation(self: *Self) ?*String {
        return self.getTagLocationFn(self.pointer);
    }

    pub fn getPackageLocation(self: *Self) ?*String {
        return self.getPackageLocationFn(self.pointer);
    }

    pub fn getInventoryControl(self: *Self) ?*String {
        return self.getInventoryControlFn(self.pointer);
    }

    pub fn getFtp(self: *Self) ?*String {
        return self.getFtpFn(self.pointer);
    }

    pub fn getFtpPath(self: *Self) ?*String {
        return self.getFtpPathFn(self.pointer);
    }

    pub fn getFtpUserName(self: *Self) ?*String {
        return self.getFtpUserNameFn(self.pointer);
    }

    pub fn getFtpPassword(self: *Self) ?*String {
        return self.getFtpPasswordFn(self.pointer);
    }

    pub fn getTestFtp(self: *Self) ?*String {
        return self.getTestFtpFn(self.pointer);
    }

    pub fn getTestFtpPath(self: *Self) ?*String {
        return self.getTestFtpPathFn(self.pointer);
    }

    pub fn getTestFtpUserName(self: *Self) ?*String {
        return self.getTestFtpUserNameFn(self.pointer);
    }

    pub fn getTestFtpPassword(self: *Self) ?*String {
        return self.getTestFtpPasswordFn(self.pointer);
    }

    pub fn getTimeCreated(self: *Self) ?*String {
        return self.getTimeCreatedFn(self.pointer);
    }

    pub fn getLastModified(self: *Self) ?*String {
        return self.getLastModifiedFn(self.pointer);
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
            fn getTestHtmlPath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestHtmlPath").getTestHtmlPath());
            }
            fn getCurrentHostName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getCurrentHostName").getCurrentHostName());
            }
            fn getCurrentHostNamePath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getCurrentHostNamePath").getCurrentHostNamePath());
            }
            fn getCurrentHomeHostName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getCurrentHomeHostName").getCurrentHomeHostName());
            }
            fn getCurrentHomeHostNamePath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getCurrentHomeHostNamePath").getCurrentHomeHostNamePath());
            }
            fn getName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getName").getName());
            }
            fn getUserName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getUserName").getUserName());
            }
            fn getBasketName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getBasketName").getBasketName());
            }
            fn getHomeHostName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getHomeHostName").getHomeHostName());
            }
            fn getHomeHostNamePath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getHomeHostNamePath").getHomeHostNamePath());
            }
            fn getHostName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getHostName").getHostName());
            }
            fn getHostNamePath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getHostNamePath").getHostNamePath());
            }
            fn getTestHomeHostName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestHomeHostName").getTestHomeHostName());
            }
            fn getTestHomeHostNamePath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestHomeHostNamePath").getTestHomeHostNamePath());
            }
            fn getTestHostName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestHostName").getTestHostName());
            }
            fn getTestHostNamePath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestHostNamePath").getTestHostNamePath());
            }
            fn getStaticPath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getStaticPath").getStaticPath());
            }
            fn getCategoryPath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getCategoryPath").getCategoryPath());
            }
            fn getSubStores(interface_pointer: *anyopaque) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(implementation, "getSubStores").getSubStores());
            }
            fn getTagLocation(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTagLocation").getTagLocation());
            }
            fn getPackageLocation(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getPackageLocation").getPackageLocation());
            }
            fn getInventoryControl(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getInventoryControl").getInventoryControl());
            }
            fn getFtp(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getFtp").getFtp());
            }
            fn getFtpPath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getFtpPath").getFtpPath());
            }
            fn getFtpUserName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getFtpUserName").getFtpUserName());
            }
            fn getFtpPassword(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getFtpPassword").getFtpPassword());
            }
            fn getTestFtp(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestFtp").getTestFtp());
            }
            fn getTestFtpPath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestFtpPath").getTestFtpPath());
            }
            fn getTestFtpUserName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestFtpUserName").getTestFtpUserName());
            }
            fn getTestFtpPassword(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestFtpPassword").getTestFtpPassword());
            }
            fn getTimeCreated(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTimeCreated").getTimeCreated());
            }
            fn getLastModified(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getLastModified").getLastModified());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getTestHtmlPathFn = Methods.getTestHtmlPath, .getCurrentHostNameFn = Methods.getCurrentHostName, .getCurrentHostNamePathFn = Methods.getCurrentHostNamePath, .getCurrentHomeHostNameFn = Methods.getCurrentHomeHostName, .getCurrentHomeHostNamePathFn = Methods.getCurrentHomeHostNamePath, .getNameFn = Methods.getName, .getUserNameFn = Methods.getUserName, .getBasketNameFn = Methods.getBasketName, .getHomeHostNameFn = Methods.getHomeHostName, .getHomeHostNamePathFn = Methods.getHomeHostNamePath, .getHostNameFn = Methods.getHostName, .getHostNamePathFn = Methods.getHostNamePath, .getTestHomeHostNameFn = Methods.getTestHomeHostName, .getTestHomeHostNamePathFn = Methods.getTestHomeHostNamePath, .getTestHostNameFn = Methods.getTestHostName, .getTestHostNamePathFn = Methods.getTestHostNamePath, .getStaticPathFn = Methods.getStaticPath, .getCategoryPathFn = Methods.getCategoryPath, .getSubStoresFn = Methods.getSubStores, .getTagLocationFn = Methods.getTagLocation, .getPackageLocationFn = Methods.getPackageLocation, .getInventoryControlFn = Methods.getInventoryControl, .getFtpFn = Methods.getFtp, .getFtpPathFn = Methods.getFtpPath, .getFtpUserNameFn = Methods.getFtpUserName, .getFtpPasswordFn = Methods.getFtpPassword, .getTestFtpFn = Methods.getTestFtp, .getTestFtpPathFn = Methods.getTestFtpPath, .getTestFtpUserNameFn = Methods.getTestFtpUserName, .getTestFtpPasswordFn = Methods.getTestFtpPassword, .getTimeCreatedFn = Methods.getTimeCreated, .getLastModifiedFn = Methods.getLastModified };
        return this;
    }
};

