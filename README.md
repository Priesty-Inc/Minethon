# Minethon 
Minecraft in Cython, but it's two-dimensional 

## QuickStart
Compile Minethon using Cython by running `setup.py`. 

### Prerequisites
- Python 3.11+ 
- CC (Compiler)

### Installation 
```bash
# Clone Repo
git clone https://github.com/Priestytheplushie/Minethon

# Install Dependencies 
pip install -r requirements.txt

# Compile Cython Code
python setup.py build_ext --inplace

# Run the game
python main.py
```

# How to Play
## Controls 
- WASD to move
- Number keys 1-9 to switch blocks
-  Left Click: Break Block
-  Right Click: Place Block

## Main Menu
Use the seed box to enter a 32-bit seed. Or leave blank for a random seed, than create the new world

>[!NOTE]
> Seed generation does not use Mojang's algorithm, so seeds will differ from vanilla Minecraft

## Features
Minethon is still in it's early stage, so it only has barebone features. RIght now, Minethon contains the following:
- Block Building and Placing
- 9 Blocks to build with
- Terrain generation using 2D noise 
- Seed and worldgen system 
- Main Menu Screen 
- Health System 
- Splash Texts
- Tree generation 

## Contributing 
Check out [CONTRIBUTING.md](CONTRIBUTING.md) for information on contributing to the project. This project is working towards 2.5D, so for now contributions towards the 2D engine will be ignored

## License
This project is licensed under the copyleft AGPLv3 license, for more info, check the [LICENSE](LICENSE) file. 
