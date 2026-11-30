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
// package org.allbinary.business.advertisement.search

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const AdvertisementCategoryInterface = @import("org/allbinary/business/advertisement/search/category/AdvertisementCategoryInterface.zig").AdvertisementCategoryInterface;
const AdvertisementWebsiteInterface = @import("org/allbinary/business/advertisement/search/website/AdvertisementWebsiteInterface.zig").AdvertisementWebsiteInterface;
const PriceConstraintInterface = @import("org/allbinary/logic/control/contraints/price/PriceConstraintInterface.zig").PriceConstraintInterface;
const TwoDimensionalConstraintInterface = @import("org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface.zig").TwoDimensionalConstraintInterface;

// Java interface: an implementation is a pointer and a table of functions
pub const AdvertisementSearchInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.advertisement.search.AdvertisementSearchInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getWebSiteFn: *const fn (interface_pointer: *anyopaque) ?*AdvertisementWebsiteInterface,
    getCategoryFn: *const fn (interface_pointer: *anyopaque) ?*AdvertisementCategoryInterface,
    getSizeConstraintsFn: *const fn (interface_pointer: *anyopaque) ?*TwoDimensionalConstraintInterface,
    getPricingConstraintsFn: *const fn (interface_pointer: *anyopaque) ?*PriceConstraintInterface,
    getPageNumberFn: *const fn (interface_pointer: *anyopaque) i32,
    getProductsPerPageFn: *const fn (interface_pointer: *anyopaque) i32,
    getSearchParamsFn: *const fn (interface_pointer: *anyopaque) ?*HashMap,
    setCategoryFn: *const fn (interface_pointer: *anyopaque, advertisementCategoryInterface: ?*AdvertisementCategoryInterface) void,
    setSizeConstraintsFn: *const fn (interface_pointer: *anyopaque, twoDimensionConstraintsInterface: ?*TwoDimensionalConstraintInterface) void,
    setPricingConstraintsFn: *const fn (interface_pointer: *anyopaque, priceConstraintInterface: ?*PriceConstraintInterface) void,
    setPageNumberFn: *const fn (interface_pointer: *anyopaque, pageNumber: i32) void,
    setProductsPerPageFn: *const fn (interface_pointer: *anyopaque, productsPerPage: i32) void,
    setSearchParamsFn: *const fn (interface_pointer: *anyopaque, columnAndKeywordHashMap: ?*HashMap) void,

    pub fn getWebSite(self: *Self) ?*AdvertisementWebsiteInterface {
        return self.getWebSiteFn(self.pointer);
    }

    pub fn getCategory(self: *Self) ?*AdvertisementCategoryInterface {
        return self.getCategoryFn(self.pointer);
    }

    pub fn getSizeConstraints(self: *Self) ?*TwoDimensionalConstraintInterface {
        return self.getSizeConstraintsFn(self.pointer);
    }

    pub fn getPricingConstraints(self: *Self) ?*PriceConstraintInterface {
        return self.getPricingConstraintsFn(self.pointer);
    }

    pub fn getPageNumber(self: *Self) i32 {
        return self.getPageNumberFn(self.pointer);
    }

    pub fn getProductsPerPage(self: *Self) i32 {
        return self.getProductsPerPageFn(self.pointer);
    }

    pub fn getSearchParams(self: *Self) ?*HashMap {
        return self.getSearchParamsFn(self.pointer);
    }

    pub fn setCategory(self: *Self, advertisementCategoryInterface: ?*AdvertisementCategoryInterface) void {
        return self.setCategoryFn(self.pointer, advertisementCategoryInterface);
    }

    pub fn setSizeConstraints(self: *Self, twoDimensionConstraintsInterface: ?*TwoDimensionalConstraintInterface) void {
        return self.setSizeConstraintsFn(self.pointer, twoDimensionConstraintsInterface);
    }

    pub fn setPricingConstraints(self: *Self, priceConstraintInterface: ?*PriceConstraintInterface) void {
        return self.setPricingConstraintsFn(self.pointer, priceConstraintInterface);
    }

    pub fn setPageNumber(self: *Self, pageNumber: i32) void {
        return self.setPageNumberFn(self.pointer, pageNumber);
    }

    pub fn setProductsPerPage(self: *Self, productsPerPage: i32) void {
        return self.setProductsPerPageFn(self.pointer, productsPerPage);
    }

    pub fn setSearchParams(self: *Self, columnAndKeywordHashMap: ?*HashMap) void {
        return self.setSearchParamsFn(self.pointer, columnAndKeywordHashMap);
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
            fn getWebSite(interface_pointer: *anyopaque) ?*AdvertisementWebsiteInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*AdvertisementWebsiteInterface, Inheritance.receiver(implementation, "getWebSite").getWebSite());
            }
            fn getCategory(interface_pointer: *anyopaque) ?*AdvertisementCategoryInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*AdvertisementCategoryInterface, Inheritance.receiver(implementation, "getCategory").getCategory());
            }
            fn getSizeConstraints(interface_pointer: *anyopaque) ?*TwoDimensionalConstraintInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*TwoDimensionalConstraintInterface, Inheritance.receiver(implementation, "getSizeConstraints").getSizeConstraints());
            }
            fn getPricingConstraints(interface_pointer: *anyopaque) ?*PriceConstraintInterface {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*PriceConstraintInterface, Inheritance.receiver(implementation, "getPricingConstraints").getPricingConstraints());
            }
            fn getPageNumber(interface_pointer: *anyopaque) i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "getPageNumber").getPageNumber();
            }
            fn getProductsPerPage(interface_pointer: *anyopaque) i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.receiver(implementation, "getProductsPerPage").getProductsPerPage();
            }
            fn getSearchParams(interface_pointer: *anyopaque) ?*HashMap {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*HashMap, Inheritance.receiver(implementation, "getSearchParams").getSearchParams());
            }
            fn setCategory(interface_pointer: *anyopaque, advertisementCategoryInterface: ?*AdvertisementCategoryInterface) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setCategory", .{ advertisementCategoryInterface });
            }
            fn setSizeConstraints(interface_pointer: *anyopaque, twoDimensionConstraintsInterface: ?*TwoDimensionalConstraintInterface) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSizeConstraints", .{ twoDimensionConstraintsInterface });
            }
            fn setPricingConstraints(interface_pointer: *anyopaque, priceConstraintInterface: ?*PriceConstraintInterface) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPricingConstraints", .{ priceConstraintInterface });
            }
            fn setPageNumber(interface_pointer: *anyopaque, pageNumber: i32) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPageNumber", .{ pageNumber });
            }
            fn setProductsPerPage(interface_pointer: *anyopaque, productsPerPage: i32) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setProductsPerPage", .{ productsPerPage });
            }
            fn setSearchParams(interface_pointer: *anyopaque, columnAndKeywordHashMap: ?*HashMap) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSearchParams", .{ columnAndKeywordHashMap });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getWebSiteFn = Methods.getWebSite, .getCategoryFn = Methods.getCategory, .getSizeConstraintsFn = Methods.getSizeConstraints, .getPricingConstraintsFn = Methods.getPricingConstraints, .getPageNumberFn = Methods.getPageNumber, .getProductsPerPageFn = Methods.getProductsPerPage, .getSearchParamsFn = Methods.getSearchParams, .setCategoryFn = Methods.setCategory, .setSizeConstraintsFn = Methods.setSizeConstraints, .setPricingConstraintsFn = Methods.setPricingConstraints, .setPageNumberFn = Methods.setPageNumber, .setProductsPerPageFn = Methods.setProductsPerPage, .setSearchParamsFn = Methods.setSearchParams };
        return this;
    }
};

