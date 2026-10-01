extends Node3D

# this is the skeleton managed by the VMC tracking systems.
@export var VRMSkeleton : Skeleton3D

# this is the skeleton that we apply custom animations to.
@export var FBXSkeleton : Skeleton3D
var VRMBonesToID : Dictionary[StringName, int]
var FBXBonesToID : Dictionary[StringName, int]

func _ready() -> void:
	for bone_idx in VRMSkeleton.get_bone_count():
		VRMBonesToID.set(VRMSkeleton.get_bone_name(bone_idx), bone_idx)
	for bone_idx in FBXSkeleton.get_bone_count():
		FBXBonesToID.set(FBXSkeleton.get_bone_name(bone_idx), bone_idx)
	
	for key in VRMBonesToID:
		if (FBXBonesToID.has(key)):
			print("Key [%s] with VRM ID[%s] & FBX ID[%s]" % [key, VRMBonesToID[key], FBXBonesToID[key]])
		else:
			print("Key [%s] not found on FBX." % [key])
		pass
	

#func _process(_delta: float) -> void:
	#for bone_idx in VRMSkeleton.get_bone_count():
		##print(VRMSkeleton.get_bone_name(bone_idx))
		#print("Setting boneID:[%s -> %s] to [%s]" % [VRMSkeleton.get_bone_name(bone_idx), FBXSkeleton.get_bone_name(bone_idx), VRMSkeleton.get_bone_pose(bone_idx)] )
		#FBXSkeleton.set_bone_global_pose(bone_idx, VRMSkeleton.get_bone_global_pose(bone_idx))


func _on_xr_body_modifier_3d_modification_processed() -> void:
	for key in VRMBonesToID:
		if (FBXBonesToID.has(key)):
			FBXSkeleton.set_bone_pose(FBXBonesToID[key], VRMSkeleton.get_bone_pose(VRMBonesToID[key]))
	pass
		#print(VRMSkeleton.get_bone_name(bone_idx))
		#print("Setting boneID:[%s -> %s] to [%s]" % [VRMSkeleton.get_bone_name(bone_idx), FBXSkeleton.get_bone_name(bone_idx), VRMSkeleton.get_bone_pose(bone_idx)] )
		#FBXSkeleton.set_bone_global_pose(bone_idx, VRMSkeleton.get_bone_global_pose(bone_idx))
