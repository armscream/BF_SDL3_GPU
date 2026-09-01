// Engine/src/Modules/SDL3_GPU/mod.odin
//
// Stub SDL3_GPU renderer module.

package BF_SDL3_GPU

import "core:log"
import "../../Core"

// === MODULE_IDENTITY (parsed by rbs) ===
IDENTITY :: Core.Lib_Descriptor {
	api_version      = Core.LIB_API_VERSION,
	name             = "BF_SDL3_GPU",
	version          = Core.Version{0, 0, 1},
	author           = "armscream",
	description      = "Stub SDL3_GPU module.",
	component_kind   = .Module,
	type             = .Renderer,
	flags            = {.Runtime},
	capabilities     = {.Renderer, .GPU, .Materials, .Textures},
	dependencies     = {},
	dependency_count = 0,
}
// === END MODULE_IDENTITY ===

MODULE_API := Core.LIB_API {
	descriptor = IDENTITY,
	load       = module_load,
	register   = module_register,
	activate   = module_activate,
	deactivate = module_deactivate,
	unload     = module_unload,
}

when #config(BUILDING_SDL3_GPU_DLL, false) {
	@(export)
	bifrost_lib_get_api :: proc() -> ^Core.LIB_API {
		return &MODULE_API
	}
}

module_load :: proc(ctx: ^Core.Lib_Context) -> bool {
	_ = ctx
	log.info("[SDL3_GPU] stub module loaded")
	return true
}
module_register :: proc(ctx: ^Core.Lib_Context) -> bool {
	_ = ctx
	return true
}
module_activate :: proc(ctx: ^Core.Lib_Context) -> bool {
	_ = ctx
	return true
}
module_deactivate :: proc(ctx: ^Core.Lib_Context) {
	_ = ctx
}
module_unload :: proc(ctx: ^Core.Lib_Context) {
	_ = ctx
	log.info("[SDL3_GPU] stub module unloaded")
}
