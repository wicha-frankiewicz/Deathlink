instance_create_depth(x, y, -1, oGhostWall);
collision_obj = instance_place(x, y, oGhostSpike);
instance_destroy(collision_obj);

x = spawn_x;
y = spawn_y;