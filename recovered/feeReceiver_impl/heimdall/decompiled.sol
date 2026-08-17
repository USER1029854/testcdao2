// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant DEFAULT_ADMIN_ROLE = 0;
    uint256 public constant ADMIN_ROLE = 74447917106227587185069542233768419360415527974423666340979253117352358844277;
    
    address public token;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_b;
    bool public unresolved_79b07b38;
    bytes32 store_f;
    uint256 public threshold;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_e;
    address public usd;
    bytes32 store_m;
    address public swapRouter;
    
    error IndexOutOfBounds();
    event RoleRevoked(bytes32, address, address);
    event RoleGranted(bytes32, address, address);
    event Initialized(uint64);
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   renounceRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function renounceRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(address(arg1) - msg.sender, CustomError_6697b232());
        var_a = var_a;
        var_a = address(arg1);
        require(!bytes1(storage_map_b[var_a]));
        var_a = var_a;
        var_a = address(arg1);
        storage_map_b[var_a] = uint248(storage_map_b[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0xaf056847
    /// @custom:signature   removeReceiver(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function removeReceiver(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_4e23d035());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_4e23d035());
        require(!(arg0 < unresolved_79b07b38), CustomError_4e23d035());
        require((unresolved_79b07b38 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > unresolved_79b07b38, CustomError_4e23d035());
        require(arg0 - (unresolved_79b07b38 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), CustomError_4e23d035());
        require(!unresolved_79b07b38, CustomError_4e23d035());
        require(!((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + unresolved_79b07b38) < unresolved_79b07b38), CustomError_4e23d035());
        var_a = 0x04;
        storage_map_d[var_a] = uint96(storage_map_d[var_a]);
        unresolved_79b07b38 = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + unresolved_79b07b38;
        require(!((unresolved_79b07b38 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < unresolved_79b07b38), CustomError_4e23d035());
    }
    
    /// @custom:selector    0x69d83ed1
    /// @custom:signature   addReceiver(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addReceiver(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_d92e233d());
        require(!(address(arg0)), CustomError_d92e233d());
        require(!(unresolved_79b07b38 < 0x010000000000000000), CustomError_d92e233d());
        unresolved_79b07b38 = unresolved_79b07b38 + 0x01;
        require(!(unresolved_79b07b38 < unresolved_79b07b38), CustomError_d92e233d());
        var_a = 0x04;
        storage_map_e[var_a] = (uint96(storage_map_e[var_a])) | (address(arg0) << 0);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   getRoleAdmin(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleAdmin(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        var_a = var_a;
        return storage_map_h[var_a];
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   hasRole(bytes32 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function hasRole(bytes32 arg0, address arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = var_a;
        var_a = address(arg1);
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   revokeRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function revokeRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = var_a;
        var_a = var_a;
        var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        require(!(bytes1(storage_map_b[var_a])), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        storage_map_b[var_a] = uint248(storage_map_b[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
        var_a = 0xe2517d3f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   grantRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function grantRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = var_a;
        var_a = var_a;
        var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        require(bytes1(storage_map_b[var_a]), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        emit RoleGranted(arg0, address(arg1), msg.sender);
        var_a = 0xe2517d3f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x7965db0b00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x7965db0b00000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
    
    /// @custom:selector    0x960bfe04
    /// @custom:signature   setThreshold(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setThreshold(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_aabd5a09());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_aabd5a09());
        require(!arg0, CustomError_aabd5a09());
        threshold = arg0;
    }
    
    /// @custom:selector    0xbfd772fc
    /// @custom:signature   receivers(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function receivers(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < unresolved_79b07b38);
        require(!arg0 < unresolved_79b07b38);
        var_a = 0x04;
        return address(storage_map_i[var_a] >> 0);
    }
    
    /// @custom:selector    0xc1c0e9c4
    /// @custom:signature   exec() public payable
    function exec() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!unresolved_79b07b38);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(token).Unresolved_70a08231(var_b); // staticcall
        require((unresolved_79b07b38 - store_f) > unresolved_79b07b38);
        require(unresolved_79b07b38 == store_f);
        require((0 / (unresolved_79b07b38 - store_f)) < threshold);
        var_b = address(this);
        (bool success, bytes memory ret0) = address(token).Unresolved_dd62ed3e(var_b); // staticcall
        require(0 > (0 + (0 / (unresolved_79b07b38 - store_f))), CustomError_5274afe7());
        var_c = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        address var_d = address(swapRouter);
        (bool success, bytes memory ret0) = address(token).Unresolved_095ea7b3(var_d); // call
        require(!(success & (var_c == 0x01)), CustomError_5274afe7());
        var_c = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(swapRouter);
        var_f = 0;
        (bool success, bytes memory ret0) = address(token).Unresolved_095ea7b3(var_d, var_f); // call
        require(!(success & (var_c == 0x01)), CustomError_5274afe7());
        var_c = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(swapRouter);
        var_f = 0 + (0 / (unresolved_79b07b38 - store_f));
        (bool success, bytes memory ret0) = address(token).Unresolved_095ea7b3(var_d, var_f); // call
        require(!(success & (var_c == 0x01)), CustomError_5274afe7());
        var_g = var_g;
        require(!store_f < unresolved_79b07b38);
        var_c = 0x04;
        require(address(storage_map_k[var_c] >> 0));
        require(0x02540be400 < (0 / (unresolved_79b07b38 - store_f)));
        require(((var_g + 0x60) > 0xffffffffffffffff) | ((var_g + 0x60) < var_g));
        uint256 var_g = var_g + 0x60;
        require(!var_g.length);
        var_l = 0x02540be400;
        (bool success, bytes memory ret0) = address(swapRouter).Unresolved_d06ca61f(var_l); // staticcall
        require(((var_g + (uint248(ret0.length + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(ret0.length + 0x1f))) < var_g));
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length > 0xffffffffffffffff);
        require(!((var_g + var_g.length) + 0x1f) < (var_g + ret0.length));
        require(var_o > 0xffffffffffffffff);
        require(((var_g + (uint248(((var_p << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((var_p << 0x05) + 0x20) + 0x1f))) < var_g));
        var_g = var_g + (uint248(((var_p << 0x05) + 0x20) + 0x1f));
        require(((var_g + var_g.length) + (var_p << 0x05) + 0x20) > (var_g + ret0.length));
        require((0x20 + (var_g + var_g.length)) < ((var_g + var_g.length) + (var_p << 0x05) + 0x20));
        require(!(!var_r) | (0x251c == ((var_r * 0x251c) / (var_r))));
        require(!address(swapRouter).code.length);
        require(bytes1(!success));
        require(!((!ret0.length) & (address(token).code.length) & (success)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(token).code.length) & (success)), CustomError_5274afe7());
        if (!((!ret0.length) & (address(token).code.length)) & (success)) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        require(!0);
        var_b = address(this);
        var_e = address(swapRouter);
        (bool success, bytes memory ret0) = address(token).allowance(var_b, var_e); // staticcall
    }
    
    /// @custom:selector    0xc0c53b8b
    /// @custom:signature   initialize(address arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0, address arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(!(uint64(store_m)), CustomError_d7e6bcf8());
        require(0x01 == (uint64(store_m)), CustomError_d7e6bcf8());
        require(!(!uint64(store_m)), CustomError_d7e6bcf8());
        require(address(this).code.length, CustomError_d7e6bcf8());
        store_m = 0x01 | (uint192(store_m));
        require(!(bytes1(store_m >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_m >> 0x40)), CustomError_d7e6bcf8());
        address var_a = address(msg.sender);
        require(bytes1(storage_map_b[var_a]), CustomError_d7e6bcf8());
        var_a = address(msg.sender);
        require(bytes1(storage_map_b[var_a]), CustomError_d7e6bcf8());
        token = (uint96(token)) | (address(arg0));
        usd = (uint96(usd)) | (address(arg1));
        swapRouter = (uint96(swapRouter)) | (address(arg2));
        threshold = 0xb2d05e00;
        require(!(bytes1(store_m >> 0x40)), CustomError_d7e6bcf8());
        store_m = uint248(store_m);
        emit Initialized(0x01);
        store_m = 0x010000000000000001 | (uint184(store_m));
        require(!(bytes1(store_m >> 0x40)), CustomError_d7e6bcf8());
        require(!(!uint64(store_m)), CustomError_f92ee8a9());
    }
}