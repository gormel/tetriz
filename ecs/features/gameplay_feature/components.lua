local evolved = require("lib.evolved")
local dbg = require "dbg.dbg"

local components = {
    FigureSpawner = evolved.id(), --url
    FigureSpawnerCfg = evolved.id(), --cfg
    FigureCfg = evolved.id(), --cfg
    RollFigure = evolved.id(),
    RotateFigure = evolved.id(), --{ clockwise: bool }
    SourceFigureCfg = evolved.id(), --cfg
    AttachFigure = evolved.id(), --{ cfg: cfg, factory: url, center: bool }
    FigureView = evolved.id(), --go_id[]
    FigurePlaceholder = evolved.id(),
    FigureSourceRef = evolved.id(), --ety (figure)
    CreateField = evolved.id(),
    InitializeField = evolved.id(),
    ClearField = evolved.id(),
    Field = evolved.id(), --tile_ety[]
    FieldTile = evolved.id(), --{ field: ety, body: ety, idx: int }
    FieldTileBusy = evolved.id(),
    FieldTileBody = evolved.id(), --ety (tile)
    PlacingFigure = evolved.id(), --{ figure: ety, placeholder: ety }; singletone
    FigureCursor = evolved.id(),
    FigureCursorTarget = evolved.id(),
    ApplyFigureCursor = evolved.id(), --ety (tile)
    TargetTile = evolved.id(), --ety; singletone
    TryCollapseField = evolved.id(),
    Score = evolved.id(), --value
    AddScore = evolved.id(), --value
    SetScore = evolved.id(), --value
    AnimateTileDestroy = evolved.id(),
    FigureRotationTickets = evolved.id(), --value
    AddFigureFotationTicket = evolved.id(), --value
    SetFigureRotationTickets = evolved.id(), --value
    FigureRotationTicketScoreAccumulator = evolved.id(), --score: double
    FigureRotator = evolved.id(), --{ clockwise: bool }
    FigureRotatorHighlighted = evolved.id(),
    FigureRotatorJiggle = evolved.id(),
}
dbg.reg_components(components)
return components