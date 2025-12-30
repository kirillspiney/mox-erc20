# pragma version 0.4.1

'''
@license MIT
@title snek_token
@author Kirill Spiney
@notice This is my ERC20 token!
'''

# ------------------------------------------------------------------
#                             IMPORTS
# ------------------------------------------------------------------

from lib.pypi.snekmate.auth import ownable as ow
from lib.pypi.snekmate.tokens import erc20

initializes: ow
initializes: erc20[ownable := ow]

exports: erc20.__interface__

# ------------------------------------------------------------------
#                         STATE VARIABLES
# ------------------------------------------------------------------

NAME: constant(String[25]) = "snek_token"
SYMBOL: constant(String[5]) = "SNEK"
DECIMALS: constant(uint8) = 18
EIP712_VERSION: constant(String[20]) = "1"

# ------------------------------------------------------------------
#                            FUNCTIONS
# ------------------------------------------------------------------

@deploy
def __init__(_initial_supply: uint256):
    ow.__init__()
    erc20.__init__(NAME, SYMBOL, DECIMALS, NAME, EIP712_VERSION)
    erc20._mint(msg.sender, _initial_supply)
    
