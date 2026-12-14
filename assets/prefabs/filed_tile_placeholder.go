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
  data: "default_animation: \"field_tile_alpha_30x30\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/main/main.atlas\"\n"
  "}\n"
  ""
}
