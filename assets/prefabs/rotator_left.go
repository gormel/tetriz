components {
  id: "input"
  component: "/input/input.script"
}
components {
  id: "entity_link"
  component: "/main/entity_link.script"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"brown_btn_bg_64x64\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/main/main.atlas\"\n"
  "}\n"
  ""
}
embedded_components {
  id: "count_text"
  type: "label"
  data: "size {\n"
  "  x: 32.0\n"
  "  y: 32.0\n"
  "}\n"
  "color {\n"
  "  x: 0.5019608\n"
  "  y: 0.0\n"
  "  z: 0.0\n"
  "}\n"
  "outline {\n"
  "  x: 1.0\n"
  "  y: 1.0\n"
  "  z: 1.0\n"
  "}\n"
  "text: \"16\"\n"
  "font: \"/assets/fonts/scene_counter.font\"\n"
  "material: \"/builtins/fonts/label-vector.material\"\n"
  ""
  position {
    x: 32.0
    y: -32.0
    z: 0.1
  }
}
embedded_components {
  id: "highlight"
  type: "sprite"
  data: "default_animation: \"green_highlight_70x70\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/main/main.atlas\"\n"
  "}\n"
  ""
  position {
    z: -0.1
  }
}
embedded_components {
  id: "icon"
  type: "sprite"
  data: "default_animation: \"rotate_icon_64x64\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/main/main.atlas\"\n"
  "}\n"
  ""
  position {
    z: 0.05
  }
  scale {
    x: -1.0
  }
}
embedded_components {
  id: "collisionobject"
  type: "collisionobject"
  data: "type: COLLISION_OBJECT_TYPE_KINEMATIC\n"
  "mass: 0.0\n"
  "friction: 0.1\n"
  "restitution: 0.5\n"
  "group: \"cursor\"\n"
  "mask: \"default\"\n"
  "embedded_collision_shape {\n"
  "  shapes {\n"
  "    shape_type: TYPE_BOX\n"
  "    position {\n"
  "    }\n"
  "    rotation {\n"
  "    }\n"
  "    index: 0\n"
  "    count: 3\n"
  "    id: \"box\"\n"
  "  }\n"
  "  data: 32.5\n"
  "  data: 32.5\n"
  "  data: 0.05\n"
  "}\n"
  ""
}
