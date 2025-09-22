class_name SkeletorStateBase extends StateBase

var skeletor: MobSkeletor:
	set(value):
		controlled_node = value
	get:
		return controlled_node
