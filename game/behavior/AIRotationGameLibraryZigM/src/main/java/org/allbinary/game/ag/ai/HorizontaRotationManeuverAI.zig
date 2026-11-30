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
// package org.allbinary.game.ag.ai

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const ArtificialIntelligence = @import("org/allbinary/ai/ArtificialIntelligence.zig").ArtificialIntelligence;
const ArtificialIntelligenceTransitionInterface = @import("org/allbinary/ai/ArtificialIntelligenceTransitionInterface.zig").ArtificialIntelligenceTransitionInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const RotationAnimationInterface = @import("org/allbinary/animation/RotationAnimationInterface.zig").RotationAnimationInterface;
const RotationAnimationInterfaceCompositeInterface = @import("org/allbinary/animation/RotationAnimationInterfaceCompositeInterface.zig").RotationAnimationInterfaceCompositeInterface;
const BasicAI = @import("org/allbinary/game/ai/BasicAI.zig").BasicAI;
const GameInput = @import("org/allbinary/game/input/GameInput.zig").GameInput;
const BasicVelocityProperties = @import("org/allbinary/game/physics/velocity/BasicVelocityProperties.zig").BasicVelocityProperties;
const VelocityInterface = @import("org/allbinary/game/physics/velocity/VelocityInterface.zig").VelocityInterface;
const VelocityInterfaceCompositeInterface = @import("org/allbinary/game/physics/velocity/VelocityInterfaceCompositeInterface.zig").VelocityInterfaceCompositeInterface;
const DisplayInfoSingleton = @import("org/allbinary/graphics/displayable/DisplayInfoSingleton.zig").DisplayInfoSingleton;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const AngleIncrementInfo = @import("org/allbinary/math/AngleIncrementInfo.zig").AngleIncrementInfo;
const CircularIndexUtil = @import("org/allbinary/util/CircularIndexUtil.zig").CircularIndexUtil;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HorizontaRotationManeuverAI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.ag.ai.HorizontaRotationManeuverAI";
    pub const java_interfaces = .{ ArtificialIntelligenceTransitionInterface };
    base: BasicAI = undefined,
    circularIndexUtil: ?*CircularIndexUtil = null,
    currentSpeedDivisor: i32 = 0,
    rotationAnimationInterface: ?*IndexedAnimation = null,
    baseVelocityInterface: ?*BasicVelocityProperties = null,
    velocityInterface: ?*VelocityInterface = null,
    // Implements ArtificialIntelligenceTransitionInterface

    fn initFields(this: *Self) void {
        this.circularIndexUtil = Inheritance.upcast(?*CircularIndexUtil, Inheritance.callStatic(CircularIndexUtil, "createInstanceAt", .{ 10, @as(i32, std.math.maxInt(i32)) }));
        this.currentSpeedDivisor = 5;
        
        
        
    }
    

    pub fn create2(ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(ownerLayerInterface, gameInput);
        return this;
    }

    pub fn jinit2(this: *Self, ownerLayerInterface: ?*AllBinaryLayer, gameInput: ?*GameInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ ownerLayerInterface, gameInput });
        this.initFields();
        const rotationAnimationInterfaceCompositeInterface: ?*RotationAnimationInterfaceCompositeInterface = Inheritance.upcast(?*RotationAnimationInterfaceCompositeInterface, Inheritance.cast(?*RotationAnimationInterfaceCompositeInterface, Inheritance.call(this, "getOwnerLayerInterface", .{  })));
        this.rotationAnimationInterface = Inheritance.upcast(@TypeOf(this.rotationAnimationInterface), Inheritance.call(rotationAnimationInterfaceCompositeInterface.?, "getRotationAnimationInterface", .{  }));
        const velocityInterfaceCompositeInterface: ?*VelocityInterfaceCompositeInterface = Inheritance.upcast(?*VelocityInterfaceCompositeInterface, Inheritance.cast(?*VelocityInterfaceCompositeInterface, Inheritance.call(this, "getOwnerLayerInterface", .{  })));
        this.baseVelocityInterface = Inheritance.upcast(@TypeOf(this.baseVelocityInterface), Inheritance.call(velocityInterfaceCompositeInterface.?, "getVelocityProperties", .{  }));
        this.velocityInterface = Inheritance.upcast(@TypeOf(this.velocityInterface), Inheritance.cast(?*VelocityInterface, this.baseVelocityInterface));
        const rotationAnimationInterface: ?*RotationAnimationInterface = Inheritance.upcast(?*RotationAnimationInterface, Inheritance.cast(?*RotationAnimationInterface, this.rotationAnimationInterface));
        const angleIncrementInfo: ?*AngleIncrementInfo = Inheritance.upcast(?*AngleIncrementInfo, Inheritance.call(Inheritance.call(rotationAnimationInterface.?, "getAngleInfoP", .{  }).?, "getAngleIncrementInfo", .{  }));
        _ = Inheritance.call(rotationAnimationInterfaceCompositeInterface.?, "setFrame", .{ Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "RIGHT_FRAME").*.?, "intValue", .{  }) });
        Inheritance.bindOverrides(this);
    }
    

    pub fn transition(self: *Self) void {
        const rotationAnimationInterface: ?*RotationAnimationInterface = Inheritance.upcast(?*RotationAnimationInterface, Inheritance.cast(?*RotationAnimationInterface, self.rotationAnimationInterface));
        const angleIncrementInfo: ?*AngleIncrementInfo = Inheritance.upcast(?*AngleIncrementInfo, Inheritance.call(Inheritance.call(rotationAnimationInterface.?, "getAngleInfoP", .{  }).?, "getAngleIncrementInfo", .{  }));
        const rotationAnimationInterfaceCompositeInterface: ?*RotationAnimationInterfaceCompositeInterface = Inheritance.upcast(?*RotationAnimationInterfaceCompositeInterface, Inheritance.cast(?*RotationAnimationInterfaceCompositeInterface, Inheritance.call(self, "getOwnerLayerInterface", .{  })));
        _ = Inheritance.call(rotationAnimationInterfaceCompositeInterface.?, "setFrame", .{ Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "RIGHT_FRAME").*.?, "intValue", .{  }) });
        const allbinaryLayer: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        _ = Inheritance.call(allbinaryLayer.?, "setPosition", .{ Inheritance.call(allbinaryLayer.?, "getXP", .{  }), 1, Inheritance.call(allbinaryLayer.?, "getZP", .{  }) });
    }
    

    // throws Exception
    pub fn processAI(self: *Self, allBinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allBinaryLayerManager;
        const rotationAnimationInterface: ?*RotationAnimationInterface = Inheritance.upcast(?*RotationAnimationInterface, (Inheritance.cast(?*RotationAnimationInterface, self.rotationAnimationInterface)));
        const angleIncrementInfo: ?*AngleIncrementInfo = Inheritance.upcast(?*AngleIncrementInfo, Inheritance.call(Inheritance.call(rotationAnimationInterface.?, "getAngleInfoP", .{  }).?, "getAngleIncrementInfo", .{  }));
        const frame: i32 = Inheritance.call(self.rotationAnimationInterface.?, "getFrame", .{  });
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        if (Inheritance.arithmetic(.less_equal, Inheritance.arithmetic(.subtract, Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), Inheritance.call(ownerLayerInterface.?, "getWidth", .{  })), 0) and frame == Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "LEFT_FRAME").*.?, "intValue", .{  })) {
            _ = Inheritance.call(self, "reverse", .{  });
            _ = Inheritance.call(self, "drop", .{  });
        }
        const displayInfo: ?*DisplayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        if (Inheritance.arithmetic(.greater, Inheritance.plus(Inheritance.call(ownerLayerInterface.?, "getX2", .{  }), Inheritance.call(ownerLayerInterface.?, "getWidth", .{  })), Inheritance.call(displayInfo.?, "getLastWidth", .{  })) and frame == Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "RIGHT_FRAME").*.?, "intValue", .{  })) {
            _ = Inheritance.call(self, "reverse", .{  });
            _ = Inheritance.call(self, "accelerate", .{  });
            _ = Inheritance.call(self, "drop", .{  });
        }
        const index: i32 = Inheritance.call(self.circularIndexUtil.?, "getIndex", .{  });
        if (@rem(index, self.currentSpeedDivisor) == 0 and @rem(index, 2) == 0) {
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N67811: { Inheritance.clinit(Canvas); break :jclinit_N67811 Inheritance.Declaring(Canvas, "UP").UP; }) });
            _ = Inheritance.call(self.velocityInterface.?, "limitMaxXYVelocity", .{ Inheritance.divide(Inheritance.call(self.velocityInterface.?, "getMaxForwardVelocity", .{  }), self.currentSpeedDivisor) });
        }
        _ = Inheritance.call(self.circularIndexUtil.?, "next", .{  });
        if (frame == Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "LEFT_FRAME").*.?, "intValue", .{  })) {
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N68059: { Inheritance.clinit(Canvas); break :jclinit_N68059 Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0; }) });
        } else if (frame == Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "RIGHT_FRAME").*.?, "intValue", .{  })) {
            _ = Inheritance.callSuper(&self.base, "processKeyAI", .{ (jclinit_N68017: { Inheritance.clinit(Canvas); break :jclinit_N68017 Inheritance.Declaring(Canvas, "KEY_POUND").KEY_POUND; }) });
        }
    }
    

    pub fn reverse(self: *Self) void {
        const rotationAnimationInterface: ?*RotationAnimationInterface = Inheritance.upcast(?*RotationAnimationInterface, Inheritance.cast(?*RotationAnimationInterface, self.rotationAnimationInterface));
        const angleIncrementInfo: ?*AngleIncrementInfo = Inheritance.upcast(?*AngleIncrementInfo, Inheritance.call(Inheritance.call(rotationAnimationInterface.?, "getAngleInfoP", .{  }).?, "getAngleIncrementInfo", .{  }));
        const frame: i32 = Inheritance.call(self.rotationAnimationInterface.?, "getFrame", .{  });
        if (frame == Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "LEFT_FRAME").*.?, "intValue", .{  })) {
            const rotationAnimationInterfaceCompositeInterface: ?*RotationAnimationInterfaceCompositeInterface = Inheritance.upcast(?*RotationAnimationInterfaceCompositeInterface, Inheritance.cast(?*RotationAnimationInterfaceCompositeInterface, Inheritance.call(self, "getOwnerLayerInterface", .{  })));
            _ = Inheritance.call(rotationAnimationInterfaceCompositeInterface.?, "setFrame", .{ Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "RIGHT_FRAME").*.?, "intValue", .{  }) });
            _ = Inheritance.call(self.baseVelocityInterface.?, "zero", .{  });
        } else if (frame == Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "RIGHT_FRAME").*.?, "intValue", .{  })) {
            const rotationAnimationInterfaceCompositeInterface: ?*RotationAnimationInterfaceCompositeInterface = Inheritance.upcast(?*RotationAnimationInterfaceCompositeInterface, Inheritance.cast(?*RotationAnimationInterfaceCompositeInterface, Inheritance.call(self, "getOwnerLayerInterface", .{  })));
            _ = Inheritance.call(rotationAnimationInterfaceCompositeInterface.?, "setFrame", .{ Inheritance.call(Inheritance.fieldPointer(angleIncrementInfo.?, "LEFT_FRAME").*.?, "intValue", .{  }) });
            _ = Inheritance.call(self.baseVelocityInterface.?, "zero", .{  });
        }
    }
    

    pub fn accelerate(self: *Self) void {
        if (self.currentSpeedDivisor > 1) {
            self.currentSpeedDivisor -= 1;
        }
    }
    

    pub fn drop(self: *Self) void {
        const displayInfo: ?*DisplayInfoSingleton = Inheritance.upcast(?*DisplayInfoSingleton, DisplayInfoSingleton.getInstance());
        const ownerLayerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(self, "getOwnerLayerInterface", .{  }));
        var y: i32 = Inheritance.call(ownerLayerInterface.?, "getYP", .{  });
        if (Inheritance.arithmetic(.greater, Inheritance.plus(Inheritance.call(ownerLayerInterface.?, "getY2", .{  }), Inheritance.call(ownerLayerInterface.?, "getHeight", .{  })), Inheritance.call(displayInfo.?, "getLastHeight", .{  }))) {
            y = 0;
        } else {
            y += Inheritance.call(ownerLayerInterface.?, "getHeight", .{  }) + 1;
        }
        _ = Inheritance.call(ownerLayerInterface.?, "setPosition", .{ Inheritance.call(ownerLayerInterface.?, "getXP", .{  }), y, Inheritance.call(ownerLayerInterface.?, "getZP", .{  }) });
    }
    

    pub fn getId(self: *Self) i32 {
        _ = &self;
        return (jclinit_N69146: { Inheritance.clinit(ArtificialIntelligence); break :jclinit_N69146 Inheritance.Declaring(ArtificialIntelligence, "AI_ID").AI_ID; });
    }
};

