// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles.shader

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GL10 = @import("javax/microedition/khronos/opengles/GL10.zig").GL10;
const NullOpenGLProcessorFactory = @import("org/allbinary/graphics/opengles/NullOpenGLProcessorFactory.zig").NullOpenGLProcessorFactory;
const OpenGLCapabilities = @import("org/allbinary/graphics/opengles/OpenGLCapabilities.zig").OpenGLCapabilities;
const OpenGLProcessor = @import("org/allbinary/graphics/opengles/OpenGLProcessor.zig").OpenGLProcessor;
const CompositeShaderUpdater = @import("org/allbinary/graphics/opengles/shader/CompositeShaderUpdater.zig").CompositeShaderUpdater;
const ModelViewProjection = @import("org/allbinary/graphics/opengles/shader/ModelViewProjection.zig").ModelViewProjection;
const Shader = @import("org/allbinary/graphics/opengles/shader/Shader.zig").Shader;
const ShaderComposite = @import("org/allbinary/graphics/opengles/shader/ShaderComposite.zig").ShaderComposite;
const ShaderInitializer = @import("org/allbinary/graphics/opengles/shader/ShaderInitializer.zig").ShaderInitializer;

pub const NullShaderComposite = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.graphics.opengles.shader.NullShaderComposite";
    base: ShaderComposite = undefined,
    var instance: ?*NullShaderComposite = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?*NullShaderComposite, Anonymous1.create(Inheritance.fieldPointer(OpenGLCapabilities.getInstance().?, "VERSION_2_0").*, (allocator.dupe(?*Shader, &[_]?*Shader{ Inheritance.upcast(?*Shader, Shader.create()), Inheritance.upcast(?*Shader, Shader.create()) }) catch unreachable), CompositeShaderUpdater.getInstance(), ShaderInitializer.getInstance(), ModelViewProjection.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance()));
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
        Inheritance.clinit(ShaderComposite);
        staticInit();
    }
    

    pub fn getInstance() ?*ShaderComposite {
        Self.jclinit();
        return Inheritance.upcast(?*ShaderComposite, Inheritance.upcast(?*ShaderComposite, NullShaderComposite.instance));
    }
    

    pub fn create8(requiresOpenGLVersion: ?*String, shaderArray: []?*Shader, compositeShaderUpdater: ?*CompositeShaderUpdater, shaderInitializer: ?*ShaderInitializer, modelViewProjection: ?*ModelViewProjection, colorOpenGLProcessor: ?*OpenGLProcessor, vertexOpenGLProcessor: ?*OpenGLProcessor, disableProgramShaderOpenGLProcessor: ?*OpenGLProcessor) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit8(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor);
        return this;
    }

    pub fn jinit8(this: *Self, requiresOpenGLVersion: ?*String, shaderArray: []?*Shader, compositeShaderUpdater: ?*CompositeShaderUpdater, shaderInitializer: ?*ShaderInitializer, modelViewProjection: ?*ModelViewProjection, colorOpenGLProcessor: ?*OpenGLProcessor, vertexOpenGLProcessor: ?*OpenGLProcessor, disableProgramShaderOpenGLProcessor: ?*OpenGLProcessor) void {
        _ = &this;
        Inheritance.construct(&this.base, "create8", .{ requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor });
        Inheritance.fieldPointer(this, "useProgramShaderOpenGLProcessor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this, "useProgramShaderOpenGLProcessor").*), NullOpenGLProcessorFactory.getInstance());
        Inheritance.bindOverrides(this);
    }

    // Java anonymous class body: new NullShaderComposite() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.graphics.opengles.shader.NullShaderComposite$1";
        base: NullShaderComposite = undefined,

        pub fn create(a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create8", .{ a1, a2, a3, a4, a5, a6, a7, a8 });
            Inheritance.bindOverrides(this);
            return this;
        }
        

        pub fn init(self: *Self1, gl: ?*GL10) void {
            _ = gl;
            _ = &self;
        }
    };
};

