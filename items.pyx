# distutils: language = c++
from utils import load_texture
from libc.stdint cimport uint8_t

cpdef enum class BlockType:
    AIR, GRASS, DIRT, STONE, COBBLESTONE, OAK_LOG, OAK_LEAVES, OAK_PLANKS, 
    COBBLED_DEEPSLATE, STONE_BRICKS

cpdef enum class ItemType:
    DIRT, COBBLESTONE, OAK_LOG, OAK_PLANKS, COBBLED_DEEPSLATE, STONE_BRICKS

item_placed = {
	ItemType.DIRT: BlockType.DIRT,
	ItemType.COBBLESTONE: BlockType.COBBLESTONE,
    ItemType.OAK_LOG: BlockType.OAK_LOG,
    ItemType.OAK_PLANKS: BlockType.OAK_PLANKS,
    ItemType.COBBLESTONE: BlockType.COBBLED_DEEPSLATE,
    ItemType.STONE_BRICKS: BlockType.STONE
}   

block_drop = {
	BlockType.GRASS: ItemType.DIRT,
	BlockType.DIRT: ItemType.DIRT,
	BlockType.STONE: ItemType.COBBLESTONE,
	BlockType.COBBLESTONE: ItemType.COBBLESTONE,
    BlockType.OAK_LOG: ItemType.OAK_LOG,
    BlockType.OAK_PLANKS: ItemType.OAK_PLANKS,
    BlockType.STONE_BRICKS: ItemType.STONE_BRICKS,
    BlockType.COBBLED_DEEPSLATE: ItemType.COBBLED_DEEPSLATE,
}

block_assets = {
    BlockType.GRASS: load_texture("assets/grass_block_side.png"),
    BlockType.DIRT: load_texture("assets/dirt.png"),
    BlockType.STONE: load_texture("assets/stone.png"),
    BlockType.OAK_LOG: load_texture("assets/oak_log.png"),
    BlockType.OAK_LEAVES: load_texture("assets/oak_leaves.png"),
    BlockType.OAK_PLANKS: load_texture("assets/oak_planks.png"),
    BlockType.COBBLED_DEEPSLATE: load_texture("assets/cobbled_deepslate.png"),
    BlockType.STONE_BRICKS: load_texture("assets/stone_bricks.png")
}

is_solid_block = {
    BlockType.AIR: False,
    BlockType.GRASS: True,
    BlockType.DIRT: True,
    BlockType.STONE: True,
    BlockType.COBBLESTONE: True,
    BlockType.OAK_LOG: True,
    BlockType.OAK_LEAVES: False, 
    BlockType.OAK_PLANKS: True,
    BlockType.COBBLED_DEEPSLATE: True,
    BlockType.STONE_BRICKS: True,
}

is_semisolid_block = {
    BlockType.OAK_LEAVES: True,
}

item_assets = dict()

def get_item_asset(item):
    ia = item_assets.get(item, None)
    if ia != None: return ia
    block = item_placed.get(item, None)
    if block != None:
        ba = block_assets.get(block, None)
        if ba != None: return ba
    return None

cdef class Item:
    cdef ItemType type
    cdef uint8_t count
    def __init__(self, ItemType type, unsigned count = 1):
        self.type = type
        self.count = count
